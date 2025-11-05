<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Pekerjaan extends Model
{
    use HasFactory;

    protected $guard = ["id"];

    public function pasien()
    {
        return $this->hasMany(Pasien::class);
    }
}
