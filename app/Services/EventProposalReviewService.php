<?php

namespace App\Services;

use App\Models\Event;
use App\Models\EventProposal;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/** Satu alur keputusan untuk halaman Persetujuan dan Event. */
class EventProposalReviewService
{
    public function decide(int $id, bool $approve, string $note, User $admin): void
    {
        abort_unless($admin->isAdmin(), 403);
        $note = trim($note);
        $key = "proposalNotes.$id";
        if (! $approve && mb_strlen($note) < 5) {
            throw ValidationException::withMessages([$key => 'Alasan penolakan minimal 5 karakter.']);
        }
        if (mb_strlen($note) > 1000) {
            throw ValidationException::withMessages([$key => 'Catatan maksimal 1000 karakter.']);
        }
        DB::transaction(function () use ($id, $approve, $note, $admin, $key) {
            $proposal = EventProposal::whereKey($id)->lockForUpdate()->with('artistProfile')->firstOrFail();
            if ($proposal->status !== 'pending') {
                throw ValidationException::withMessages([$key => 'Usulan ini sudah diputuskan. Muat ulang halaman.']);
            }
            if ($approve && $proposal->end_date->toDateString() < today('Asia/Jakarta')->toDateString()) {
                throw ValidationException::withMessages([$key => 'Tanggal event sudah lewat; tolak atau minta artis mengajukan ulang.']);
            }
            $event = $approve ? Event::create([
                'event_name' => $proposal->event_name, 'location' => $proposal->location,
                'start_date' => $proposal->start_date, 'end_date' => $proposal->end_date,
                'created_by' => $admin->id,
            ]) : null;
            $proposal->update([
                'status' => $approve ? 'approved' : 'rejected', 'reviewed_by' => $admin->id,
                'reviewed_at' => now(), 'review_note' => $note ?: null, 'event_id' => $event?->id,
            ]);
            app(NotificationService::class)->send($proposal->artistProfile->user_id, 'order',
                'Usulan event ' . ($approve ? 'disetujui' : 'ditolak'),
                "Usulan event {$proposal->event_name} " . ($approve ? 'disetujui. Kamu dapat mendaftarkan booth.' : "ditolak. Alasan: {$note}"));
        });
    }
}
