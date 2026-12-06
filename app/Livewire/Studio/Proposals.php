<?php

namespace App\Livewire\Studio;

use App\Livewire\Concerns\RunsActions;
use App\Models\{EventProposal, Fandom, FandomCharacter, MerchandiseType};
use App\Services\NotificationService;
use App\Support\Fail;
use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Livewire\Attributes\{Layout, Title};
use Livewire\Component;

#[Layout('components.layouts.app')]
#[Title('Usulan saya')]
class Proposals extends Component
{
    use RunsActions;

    public string $kind = 'event';
    public ?int $editingId = null;
    public string $name = '';
    public string $fandomId = '';
    public string $location = '';
    public string $startDate = '';
    public string $endDate = '';
    public bool $showForm = false;

    private function profileId(): int
    {
        abort_unless(Auth::user()?->role === 'artist' && Auth::user()?->artistProfile, 403);
        return (int) Auth::user()->artistProfile->id;
    }

    private function definition(string $kind): array
    {
        return match ($kind) {
            'fandom' => [Fandom::class, 'fandom_name'],
            'character' => [FandomCharacter::class, 'character_name'],
            'type' => [MerchandiseType::class, 'type_name'],
            'event' => [EventProposal::class, 'event_name'],
            default => abort(400),
        };
    }

    public function startNew(string $kind): void
    {
        $this->profileId(); $this->definition($kind); $this->resetForm();
        $this->kind = $kind; $this->showForm = true;
    }

    private function owned(string $kind, int $id, bool $lock = false)
    {
        $this->profileId();
        [$model] = $this->definition($kind);
        $query = $model::whereKey($id);
        $kind === 'event' ? $query->where('artist_profile_id', $this->profileId()) : $query->where('proposed_by', Auth::id());
        if ($lock) $query->lockForUpdate();
        return $query->firstOrFail();
    }

    private function assertEditable($item): void
    {
        Fail::unless(in_array($item->status, ['pending', 'rejected'], true), 'Usulan yang disetujui tidak bisa diubah atau dihapus. Hubungi admin.');
        if ($item instanceof EventProposal) Fail::unless(! $item->event_id, 'Event sudah terhubung ke data yang disetujui. Hubungi admin.');
    }

    /** Jangan ubah/hapus master yang sudah menjadi referensi pihak lain atau produk. */
    private function assertNotUsed(string $kind, int $id): void
    {
        $used = match ($kind) {
            'event' => false,
            'character' => DB::table('product')->where('fandom_character_id', $id)->exists() || DB::table('search_history')->where('fandom_character_id', $id)->exists(),
            'type' => DB::table('product')->where('merchandise_type_id', $id)->exists() || DB::table('custom_request')->where('merchandise_type_id', $id)->exists() || DB::table('search_history')->where('merchandise_type_id', $id)->exists(),
            'fandom' => DB::table('fandom_character')->where('fandom_id', $id)->exists()
                || DB::table('design_poll')->where('fandom_id', $id)->exists()
                || DB::table('discussion_topic')->where('fandom_id', $id)->exists()
                || DB::table('fandom_member')->where('fandom_id', $id)->exists()
                || DB::table('fandom_theming')->where('fandom_id', $id)->exists()
                || DB::table('favorite_fandom')->where('fandom_id', $id)->exists()
                || DB::table('search_history')->where('fandom_id', $id)->exists(),
        };
        Fail::unless(! $used, 'Usulan masih dipakai oleh data lain. Lepaskan pemakaiannya atau hubungi admin sebelum mengubah/menghapus.');
    }

    public function editProposal(string $kind, int $id): void
    {
        $this->attempt(function () use ($kind, $id) {
            $item = $this->owned($kind, $id); $this->assertEditable($item); $this->assertNotUsed($kind, $id);
            [, $field] = $this->definition($kind); $this->resetForm();
            $this->kind = $kind; $this->editingId = $id; $this->name = (string) $item->{$field};
            if ($kind === 'character') $this->fandomId = (string) $item->fandom_id;
            if ($kind === 'event') {
                $this->location = (string) $item->location; $this->startDate = $item->start_date->format('Y-m-d'); $this->endDate = $item->end_date->format('Y-m-d');
            }
            $this->showForm = true;
        });
    }

    public function resetForm(): void
    {
        $this->reset('editingId', 'name', 'fandomId', 'location', 'startDate', 'endDate', 'showForm');
        $this->resetValidation();
    }

    public function save(): void
    {
        $this->profileId(); [$model, $field] = $this->definition($this->kind);
        $this->name = preg_replace('/\s+/u', ' ', trim($this->name)); $this->location = trim($this->location);
        $rules = ['name' => 'required|string|min:2|max:' . ($this->kind === 'type' ? 80 : ($this->kind === 'event' ? 150 : 120))];
        if ($this->kind === 'character') $rules['fandomId'] = 'required|integer|min:1';
        if ($this->kind === 'event') $rules += ['location'=>'required|string|max:255','startDate'=>['required', 'date_format:Y-m-d', 'after_or_equal:'.today('Asia/Jakarta')->toDateString()],'endDate'=>'required|date_format:Y-m-d|after_or_equal:startDate'];
        $this->validate($rules, [], ['name'=>'nama', 'location'=>'lokasi', 'startDate'=>'tanggal mulai', 'endDate'=>'tanggal selesai', 'fandomId'=>'fandom']);
        $ok = $this->attempt(function () use ($model, $field) {
            try {
                DB::transaction(function () use ($model, $field) {
                    $item = $this->editingId ? $this->owned($this->kind, $this->editingId, true) : null;
                    if ($item) { $this->assertEditable($item); $this->assertNotUsed($this->kind, $item->id); }
                    if ($this->kind === 'character') {
                        $parent = Fandom::whereKey((int)$this->fandomId)->lockForUpdate()->first();
                        Fail::unless($parent && ($parent->status === 'active' || ($parent->status === 'pending' && (int)$parent->proposed_by === (int)Auth::id())), 'Pilih fandom yang sudah disetujui atau usulanmu sendiri yang menunggu.');
                    }
                    if ($this->kind !== 'event') {
                        $dupes = $model::whereRaw("LOWER({$field}) = ?", [mb_strtolower($this->name)]);
                        if ($this->kind === 'character') $dupes->where('fandom_id', (int)$this->fandomId);
                        if ($item) $dupes->where('id', '!=', $item->id);
                        Fail::unless(! $dupes->exists(), 'Nama ini sudah ada atau sedang diusulkan. Periksa daftar yang tersedia.');
                    }
                    $values = [$field => $this->name, 'status' => 'pending'];
                    if ($this->kind === 'character') $values['fandom_id'] = (int)$this->fandomId;
                    if ($this->kind === 'event') $values += ['artist_profile_id'=>$this->profileId(), 'location'=>$this->location, 'start_date'=>$this->startDate, 'end_date'=>$this->endDate, 'reviewed_by'=>null, 'reviewed_at'=>null, 'review_note'=>null, 'event_id'=>null];
                    else { $values['proposed_by'] = Auth::id(); $values['review_note'] = null; }
                    $item ? $item->update($values) : $model::create($values);
                    app(NotificationService::class)->toAdmins('order', 'Usulan menunggu persetujuan', Auth::user()->artistProfile->shop_name . ' mengirim atau memperbarui usulan ' . $this->name . '. Periksa di Admin → Persetujuan.');
                });
            } catch (QueryException $e) {
                if (in_array((string)$e->getCode(), ['23000','23505'], true)) Fail::because('Nama sudah ada atau data masih dipakai. Muat ulang dan periksa lagi.');
                throw $e;
            }
        }, 'Usulan dikirim untuk persetujuan admin.');
        if ($ok) $this->resetForm();
    }

    public function deleteProposal(string $kind, int $id): void
    {
        $ok = $this->attempt(function () use ($kind, $id) {
            try {
                DB::transaction(function () use ($kind, $id) {
                    $item = $this->owned($kind, $id, true); $this->assertEditable($item); $this->assertNotUsed($kind, $id); $item->delete();
                });
            } catch (QueryException $e) {
                if (in_array((string)$e->getCode(), ['23000','23503'], true)) Fail::because('Usulan masih dipakai dan tidak dapat dihapus.');
                throw $e;
            }
        }, 'Usulan dihapus.');
        if ($ok && $this->editingId === $id && $this->kind === $kind) $this->resetForm();
    }

    public function render()
    {
        $profile = $this->profileId();
        return view('livewire.studio.proposals', [
            'events' => EventProposal::where('artist_profile_id', $profile)->latest('id')->get(),
            'fandoms' => Fandom::where('proposed_by', Auth::id())->orderByDesc('id')->get(),
            'characters' => FandomCharacter::with('fandom:id,fandom_name')->where('proposed_by', Auth::id())->orderByDesc('id')->get(),
            'types' => MerchandiseType::where('proposed_by', Auth::id())->orderByDesc('id')->get(),
            'fandomOptions' => Fandom::where(fn ($q) => $q->where('status','active')->orWhere(fn($s) => $s->where('status','pending')->where('proposed_by', Auth::id())))->orderBy('fandom_name')->get(),
        ]);
    }
}
