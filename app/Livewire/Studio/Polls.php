<?php

namespace App\Livewire\Studio;

use App\Livewire\Concerns\RunsActions;
use App\Models\DesignOption;
use App\Models\DesignPoll;
use App\Models\Fandom;
use App\Services\PollService;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;
use Livewire\Component;
use Livewire\WithFileUploads;

/** Voting desain milik artis: buat voting (2–6 opsi), akhiri, buka PO desain pemenang. */
#[Layout('components.layouts.app')]
#[Title('Voting desain')]
class Polls extends Component
{
    use RunsActions, WithFileUploads;

    public bool $creating = false;

    public string $poll_title = '';

    public string $description = '';

    public string $fandom_id = '';

    public string $start_date = '';

    public string $end_date = '';

    public ?int $editingPollId = null;
    public string $editStartDate = '';
    public string $editEndDate = '';

    /** @var array<int, array{description:string}> */
    public array $options = [['description' => ''], ['description' => '']];

    public array $images = [];

    public function mount(): void
    {
        $this->start_date = now()->timezone('Asia/Jakarta')->format('Y-m-d\TH:i');
        $this->end_date = now()->timezone('Asia/Jakarta')->addDays(7)->format('Y-m-d\TH:i');
    }

    public function addOption(): void
    {
        if (count($this->options) < 6) {
            $this->options[] = ['description' => ''];
        }
    }

    public function removeOption(int $i): void
    {
        if (count($this->options) > 2) {
            unset($this->options[$i], $this->images[$i]);
            $this->options = array_values($this->options);
            $this->images = array_values($this->images);
        }
    }

    public function save(): void
    {
        $this->validate([
            'poll_title'            => 'required|string|max:150',
            'description'           => 'nullable|string|max:2000',
            'fandom_id'             => ['required', \Illuminate\Validation\Rule::exists('fandom', 'id')->where('status', 'active')],
            'start_date'            => 'required|date_format:Y-m-d\TH:i',
            'end_date'              => 'required|date_format:Y-m-d\TH:i|after:start_date',
            'options'               => 'array|min:2|max:6',
            'options.*.description' => 'required|string|max:255',
            'images'                => 'array|size:' . count($this->options),
            'images.*'              => 'required|image|max:4096',
        ], ['images.size' => 'Setiap opsi wajib punya gambar desain.'], ['poll_title' => 'judul', 'end_date' => 'tanggal berakhir', 'options.*.description' => 'keterangan opsi', 'images.*' => 'gambar']);

        $start = \Carbon\Carbon::createFromFormat('Y-m-d\TH:i', $this->start_date, 'Asia/Jakarta')->startOfMinute()->utc();
        $end = \Carbon\Carbon::createFromFormat('Y-m-d\TH:i', $this->end_date, 'Asia/Jakarta')->startOfMinute()->utc();
        if ($end->lte(now())) { $this->addError('end_date', 'Tanggal berakhir harus setelah waktu sekarang (WIB).'); return; }

        $poll = DB::transaction(function () use ($start, $end) {
            $poll = DesignPoll::create([
                'artist_profile_id' => Auth::user()->artistProfile->id, 'fandom_id' => $this->fandom_id, 'poll_title' => $this->poll_title, 'description' => $this->description ?: null,
                'start_date' => $start, 'end_date' => $end, 'poll_status' => 'running',
            ]);
            foreach ($this->options as $i => $op) {
                DesignOption::create(['design_poll_id' => $poll->id, 'design_image' => '/uploads/' . $this->images[$i]->store('polls', 'uploads'), 'description' => $op['description']]);
            }
            return $poll;
        });
        try {
            app(\App\Services\PollService::class)->announceOpening($poll);
        } catch (\Throwable $e) {
            \Illuminate\Support\Facades\Log::warning('Notifikasi voting akan dicoba kembali oleh otomasi.', ['poll_id' => $poll->id, 'error' => $e->getMessage()]);
        }

        $this->reset('creating', 'poll_title', 'description', 'images', 'fandom_id');
        $this->options = [['description' => ''], ['description' => '']];
        $this->dispatch('toast', message: 'Voting dibuat dan langsung tampil di halaman Voting.');
    }

    private function mine(int $id): DesignPoll
    {
        return DesignPoll::where('artist_profile_id', Auth::user()->artistProfile->id)->findOrFail($id);
    }

    /** Hanya periode yang dapat diubah; opsi dan suara tidak disentuh. */
    public function editDates(int $id): void
    {
        $poll = $this->mine($id);
        if ($poll->poll_status !== 'running' || now()->gte($poll->end_date)) {
            $this->dispatch('toast', message: 'Voting yang telah berakhir tidak dapat diubah.', tone: 'error');
            return;
        }
        $this->resetValidation(['editStartDate', 'editEndDate']);
        $this->editingPollId = $poll->id;
        $this->editStartDate = $poll->start_date->copy()->timezone('Asia/Jakarta')->format('Y-m-d\TH:i');
        $this->editEndDate = $poll->end_date->copy()->timezone('Asia/Jakarta')->format('Y-m-d\TH:i');
    }

    public function closeEditDates(): void
    {
        $this->reset('editingPollId', 'editStartDate', 'editEndDate');
        $this->resetValidation(['editStartDate', 'editEndDate']);
    }

    public function saveDates(): void
    {
        $this->validate([
            'editStartDate' => 'required|date_format:Y-m-d\TH:i',
            'editEndDate' => 'required|date_format:Y-m-d\TH:i|after:editStartDate',
        ], [], ['editStartDate' => 'tanggal mulai', 'editEndDate' => 'tanggal berakhir']);
        $start = \Carbon\Carbon::createFromFormat('Y-m-d\TH:i', $this->editStartDate, 'Asia/Jakarta')->startOfMinute()->utc();
        $end = \Carbon\Carbon::createFromFormat('Y-m-d\TH:i', $this->editEndDate, 'Asia/Jakarta')->startOfMinute()->utc();
        if ($end->lte(now())) { $this->addError('editEndDate', 'Tanggal berakhir harus setelah waktu sekarang (WIB).'); return; }
        $saved = $this->attempt(function () use ($start, $end) {
            return DB::transaction(function () use ($start, $end) {
                $poll = DesignPoll::where('artist_profile_id', Auth::user()->artistProfile->id)
                    ->whereKey($this->editingPollId)->lockForUpdate()->firstOrFail();
                \App\Support\Fail::unless($poll->poll_status === 'running' && now()->lt($poll->end_date), 'Voting yang telah berakhir tidak dapat diubah.');
                if (now()->gte($poll->start_date)) {
                    \App\Support\Fail::unless($this->editStartDate === $poll->start_date->copy()->timezone('Asia/Jakarta')->format('Y-m-d\TH:i'), 'Tanggal mulai tidak dapat diubah setelah voting dimulai.');
                    $start = $poll->start_date;
                } else {
                    \App\Support\Fail::unless($start->gte(now()->startOfMinute()), 'Tanggal mulai voting yang belum dimulai tidak boleh di masa lalu.');
                }
                \App\Support\Fail::unless($end->gt($start) && $end->gt(now()), 'Tanggal berakhir harus setelah tanggal mulai dan waktu sekarang.');
                $poll->update(['start_date' => $start, 'end_date' => $end]);
                return true;
            });
        }, 'Tanggal voting berhasil diubah.');
        if ($saved) $this->closeEditDates();
    }

    public function finish(int $id): void
    {
        $this->attempt(fn () => app(PollService::class)->finish($this->mine($id)), 'Voting diakhiri, pemenang ditentukan.');
    }

    public function cancel(int $id): void
    {
        $poll = $this->mine($id);
        if ($poll->poll_status === 'running') {
            $poll->update(['poll_status' => 'cancelled']);
            $this->dispatch('toast', message: 'Voting dibatalkan.');
        }
    }

    public function render()
    {
        $polls = DesignPoll::where('artist_profile_id', Auth::user()->artistProfile->id)
            ->with(['options' => fn ($q) => $q->withCount('votes')->with('product')])->withCount('votes')->latest('id')->get();

        return view('livewire.studio.polls', ['polls' => $polls, 'fandoms' => Fandom::active()->orderBy('fandom_name')->get()]);
    }
}
