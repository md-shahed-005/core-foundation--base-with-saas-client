<?php

namespace App\Services;

use App\Models\Attachment;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;

class FileUploadService
{
    /** Validation rules to reuse in any FormRequest. */
    public const IMAGE_RULES = ['image', 'mimes:jpg,jpeg,png,webp', 'max:2048'];
    public const FILE_RULES = ['file', 'mimes:pdf,doc,docx,xls,xlsx,csv,jpg,jpeg,png', 'max:10240'];

    public function store(UploadedFile $file, string $dir = 'uploads', string $disk = 'public'): string
    {
        // hashed filename; never trust the client filename for storage
        return $file->store($dir, $disk);
    }

    public function replace(UploadedFile $file, ?string $oldPath, string $dir, string $disk = 'public'): string
    {
        if ($oldPath) {
            Storage::disk($disk)->delete($oldPath);
        }

        return $this->store($file, $dir, $disk);
    }

    public function attach(Model $model, UploadedFile $file, string $dir = 'attachments'): Attachment
    {
        return $model->attachments()->create([
            'disk' => 'public',
            'path' => $this->store($file, $dir),
            'original_name' => $file->getClientOriginalName(),
            'mime' => $file->getClientMimeType(),
            'size' => $file->getSize(),
            'uploaded_by' => auth()->id(),
        ]);
    }
}