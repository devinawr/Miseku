<?php

namespace App\Livewire\Admin;

use App\Models\Fandom;
use App\Models\FandomCharacter;
use App\Models\MerchandiseType;
use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\Auth;
use Illuminate\Validation\Rule;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Locked;
use Livewire\Attributes\Title;
use Livewire\Component;
use Livewire\WithPagination;

#[Layout('components.layouts.app')]
#[Title('Atribut')]
class Attributes extends Component
{
    use WithPagination;

    public string $tab = 'fandom';
    public string $search = '';
    public bool $showForm = false;
    #[Locked] public ?int $editingId = null;
    #[Locked] public string $editingKind = '';
    public string $name = '';
    public string $fandomId = '';

    private function authorizeAdmin(): void
    {
        abort_unless(Auth::user()?->isAdmin(), 403);
    }

    public function updatedSearch(): void { $this->resetPage(); }

    public function selectTab(string $tab): void
    {
        $this->authorizeAdmin();
        abort_unless(in_array($tab, ['fandom', 'character', 'type'], true), 400);
        $this->tab = $tab;
        $this->search = '';
        $this->cancel();
        $this->resetPage();
    }

    public function create(): void
    {
        $this->authorizeAdmin();
        abort_unless(in_array($this->tab, ['fandom', 'character', 'type'], true), 400);
        $this->reset(['name', 'fandomId', 'editingId']);
        $this->editingKind = $this->tab;
        $this->showForm = true;
        $this->resetValidation();
    }

    public function edit(string $kind, int $id): void
    {
        $this->authorizeAdmin();
        [$model, $column] = $this->definition($kind);
        // Usulan menunggu atau ditolak hanya boleh dikelola di Persetujuan.
        $item = $model::where('status', 'active')->findOrFail($id);
        $this->tab = $kind;
        $this->editingKind = $kind;
        $this->editingId = $id;
        $this->name = $item->{$column};
        $this->fandomId = $kind === 'character' ? (string) $item->fandom_id : '';
        $this->showForm = true;
        $this->resetValidation();
    }

    public function cancel(): void
    {
        $this->authorizeAdmin();
        $this->reset(['showForm', 'editingId', 'editingKind', 'name', 'fandomId']);
        $this->resetValidation();
    }

    public function save(): void
    {
        $this->authorizeAdmin();
        abort_unless($this->showForm, 400);
        [$model, $column, $max] = $this->definition($this->editingKind);
        $this->name = trim($this->name);
        $item = $this->editingId ? $model::where('status', 'active')->findOrFail($this->editingId) : null;

        // Karakter yang sudah digunakan tidak dipindahkan ke fandom lain agar relasi/tag tetap konsisten.
        if ($item && $this->editingKind === 'character') {
            $this->fandomId = (string) $item->fandom_id;
        }
        $unique = Rule::unique((new $model)->getTable(), $column)->ignore($item?->id);
        if ($this->editingKind === 'character') {
            $unique->where(fn ($q) => $q->where('fandom_id', $this->fandomId));
        }
        $rules = ['name' => ['required', 'string', 'max:'.$max, $unique]];
        if ($this->editingKind === 'character' && ! $item) {
            $rules['fandomId'] = ['required', 'integer', Rule::exists('fandom', 'id')->where('status', 'active')];
        }
        $this->validate($rules, ['name.unique' => 'Nama sudah ada, termasuk dalam usulan menunggu atau ditolak. Periksa Persetujuan.'], ['name' => 'nama', 'fandomId' => 'fandom']);
        try {
            if ($item) {
                $item->update([$column => $this->name]);
            } else {
                $data = [$column => $this->name, 'status' => 'active', 'proposed_by' => null, 'review_note' => null];
                if ($this->editingKind === 'character') $data['fandom_id'] = (int) $this->fandomId;
                $model::create($data);
            }
        } catch (QueryException $e) {
            // Validasi unik dapat berpacu dengan permintaan lain; database tetap menjadi pengaman terakhir.
            if (($e->errorInfo[1] ?? null) === 1062 || ($e->errorInfo[0] ?? null) === '23505') {
                $this->addError('name', 'Nama sudah ada. Muat ulang dan periksa Persetujuan.');
                return;
            }
            throw $e;
        }
        $this->cancel();
        $this->dispatch('toast', message: 'Atribut berhasil disimpan.');
    }

    private function definition(string $kind): array
    {
        return match ($kind) {
            'fandom' => [Fandom::class, 'fandom_name', 120],
            'character' => [FandomCharacter::class, 'character_name', 120],
            'type' => [MerchandiseType::class, 'type_name', 80],
            default => abort(400),
        };
    }

    public function render()
    {
        $this->authorizeAdmin();
        [$model, $column] = $this->definition($this->tab);
        $query = $model::query()->where('status', 'active');
        if ($this->tab === 'character') $query->with('fandom:id,fandom_name');
        if (trim($this->search) !== '') {
            $term = str_replace(['\\', '%', '_'], ['\\\\', '\\%', '\\_'], trim($this->search));
            $query->where($column, 'like', '%'.$term.'%');
        }
        return view('livewire.admin.attributes', [
            'items' => $query->orderBy($column)->orderBy('id')->paginate(15),
            'fandoms' => $this->showForm && $this->editingKind === 'character' && ! $this->editingId
                ? Fandom::active()->orderBy('fandom_name')->get(['id', 'fandom_name']) : collect(),
        ]);
    }
}
