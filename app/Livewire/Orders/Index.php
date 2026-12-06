<?php

namespace App\Livewire\Orders;

use App\Models\CustomerOrder;
use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;
use Livewire\Attributes\Url;
use Livewire\Component;
use Livewire\WithPagination;

/** Daftar pesanan pembeli (track transaksi). */
#[Layout('components.layouts.app')]
#[Title('Pesanan saya')]
class Index extends Component
{
    use WithPagination;

    public const TABS = [
        'semua'   => ['Semua', null],
        'bayar'   => ['Belum bayar', ['awaiting_payment', 'awaiting_settlement']],
        'proses'  => ['Diproses', ['paid', 'awaiting_production', 'in_production', 'production_completed']],
        'kirim'   => ['Dikirim / siap diambil', ['shipped', 'ready_for_pickup']],
        'selesai' => ['Selesai', ['completed']],
        'batal'   => ['Batal / gagal', ['cancelled', 'failed']],
    ];

    #[Url]
    public string $tab = 'semua';

    #[Url(as: 'tanggal', except: 'desc')]
    public string $dateOrder = 'desc';

    public function mount(): void
    {
        // Saat pembeli membuka daftar, periksa tagihan awal yang sudah jatuh tempo.
        \App\Models\Payment::where('payment_status', 'pending')->whereIn('payment_type', ['full', 'dp'])
            ->where('created_at', '<=', now()->subHours(max(1, (int) (config('miseku.payment_expiry_hours') ?: 24))))
            ->whereHas('order', fn ($q) => $q->where('buyer_id', Auth::id())->where('order_status', 'awaiting_payment'))
            ->orderBy('id')->limit(25)->get()->each(fn ($payment) => app(\App\Services\PaymentService::class)->expireIfDue($payment));
    }

    public function updatedDateOrder(): void
    {
        $this->dateOrder = in_array($this->dateOrder, ['asc', 'desc'], true) ? $this->dateOrder : 'desc';
        $this->resetPage();
    }

    public function updatedTab(): void
    {
        $this->resetPage();
    }

    public function render()
    {
        $statuses = self::TABS[$this->tab][1] ?? null;

        $orders = CustomerOrder::query()
            ->where('buyer_id', Auth::id())
            ->with(['artistProfile', 'items.product.primaryImage', 'customRequest', 'payments', 'returns', 'cancellations', 'privatePhotos'])
            ->when($statuses, fn ($q) => $q->whereIn('order_status', $statuses))
            ->orderBy('created_at', $this->dateOrder === 'asc' ? 'asc' : 'desc')->orderBy('id', $this->dateOrder === 'asc' ? 'asc' : 'desc')
            ->paginate(10);

        $counts = CustomerOrder::where('buyer_id', Auth::id())
            ->selectRaw('order_status, COUNT(*) AS n')->groupBy('order_status')->pluck('n', 'order_status');

        $csAdmin = User::where('role', 'admin')->where('is_active', true)->orderBy('id')->first();

        return view('livewire.orders.index', compact('orders', 'counts', 'csAdmin'));
    }
}
