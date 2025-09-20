<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class TaskManager extends Model
{
    use HasFactory;
    protected $fillable = [
        'image',
        'user_id',
        'title',
        'description',
        'due_date',
        'category_id',
        'priority',
    ];

    /**
     * Get the User that owns the TaskManager
     *
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id', 'id');
    }
}
