<?php

namespace App\Support;

/** Tautan kembali hanya ke halaman internal yang diizinkan. */
class ProductReturnLink
{
    public static function resolve(mixed $from): array
    {
        $fallback = [route('home', [], false), 'Beranda'];
        if (! is_string($from) || strlen($from) > 2048 || ! str_starts_with($from, '/')
            || str_starts_with($from, '//') || str_contains($from, '\\')
            || preg_match('/[\x00-\x1f\x7f]/', $from)) {
            return $fallback;
        }
        $parts = parse_url($from);
        if ($parts === false || isset($parts['scheme'], $parts['host']) || isset($parts['host']) || isset($parts['fragment'])) {
            return $fallback;
        }
        $path = $parts['path'] ?? '';
        $catalog = parse_url(route('catalog', [], false), PHP_URL_PATH);
        $recommendations = parse_url(route('recommendations', [], false), PHP_URL_PATH);
        $shopExample = parse_url(route('artist.shop', ['artist' => 1], false), PHP_URL_PATH);
        $shopPrefix = substr($shopExample, 0, -1);
        if ($path === $catalog) {
            parse_str($parts['query'] ?? '', $query);
            return [$from, isset($query['q']) && is_string($query['q']) && trim($query['q']) !== '' ? 'Hasil pencarian' : 'Katalog'];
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
