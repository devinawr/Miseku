<?php

namespace App\Support;

/** Tautan kembali hanya ke halaman internal yang diizinkan. */
class ProductReturnLink
{
    public static function resolve(mixed $from): array
    {
        $fallback = [route('home', [], false), 'Beranda'];
        if (is_string($from) && strlen($from) <= 2048 && preg_match('~^https?://~i', $from)) {
            $absolute = parse_url($from);
            $origin = parse_url(request()->getSchemeAndHttpHost());
            if (is_array($absolute) && is_array($origin) && ! isset($absolute['user']) && ! isset($absolute['pass'])
                && ! isset($absolute['fragment']) && strtolower($absolute['scheme'] ?? '') === strtolower($origin['scheme'] ?? '')
                && strtolower($absolute['host'] ?? '') === strtolower($origin['host'] ?? '')
                && ($absolute['port'] ?? null) === ($origin['port'] ?? null)) {
                $from = ($absolute['path'] ?? '/') . (isset($absolute['query']) ? '?' . $absolute['query'] : '');
            }
        }
        if (! is_string($from) || strlen($from) > 2048 || ! str_starts_with($from, '/')
            || str_starts_with($from, '//') || str_contains($from, '\\')
            || preg_match('/[\x00-\x1f\x7f]/', $from)) {
            return $fallback;
        }
        $parts = parse_url($from);
        if ($parts === false || isset($parts['scheme']) || isset($parts['host'])) {
            return $fallback;
        }
        $path = $parts['path'] ?? '';
        $catalog = parse_url(route('catalog', [], false), PHP_URL_PATH);
        $recommendations = parse_url(route('recommendations', [], false), PHP_URL_PATH);
        $shopExample = parse_url(route('artist.shop', ['artist' => 1], false), PHP_URL_PATH);
        $shopPrefix = substr($shopExample, 0, -1);
        $home = parse_url(route('home', [], false), PHP_URL_PATH) ?: '/';
        if ($path === $home) {
            $labels = ['rekomendasi' => 'Rekomendasi', 'baru-rilis' => 'Baru rilis', 'pre-order' => 'Pre-order'];
            $fragment = $parts['fragment'] ?? '';
            return isset($labels[$fragment]) ? [$home.'#'.$fragment, $labels[$fragment]] : $fallback;
        }
        if (isset($parts['fragment'])) return $fallback;
        if ($path === $catalog) {
            parse_str($parts['query'] ?? '', $query);
            $label = isset($query['q']) && is_string($query['q']) && trim($query['q']) !== '' ? 'Hasil pencarian' : match ($query['status'] ?? '') {
                'pre_order' => 'Pre-order', 'ready_stock' => 'Ready Stock', default => 'Katalog',
            };
            return [$from, $label];
        }
        if ($path === $recommendations) {
            return [$from, 'Rekomendasi'];
        }
        if (preg_match('~^'.preg_quote($shopPrefix, '~').'[0-9]+$~D', $path)) {
            return [$from, 'Toko'];
        }
        return $fallback;
    }
}
