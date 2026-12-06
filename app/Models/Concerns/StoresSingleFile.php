<?php

namespace App\Models\Concerns;

use App\Models\FileUpload;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

/** Foto tunggal disimpan di file_upload; nama atribut lama tetap menjadi akses virtual. */
trait StoresSingleFile
{
    private array $pendingSingleFiles = [];
    private array $singleFileCache = [];

    protected static function bootStoresSingleFile(): void
    {
        static::saved(function ($model) {
            foreach ($model->pendingSingleFiles as $field => $url) {
                $source = $model->singleFileFields()[$field];
                $query = FileUpload::where('source_table', $source)->where('source_id', $model->getKey());
                if (blank($url)) {
                    $query->delete();
                } else {
                    $file = $query->orderBy('id')->first();
                    if ($file) {
                        $file->update(['url' => $url, 'uploaded_by' => Auth::id() ?? $file->uploaded_by]);
                    } else {
                        FileUpload::create(['source_table' => $source, 'source_id' => $model->getKey(), 'url' => $url, 'uploaded_by' => Auth::id(), 'sort_order' => 1]);
                    }
                }
            }
            $model->pendingSingleFiles = [];
            $model->singleFileCache = [];
        });
        static::deleted(function ($model) {
            FileUpload::where('source_id', $model->getKey())->whereIn('source_table', array_values($model->singleFileFields()))->delete();
        });
    }

    /** Simpan baris model dan referensi file dalam satu transaksi. */
    public function save(array $options = [])
    {
        if (! $this->pendingSingleFiles) return parent::save($options);
        return DB::transaction(function () use ($options) {
            if ($this->exists) $this->newQueryWithoutScopes()->whereKey($this->getKey())->lockForUpdate()->firstOrFail();
            return parent::save($options);
        });
    }

    public function getAttribute($key)
    {
        if (is_string($key) && array_key_exists($key, $this->singleFileFields())) {
            if (array_key_exists($key, $this->pendingSingleFiles)) return $this->pendingSingleFiles[$key];
            if (! $this->exists) return null;
            if (! array_key_exists($key, $this->singleFileCache)) {
                $this->singleFileCache[$key] = FileUpload::where('source_table', $this->singleFileFields()[$key])->where('source_id', $this->getKey())->orderBy('id')->value('url');
            }
            return $this->singleFileCache[$key];
        }
        return parent::getAttribute($key);
    }

    public function setAttribute($key, $value)
    {
        if (is_string($key) && array_key_exists($key, $this->singleFileFields())) {
            $this->pendingSingleFiles[$key] = $value;
            return $this;
        }
        return parent::setAttribute($key, $value);
    }
}
