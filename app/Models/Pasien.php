<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Pasien extends Model
{
    use HasFactory;

    protected $guarded = ["id"];

    public function kunjungans()
    {
        return $this->hasMany(Kunjungan::class);
    }

    public function hubunganKeluarga()
    {
        return $this->belongsTo(HubunganKeluarga::class);
    }

    public function jenisIdentitas()
    {
        return $this->belongsTo(JenisIdentitas::class);
    }

    public function pekerjaan()
    {
        return $this->belongsTo(Pekerjaan::class);
    }

    public function fakultasUnit()
    {
        return $this->belongsTo(FakultasUnit::class);
    }
}
