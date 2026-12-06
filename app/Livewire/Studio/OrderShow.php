<?php

namespace App\Livewire\Studio;

use App\Livewire\Concerns\RunsActions;
use App\Models\Cancellation;
use App\Models\CustomerOrder;
use App\Models\OrderReturn;
use App\Services\CancellationService;
use App\Services\OrderService;
use App\Services\ReturnService;
use App\Services\ReviewService;
use Illuminate\Support\Facades\Auth;
use Livewire\Attributes\Layout;
use Livewire\Component;
use Livewire\WithFileUploads;

/** Detail pesanan untuk artis: produksi, kirim/pick-up, pembatalan, retur, ulasan pembeli. */
#[Layout('components.layouts.app')]
class OrderShow extends Component
{
    use RunsActions, WithFileUploads;

    public CustomerOrder $order;

    public string $courier = '';

    public string $tracking = '';

    public $shippingPhoto = null;
    public $customProductPhoto = null;

    public string $note = '';

    public string $returnAddress = '';
    public $returnArtistPhoto = null;

    public string $cancelReason = '';

    public string $customEstimateDate = '';

    public string $customEstimateReason = '';

    public int $buyerRating = 5;

    public string $buyerComment = '';

    public array $buyerPhotos = [];

    public function mount(CustomerOrder $order): void
    {
        abort_unless($order->artist_profile_id === Auth::user()->artistProfile->id, 404);
        $this->order = $order;
        $this->courier = (string) $order->courier;
    }

    private function svc(): OrderService
    {
        return app(OrderService::class);
    }

    private function done(): void
    {
        $this->order = $this->order->fresh();
        $this->reset('note', 'cancelReason');
    }

    public function reviseCustomEstimate(): void
    {
        $this->validate(['customEstimateDate' => 'required|date_format:Y-m-d', 'customEstimateReason' => 'required|string|min:10|max:1000']);
        $this->attempt(fn () => app(\App\Services\CustomDelayService::class)->revise($this->order, Auth::user(), $this->customEstimateDate, $this->customEstimateReason), 'Estimasi diubah dan pembeli diberi notifikasi.');
        $this->order = $this->order->fresh();
    }

    public function production(string $status): void
    {
        $this->attempt(fn () => $this->svc()->setProductionStatus($this->order, $status), 'Status produksi diperbarui.');
        $this->done();
    }

    public function completeProduction(): void
    {
        if ($this->order->order_type === 'custom') $this->validate(['customProductPhoto' => 'required|image|mimes:jpg,jpeg,png,webp|max:4096'], [], ['customProductPhoto' => 'foto produk custom']);
        $path = $this->customProductPhoto?->store('order-proofs', 'local');
        try { $ok = $this->attempt(fn () => $this->svc()->completeProduction($this->order, $path), 'Produksi ditandai selesai.'); }
        catch (\Throwable $e) { if ($path) \Illuminate\Support\Facades\Storage::disk('local')->delete($path); throw $e; }
        if (! $ok && $path) \Illuminate\Support\Facades\Storage::disk('local')->delete($path);
        if ($ok) $this->reset('customProductPhoto');
        $this->done();
    }

    public function ship(): void
    {
        $this->validate(['courier' => 'required|string|max:40', 'tracking' => 'required|string|min:4|max:60', 'shippingPhoto' => 'required|image|mimes:jpg,jpeg,png,webp|max:4096'], [], ['courier' => 'kurir', 'tracking' => 'nomor resi', 'shippingPhoto' => 'foto paket']);
        $path = $this->shippingPhoto->store('order-proofs', 'local');
        try { $ok = $this->attempt(fn () => $this->svc()->ship($this->order, $this->courier, $this->tracking, $path), 'Resi dan foto paket tersimpan.'); }
        catch (\Throwable $e) { if ($path) \Illuminate\Support\Facades\Storage::disk('local')->delete($path); throw $e; }
        if (! $ok && $path) \Illuminate\Support\Facades\Storage::disk('local')->delete($path);
        if ($ok) $this->reset('shippingPhoto');
        $this->done();
    }

    public function readyForPickup(): void
    {
        $this->attempt(fn () => $this->svc()->readyForPickup($this->order), 'Pesanan siap diambil — QR dikirim ke pembeli.');
        $this->done();
    }

    public function cancelByArtist(): void
    {
        $this->validate(['cancelReason' => 'required|string|min:5|max:500'], [], ['cancelReason' => 'alasan']);
        $this->attempt(fn () => app(CancellationService::class)->cancelByArtist($this->order, Auth::user(), $this->cancelReason), 'Pesanan dibatalkan & refund pembeli diproses.');
        $this->done();
    }

    public function decideCancel(int $caseId, bool $approve): void
    {
        $case = Cancellation::where('customer_order_id', $this->order->id)->findOrFail($caseId);
        if (! $approve) {
            $this->validate(['note' => 'required|string|min:3|max:500'], [], ['note' => 'tanggapan']);
        }
        $this->attempt(fn () => $approve
            ? app(CancellationService::class)->approve($case, Auth::user(), $this->note ?: null)
            : app(CancellationService::class)->reject($case, Auth::user(), $this->note), $approve ? 'Pembatalan disetujui, refund diproses.' : 'Pengajuan ditolak.');
        $this->done();
    }

    public function reviewReturn(int $id, bool $approve): void
    {
        $this->note = trim($this->note);
        $this->validate(['note' => ($approve ? 'nullable' : 'required') . '|string|' . ($approve ? '' : 'min:3|') . 'max:500',
            'returnAddress' => ($approve ? 'required|string|min:10|max:1000' : 'nullable|string|max:1000'),
            'returnArtistPhoto' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:4096'], [], ['note' => 'catatan penolakan', 'returnAddress' => 'alamat retur']);
        $ret = OrderReturn::where('customer_order_id', $this->order->id)->findOrFail($id);
        $path = $this->returnArtistPhoto?->store('order-proofs', 'local');
        $ok = $this->attempt(fn () => app(ReturnService::class)->review($ret, Auth::user(), $approve, $this->note, $this->returnAddress, $path), $approve ? 'Retur disetujui — tunggu barang dikirim balik.' : 'Retur ditolak.');
        if (! $ok && $path) \Illuminate\Support\Facades\Storage::disk('local')->delete($path);
        if ($ok) $this->reset('returnAddress', 'returnArtistPhoto');
        $this->done();
    }

    public function inspectReturn(int $id, bool $ok): void
    {
        $this->note = trim($this->note);
        $this->validate(['note' => ($ok ? 'nullable' : 'required') . '|string|' . ($ok ? '' : 'min:3|') . 'max:500', 'returnArtistPhoto' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:4096'], [], ['note' => 'catatan penolakan']);
        $ret = OrderReturn::where('customer_order_id', $this->order->id)->findOrFail($id);
        $path = $this->returnArtistPhoto?->store('order-proofs', 'local');
        $saved = $this->attempt(fn () => app(ReturnService::class)->inspect($ret, Auth::user(), $ok, $this->note, $path), $ok ? 'Barang retur diterima — refund diproses.' : 'Retur ditolak setelah pemeriksaan.');
        if (! $saved && $path) \Illuminate\Support\Facades\Storage::disk('local')->delete($path);
        if ($saved) $this->reset('returnArtistPhoto');
        $this->done();
    }

    public function updateReturnAddress(int $id): void
    {
        $this->validate(['returnAddress' => 'required|string|min:10|max:1000']);
        $ret = OrderReturn::where('customer_order_id', $this->order->id)->findOrFail($id);
        $ok = $this->attempt(fn () => app(ReturnService::class)->updateAddress($ret, Auth::user(), $this->returnAddress), 'Alamat retur disimpan.');
        if ($ok) $this->reset('returnAddress');
        $this->done();
    }

    public function reviewBuyer(): void
    {
        $this->validate([
            'buyerRating' => 'required|integer|min:1|max:5', 'buyerComment' => 'nullable|string|max:1000',
            'buyerPhotos' => 'array|max:4', 'buyerPhotos.*' => 'image|mimes:jpg,jpeg,png,webp|max:4096',
        ], [
            'buyerPhotos.max' => 'Maksimal 4 foto untuk ulasan pembeli.',
            'buyerPhotos.*.image' => 'Foto ulasan pembeli harus berupa gambar.',
            'buyerPhotos.*.mimes' => 'Foto ulasan pembeli harus berformat JPG, PNG, atau WEBP.',
            'buyerPhotos.*.max' => 'Setiap foto ulasan pembeli maksimal 4 MB.',
        ]);
        $this->attempt(fn () => app(ReviewService::class)->submitArtist($this->order, Auth::user(), $this->buyerRating, $this->buyerComment, $this->buyerPhotos), 'Ulasan untuk pembeli tersimpan.');
        $this->done();
    }

    public function render()
    {
        $o = $this->order->load([
            'items.product.primaryImage', 'items.batch', 'artistProfile', 'buyer', 'address', 'booth.event', 'customRequest.merchandiseType',
            'payments' => fn ($q) => $q->orderBy('id'), 'pickup', 'cancellations.requester', 'returns.photos', 'returns.privatePhotos', 'privatePhotos', 'reviews.photos', 'productReviews.photos',
        ]);

        abort_unless($o->artistProfile->user_id === Auth::id(), 403);
        return view('livewire.studio.order-show', [
            'o'           => $o,
            'ready'       => $this->svc()->isReadyToShip($o),
            'openCase'    => app(CancellationService::class)->openCase($o),
            'activeReturn'=> app(ReturnService::class)->activeReturn($o),
            'canReview'   => app(ReviewService::class)->artistCanReview($o, Auth::user()) && ! $o->reviews->firstWhere('reviewer_id', Auth::id()),
            'myReview'    => $o->reviews->firstWhere('direction', 'artist_to_buyer'),
            'buyerReview' => $o->reviews->firstWhere('direction', 'buyer_to_artist'),
            'canCancel'   => in_array($o->order_status, ['paid', 'awaiting_production', 'in_production', 'production_completed', 'awaiting_settlement'], true),
        ])->title('Pesanan ' . $o->order_code);
    }
}
