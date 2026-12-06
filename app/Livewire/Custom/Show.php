<?php

namespace App\Livewire\Custom;

use App\Livewire\Concerns\RunsActions;
use App\Models\CustomOffer;
use App\Models\CustomRequest;
use App\Models\FileUpload;
use App\Services\NotificationService;
use App\Support\Fail;
use App\Support\Money;
use Illuminate\Support\Facades\Auth;
use Livewire\Attributes\Layout;
use Livewire\Component;

/**
 * Detail permintaan custom.
 * - Pembeli: lihat penawaran, tolak / pilih (→ checkout custom), batalkan permintaan.
 * - Artis: kirim / ubah / tarik penawaran (harga total, estimasi hari, catatan).
 *   1 artis = 1 penawaran per permintaan (UNIQUE custom_request_id + artist_profile_id):
 *   - menunggu jawaban → bisa diubah (mis. hasil diskusi harga 20k → 18k), pembeli dikabari;
 *   - ditarik sendiri → bisa dikirim lagi (baris yang sama dipakai ulang);
 *   - ditolak pembeli → tidak bisa menawar lagi untuk permintaan ini.
 * Artis yang membuka halaman ini memakai tampilan Studio (/studio/custom/{id}).
 */
#[Layout('components.layouts.app')]
class Show extends Component
{
    use RunsActions;

    public CustomRequest $customRequest;

    public $offer_price = null;

    public string $estimated_completion_date = '';

    public string $payment_scheme = 'full';
    public $dp_amount = null;

    public string $note = '';

    /** true = form sedang dipakai untuk mengubah penawaran yang masih menunggu jawaban */
    public bool $editing = false;

    public function mount(CustomRequest $customRequest): void
    {
        $me = Auth::user();
        $isOwner = $customRequest->buyer_id === $me->id;
        $isArtist = $me->isArtist() && $me->artistProfile;
        abort_unless($isOwner || $isArtist || $me->isAdmin(), 404);
        $this->customRequest = $customRequest;

        // Artis (bukan pemilik permintaan) selalu di tampilan Studio; pemilik selalu di tampilan pembeli.
        if ($isArtist && ! $isOwner && request()->routeIs('custom.show')) {
            $this->redirectRoute('studio.custom.show', ['customRequest' => $customRequest->id], navigate: true);
        } elseif ($isOwner && request()->routeIs('studio.custom.show')) {
            $this->redirectRoute('custom.show', ['customRequest' => $customRequest->id], navigate: true);
        }
    }

    private function myOffer(): ?CustomOffer
    {
        $profile = Auth::user()->artistProfile;

        return $profile ? $this->customRequest->offers()->where('artist_profile_id', $profile->id)->latest('id')->first() : null;
    }

    public function submitOffer(): void
    {
        $profile = Auth::user()->artistProfile;
        abort_unless($profile && Auth::user()->isArtist(), 403);

        $this->validate([
            'offer_price'    => 'required|numeric|min:10000',
            'estimated_completion_date' => ['required', 'date_format:Y-m-d', 'after_or_equal:' . now('Asia/Jakarta')->toDateString()],
            'note'           => 'nullable|string|max:1000',
            'payment_scheme' => 'required|in:full,dp',
            'dp_amount' => $this->payment_scheme === 'dp' ? 'required|integer|min:1|lt:offer_price' : 'nullable',
        ], [], ['offer_price' => 'harga', 'estimated_completion_date' => 'tanggal estimasi selesai']);

        $wasEditing = $this->editing;
        $ok = $this->attempt(fn () => \Illuminate\Support\Facades\DB::transaction(function () use ($profile) {
            $r = \App\Models\CustomRequest::whereKey($this->customRequest->id)->lockForUpdate()->firstOrFail();
            Fail::unless(in_array($r->request_status, ['open', 'offered'], true), 'Permintaan ini sudah tidak menerima penawaran.');
            Fail::unless($r->buyer_id !== Auth::id(), 'Tidak bisa menawar permintaanmu sendiri.');

            $existing = $r->offers()->where('artist_profile_id', $profile->id)->first();
            Fail::unless($existing?->offer_status !== 'rejected', 'Penawaranmu sudah ditolak pembeli, jadi tidak bisa menawar lagi untuk permintaan ini.');
            Fail::unless($existing?->offer_status !== 'selected', 'Penawaranmu sudah dipilih pembeli.');

            $days = max(1, (int) now('Asia/Jakarta')->startOfDay()->diffInDays(\Carbon\Carbon::parse($this->estimated_completion_date, 'Asia/Jakarta')->startOfDay()));
            $data = ['offer_price' => $this->offer_price, 'estimated_days' => $days, 'estimated_completion_date' => $this->estimated_completion_date, 'note' => $this->note ?: null, 'offer_status' => 'pending', 'payment_scheme' => $this->payment_scheme, 'dp_amount' => $this->payment_scheme === 'dp' ? $this->dp_amount : null];
            $isUpdate = $existing?->offer_status === 'pending';
            $old = $existing ? (float) $existing->offer_price : null;

            // Baris yang sama dipakai ulang (ubah / kirim lagi setelah ditarik) karena UNIQUE per artis.
            $existing ? $existing->update($data) : CustomOffer::create($data + ['custom_request_id' => $r->id, 'artist_profile_id' => $profile->id]);
            $r->update(['request_status' => 'offered']);

            $price = Money::rp($this->offer_price);
            $isUpdate
                ? app(NotificationService::class)->send($r->buyer_id, 'custom', 'Penawaran custom diperbarui',
                    "{$profile->shop_name} mengubah penawaran \"{$r->design_character}\"" . ($old !== (float) $this->offer_price ? ' dari ' . Money::rp($old) : '') . " menjadi {$price} (estimasi selesai {$this->estimated_completion_date} WIB).")
                : app(NotificationService::class)->send($r->buyer_id, 'custom', 'Penawaran custom baru',
                    "{$profile->shop_name} menawar \"{$r->design_character}\" seharga {$price} (estimasi selesai {$this->estimated_completion_date} WIB).");
        }), $wasEditing ? 'Penawaran diperbarui, pembeli sudah dikabari.' : 'Penawaran terkirim ke pembeli.');

        if ($ok !== false) {
            $this->editing = false;
            $this->reset('offer_price', 'note');
        }
        $this->customRequest->refresh();
    }

    /** Buka form untuk mengubah penawaran yang masih menunggu jawaban (isi lama dimuat). */
    public function editOffer(): void
    {
        $offer = $this->myOffer();
        if (! $offer || $offer->offer_status !== 'pending') {
            return;
        }
        $this->offer_price = (int) $offer->offer_price;
        $this->estimated_completion_date = $offer->estimated_completion_date?->format('Y-m-d') ?? now('Asia/Jakarta')->addDays((int) $offer->estimated_days)->toDateString();
        $this->payment_scheme = $offer->payment_scheme ?: 'full';
        $this->dp_amount = $offer->dp_amount;
        $this->note = (string) $offer->note;
        $this->editing = true;
    }

    public function cancelEdit(): void
    {
        $this->editing = false;
        $this->reset('offer_price', 'note');
        $this->resetValidation();
    }

    public function withdrawOffer(int $id): void
    {
        $profile = Auth::user()->artistProfile;
        abort_unless($profile && Auth::user()->isArtist(), 403);
        $ok = $this->attempt(fn () => \Illuminate\Support\Facades\DB::transaction(function () use ($id, $profile) {
            $request = CustomRequest::whereKey($this->customRequest->id)->lockForUpdate()->firstOrFail();
            Fail::unless(in_array($request->request_status, ['open', 'offered'], true), 'Permintaan tidak lagi menerima perubahan.');
            $offer = $request->offers()->where('artist_profile_id', $profile->id)->where('offer_status', 'pending')->lockForUpdate()->findOrFail($id);
            $offer->update(['offer_status' => 'cancelled']);
            $request->update(['request_status' => $request->offers()->where('offer_status', 'pending')->exists() ? 'offered' : 'open']);
        }), 'Penawaran ditarik.');
        if ($ok) $this->editing = false;
        $this->customRequest->refresh();
    }

    public function rejectOffer(int $id): void
    {
        abort_unless($this->customRequest->buyer_id === Auth::id(), 403);
        $this->attempt(fn () => \Illuminate\Support\Facades\DB::transaction(function () use ($id) {
            $request = CustomRequest::whereKey($this->customRequest->id)->lockForUpdate()->firstOrFail();
            Fail::unless(in_array($request->request_status, ['open', 'offered'], true), 'Permintaan sudah ditutup.');
            $offer = $request->offers()->where('offer_status', 'pending')->with('artistProfile')->lockForUpdate()->findOrFail($id);
            $offer->update(['offer_status' => 'rejected']);
            $request->update(['request_status' => $request->offers()->where('offer_status', 'pending')->exists() ? 'offered' : 'open']);
            app(NotificationService::class)->send($offer->artistProfile->user_id, 'custom', 'Penawaran custom ditolak', "Pembeli menolak penawaranmu untuk \"{$request->design_character}\".", null, false);
        }), 'Penawaran ditolak.');
        $this->customRequest->refresh();
    }

    public function choose(int $id): void
    {
        abort_unless($this->customRequest->buyer_id === Auth::id(), 403);
        $this->customRequest->offers()->where('offer_status', 'pending')->findOrFail($id);
        $this->redirectRoute('checkout', ['offer' => $id], navigate: true);
    }

    public function cancelRequest(): void
    {
        abort_unless($this->customRequest->buyer_id === Auth::id(), 403);
        $this->attempt(fn () => \Illuminate\Support\Facades\DB::transaction(function () {
            $r = CustomRequest::whereKey($this->customRequest->id)->lockForUpdate()->firstOrFail();
            Fail::unless(in_array($r->request_status, ['open', 'offered'], true), 'Permintaan sudah ditutup.');
            $r->offers()->where('offer_status', 'pending')->update(['offer_status' => 'cancelled', 'updated_at' => now()]);
            $r->update(['request_status' => 'cancelled']);
        }), 'Permintaan custom dibatalkan.');
        $this->customRequest->refresh();
    }

    public function render()
    {
        $r = $this->customRequest->load(['merchandiseType', 'buyer', 'offers.artistProfile', 'order']);
        $me = Auth::user();
        $studio = $me->isArtist() && $me->artistProfile && $r->buyer_id !== $me->id;

        return view('livewire.custom.show', [
            'r'        => $r,
            'studio'   => $studio,
            'isOwner'  => $r->buyer_id === $me->id,
            'profile'  => $me->isArtist() ? $me->artistProfile : null,
            'myOffer'  => $this->myOffer(),
            // artis lain hanya melihat penawarannya sendiri
            'offers'   => ($r->buyer_id === $me->id || $me->isAdmin()) ? $r->offers->sortByDesc('id') : $r->offers->where('artist_profile_id', $me->artistProfile?->id)->sortByDesc('id'),
            'images'   => FileUpload::where('source_table', 'custom_request')->where('source_id', $r->id)->orderBy('sort_order')->get(),
        ])->title('Custom: ' . $r->design_character);
    }
}
