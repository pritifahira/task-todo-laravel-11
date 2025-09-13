<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Concerns\HasUuid;

class Task extends Model
{
    use HasUuid;

    protected $primaryKey = 'uuid';
    public $incrementing = false;
    protected $keyType = 'string';

    protected $fillable = ['user_id','todo','start_date','end_date'];
    protected $casts = [
        'start_date' => 'date',
        'end_date'   => 'date',
    ];

    public function users() {
        return $this->belongsTo(User::class, 'user_id', 'uuid');
    }
}
