<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Spatie\Activitylog\LogOptions;
use Spatie\Activitylog\Traits\LogsActivity;

class Kunjungan extends Model
{
    use HasFactory, LogsActivity;

    protected $guarded = ["id"];

    public function getActivitylogOptions(): LogOptions
    {
        return LogOptions::defaults()
            ->logUnguarded()
            ->logOnlyDirty();
    }

    public function pasien()
    {
        return $this->belongsTo(Pasien::class);
    }

    public function layanan()
    {
        return $this->belongsTo(Layanan::class);
    }

    public function poli()
    {
        return $this->belongsTo(Poli::class);
    }

    public function medikamentosaPasiens()
    {
        return $this->hasMany(MedikamentosaPasien::class);
    }

    public function dokter()
    {
        return $this->belongsTo(Operator::class, "dokter_id", "id");
    }

    public function paramedis()
    {
        return $this->belongsTo(Operator::class, "paramedis_id", "id");
    }

    public function pemeriksaanGigi()
    {
        return $this->hasMany(PemeriksaanGigi::class);
    }
}
