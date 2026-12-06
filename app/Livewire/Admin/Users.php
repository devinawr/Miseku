<?php

namespace App\Livewire\Admin;

use App\Models\User;
use App\Models\ArtistApplication;
use App\Models\ArtistProfile;
use App\Models\Address;
use App\Services\NotificationService;
use Illuminate\Support\Facades\DB;
use App\Services\RatingService;
use Illuminate\Support\Facades\Auth;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;
use Livewire\Attributes\Url;
use Livewire\Component;
use Livewire\WithPagination;
use Livewire\WithFileUploads;
use Illuminate\Support\Facades\Storage;

/** Kelola pengguna: cari, filter peran, aktif/nonaktifkan akun, lihat rating & penalti. */
#[Layout('components.layouts.app')]
#[Title('Pengguna')]
class Users extends Component
{
    use WithPagination, WithFileUploads;

    #[Url]
    public string $q = '';

    #[Url]
    public string $role = '';
    public array $applicationNotes = [];
    public ?int $ratingUserId = null;
    public string $ratingKind = 'buyer';
    public ?int $moderationTargetId = null;
    public string $moderationReason = '';
    public $moderationPhoto = null;

    public function showRating(int $id, string $kind): void
    {
        abort_unless(Auth::user()?->isAdmin(), 403);
        abort_unless(in_array($kind, ['buyer', 'artist'], true), 422);
        $user = User::with('artistProfile')->findOrFail($id);
        abort_if($kind === 'artist' && ! $user->artistProfile, 404);
        $this->ratingUserId = $id;
        $this->ratingKind = $kind;
    }

    public function closeRating(): void
    {
        $this->ratingUserId = null;
    }

    private function ratingDetails(): ?array
    {
        if (! $this->ratingUserId) return null;
        abort_unless(Auth::user()?->isAdmin(), 403);
        $user = User::with('artistProfile')->findOrFail($this->ratingUserId);
        $isArtist = $this->ratingKind === 'artist' && $user->artistProfile;
        $direction = $isArtist ? 'buyer_to_artist' : 'artist_to_buyer';
        $reviewsQuery = \App\Models\Review::where('reviewee_id', $user->id)->where('direction', $direction);
        $aggregate = (clone $reviewsQuery)->selectRaw('AVG(rating) as average_rating, COUNT(*) as count_rating')->first();
        $reviews = (clone $reviewsQuery)->with(['reviewer:id,name', 'order:id,order_code'])->latest('created_at')->limit(50)->get();
        $service = app(RatingService::class);
        $penalty = $isArtist ? $service->penaltySummary(artist: $user->artistProfile) : $service->penaltySummary(buyer: $user);
        $events = \App\Models\Cancellation::query()
            ->whereHas('order', fn ($q) => $isArtist ? $q->where('artist_profile_id', $user->artistProfile->id) : $q->where('buyer_id', $user->id))
            ->where(function ($q) use ($user, $isArtist) {
                $q->where(function ($v) use ($user) {
                    $v->where('cancellation_type', 'voluntary')->where('cancellation_status', 'approved')
                        ->where('penalty_exempt', false)->where('requester_id', $user->id);
                })->orWhere('cancellation_type', $isArtist ? 'shipping_timeout' : 'settlement_timeout');
            })->with('order:id,order_code')->latest('created_at')->limit(50)->get();
        $settings = \App\Models\PlatformSetting::current();
        return ['user' => $user, 'isArtist' => $isArtist, 'reviews' => $reviews, 'events' => $events,
            'average' => (float) ($aggregate->average_rating ?? 0), 'count' => (int) ($aggregate->count_rating ?? 0),
            'penalty' => $penalty, 'settings' => $settings];
    }

    public function decideApplication(int $id, bool $approve): void
    {
        abort_unless(Auth::user()->isAdmin(), 403);
        $note = trim((string) ($this->applicationNotes[$id] ?? ''));
        if ((! $approve && mb_strlen($note) < 5) || mb_strlen($note) > 1000) {
            $this->addError("applicationNotes.$id", 'Alasan penolakan 5–1000 karakter.'); return;
        }
        DB::transaction(function () use ($id, $approve, $note) {
            $a = ArtistApplication::whereKey($id)->lockForUpdate()->firstOrFail();
            abort_unless($a->status === 'pending', 422);
            $user = User::whereKey($a->user_id)->lockForUpdate()->firstOrFail();
            abort_unless($user->role === 'buyer' && $user->is_active && ! $user->artistProfile()->exists(), 422);
            if ($approve) {
                if (ArtistProfile::where('shop_name', $a->shop_name)->exists()) {
                    $this->addError("applicationNotes.$id", 'Nama toko sudah dipakai. Tolak dan minta nama lain.'); return;
                }
                ArtistProfile::create(['user_id'=>$user->id, 'shop_name'=>$a->shop_name, 'shop_description'=>$a->shop_description,
                    'bank_name'=>$a->bank_name, 'bank_account_number'=>$a->bank_account_number]);
                Address::updateOrCreate(['user_id'=>$user->id, 'address_label'=>Address::SHOP_LABEL], [
                    'recipient_name'=>$a->shop_name, 'full_address'=>$a->shop_address, 'rajaongkir_city_id'=>$a->shop_city_id,
                    'province'=>$a->shop_province, 'postal_code'=>$a->shop_postal_code, 'is_primary'=>false]);
                $user->update(['role'=>'artist']);
            }
            $a->update(['status'=>$approve ? 'approved' : 'rejected', 'reviewed_by'=>Auth::id(), 'reviewed_at'=>now(), 'review_note'=>$note ?: null]);
            app(NotificationService::class)->send($user, 'order', 'Pengajuan toko ' . ($approve ? 'disetujui' : 'ditolak'),
                $approve ? 'Toko disetujui dan Studio artis sudah dapat digunakan.' : "Pengajuan toko ditolak. Alasan: {$note}");
        });
        unset($this->applicationNotes[$id]);
    }


    public function updatedQ(): void
    {
        $this->resetPage();
    }

    public function updatedRole(): void
    {
        $this->resetPage();
    }

    public function startDeactivation(int $id): void
    {
        abort_unless(Auth::user()?->isAdmin(), 403);
        $target = User::findOrFail($id);
        abort_if($target->role === 'admin' || $target->id === Auth::id() || ! $target->is_active, 403);
        $this->reset(['moderationReason', 'moderationPhoto']);
        $this->resetValidation();
        $this->moderationTargetId = $id;
    }

    public function deactivate(): void
    {
        abort_unless(Auth::user()?->isAdmin(), 403);
        $this->moderationReason = trim($this->moderationReason);
        $this->validate(['moderationTargetId' => 'required|integer', 'moderationReason' => 'required|string|min:5|max:1000', 'moderationPhoto' => 'nullable|image|max:4096']);
        $path = null;
        try {
            if ($this->moderationPhoto) {
                $path = $this->moderationPhoto->store('moderation-evidence', 'local');
                if (! $path) throw new \RuntimeException('Gagal menyimpan bukti.');
            }
            DB::transaction(function () use ($path) {
                $target = User::whereKey($this->moderationTargetId)->lockForUpdate()->firstOrFail();
                abort_if($target->role === 'admin' || $target->id === Auth::id() || ! $target->is_active, 403);
                $target->update(['is_active' => false]);
                $logId = DB::table('user_moderation_log')->insertGetId(['user_id' => $target->id, 'admin_id' => Auth::id(),
                    'action' => 'deactivated', 'reason' => $this->moderationReason, 'created_at' => now()]);
                if ($path) \App\Models\FileUpload::create(['source_table' => 'user_moderation_evidence', 'source_id' => $logId, 'url' => $path, 'uploaded_by' => Auth::id(), 'sort_order' => 1]);
                app(NotificationService::class)->send($target, 'attribute', 'Akun dinonaktifkan', 'Akun dinonaktifkan oleh admin. Alasan: ' . $this->moderationReason);
            });
        } catch (\Throwable $e) {
            if ($path) Storage::disk('local')->delete($path);
            throw $e;
        }
        $this->reset(['moderationTargetId', 'moderationReason', 'moderationPhoto']);
        $this->dispatch('toast', message: 'Akun dinonaktifkan.');
    }

    public function reactivate(int $id): void
    {
        abort_unless(Auth::user()?->isAdmin(), 403);
        DB::transaction(function () use ($id) {
            $target = User::whereKey($id)->lockForUpdate()->firstOrFail();
            abort_if($target->role === 'admin' || $target->id === Auth::id() || $target->is_active, 403);
            $target->update(['is_active' => true]);
            DB::table('user_moderation_log')->insert(['user_id' => $id, 'admin_id' => Auth::id(), 'action' => 'reactivated', 'reason' => null, 'created_at' => now()]);
        });
        $this->dispatch('toast', message: 'Akun diaktifkan kembali.');
    }

    public function render()
    {
        $users = User::with('artistProfile')
            ->when($this->q, fn ($w) => $w->where(fn ($x) => $x->where('name', 'like', "%{$this->q}%")->orWhere('email', 'like', "%{$this->q}%")))
            ->when($this->role, fn ($w) => $w->where('role', $this->role))
            ->withCount('orders')->orderBy('role')->orderBy('name')->paginate(20);

        $eligibility = [];
        foreach ($users as $user) {
            if ($user->artistProfile) $eligibility[$user->artistProfile->id] = app(\App\Services\WithdrawalEligibilityService::class)->summary($user->artistProfile);
        }

        $moderation = DB::table('user_moderation_log')->whereIn('user_id', $users->pluck('id'))
            ->where('action', 'deactivated')->orderByDesc('id')->get()->unique('user_id')->keyBy('user_id');
        $evidenceIds = \App\Models\FileUpload::where('source_table', 'user_moderation_evidence')->whereIn('source_id', $moderation->pluck('id'))->pluck('source_id')->flip();
        foreach ($moderation as $log) $log->has_evidence = $evidenceIds->has($log->id);
        return view('livewire.admin.users', ['moderation' => $moderation, 'eligibility' => $eligibility, 'users' => $users, 'ratings' => app(RatingService::class), 'ratingDetails' => $this->ratingDetails(), 'applications' => ArtistApplication::with('user')->where('status','pending')->latest('id')->get()]);
    }
}
