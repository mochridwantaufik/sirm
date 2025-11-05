<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Medikamentosa extends Model
{
    use HasFactory;

    protected $guarded = ["id"];

    public function satuan()
    {
        return $this->belongsTo(Satuan::class);
    }

    public function medikamentosaPasien()
    {
        return $this->hasOne(MedikamentosaPasien::class);
    }
}
