<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Satuan extends Model
{
    use HasFactory;

    protected $guarded = ["id"];

    public function medikamentosas()
    {
        return $this->hasMany(Medikamentosa::class);
    }
}
