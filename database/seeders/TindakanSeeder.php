<?php

namespace Database\Seeders;

use App\Models\Tindakan;
use Illuminate\Database\Seeder;

class TindakanSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        Tindakan::create(["nama" => "Ekstraksi ø≤ 2 cm", "tarif" => 170000]);
        Tindakan::create(["nama" => "Ekstraks ø≥ 2 cm", "tarif" => 220000]);
        Tindakan::create(["nama" => "Copral Minor telinga", "tarif" => 35000]);
        Tindakan::create(["nama" => "Insisi Abses", "tarif" => 50000]);
        Tindakan::create(["nama" => "Cros Insisi", "tarif" => 50000]);
        Tindakan::create(["nama" => "Eksterpasi kuku", "tarif" => 150000]);
        Tindakan::create(["nama" => "Ekstraksi Serumen", "tarif" => 35000]);
        Tindakan::create(["nama" => "Hecting 1-3 Jahitan", "tarif" => 150000]);
        Tindakan::create(["nama" => "Hecting selanjutnya", "tarif" => 20000]);
        Tindakan::create(["nama" => "Aff Hecting (per hecting)", "tarif" => 7000]);
        Tindakan::create(["nama" => "Spooling Telinga", "tarif" => 50000]);
        Tindakan::create(["nama" => "EKG", "tarif" => 75000]);
        Tindakan::create(["nama" => "Injeksi i.v", "tarif" => 20000]);
        Tindakan::create(["nama" => "Injeksi i.m", "tarif" => 10000]);
        Tindakan::create(["nama" => "Injeksi i.c", "tarif" => 10000]);
        Tindakan::create(["nama" => "Injeksi s.c", "tarif" => 10000]);
        Tindakan::create(["nama" => "Irigasi Mata", "tarif" => 80000]);
        Tindakan::create(["nama" => "Nebu", "tarif" => 40000]);
        Tindakan::create(["nama" => "WT / GV Ringan", "tarif" => 40000]);
        Tindakan::create(["nama" => "WT / GV Sedang", "tarif" => 70000]);
        Tindakan::create(["nama" => "WT / GV Berat", "tarif" => 100000]);
        Tindakan::create(["nama" => "Debridement", "tarif" => 40000]);
        Tindakan::create(["nama" => "Col", "tarif" => 35000]);
        Tindakan::create(["nama" => "GD", "tarif" => 20000]);
        Tindakan::create(["nama" => "AU", "tarif" => 25000]);
        Tindakan::create(["nama" => "Kemas Ulang Resep", "tarif" => 2500]);
        Tindakan::create(["nama" => "Racikan Cair/resep", "tarif" => 7500]);
        Tindakan::create(["nama" => "Racikan Solid/resep", "tarif" => 7500]);
        Tindakan::create(["nama" => "Racikan Semisolid/resep", "tarif" => 7500]);
        Tindakan::create(["nama" => "Racik Kapsul & Puyer/bungkus/kaps", "tarif" => 500]);
        Tindakan::create(["nama" => "Solid Resep", "tarif" => 7500]);
        Tindakan::create(["nama" => "Swab Antigen", "tarif" => 30000]);
        Tindakan::create(["nama" => "PCR", "tarif" => 30000]);
        Tindakan::create(["nama" => "Pemeriksaan Mata", "tarif" => 40000]);
        Tindakan::create(["nama" => "Persalinan pervaginam", "tarif" => 700000]);
        Tindakan::create(["nama" => "ANC", "tarif" => 50000]);
        Tindakan::create(["nama" => "PNC", "tarif" => 25000]);
        Tindakan::create(["nama" => "Pemeriksaan BBL", "tarif" => 25000]);
        Tindakan::create(["nama" => "KB Cyclo/Depo", "tarif" => 15000]);
        Tindakan::create(["nama" => "KB Pasang IUD", "tarif" => 100000]);
        Tindakan::create(["nama" => "KB Lepas IUD", "tarif" => 100000]);
        Tindakan::create(["nama" => "Vaksin BCG", "tarif" => 40000]);
        Tindakan::create(["nama" => "Vaksin TD", "tarif" => 15000]);
        Tindakan::create(["nama" => "Vaksin HB 0", "tarif" => 35000]);
        Tindakan::create(["nama" => "Vaksin Campak", "tarif" => 40000]);
        Tindakan::create(["nama" => "Vaksin DPT", "tarif" => 35000]);
        Tindakan::create(["nama" => "Vaksin IPV", "tarif" => 40000]);
        Tindakan::create(["nama" => "Vaksin PCV", "tarif" => 40000]);
        Tindakan::create(["nama" => "Vaksin Polio", "tarif" => 15000]);
        Tindakan::create(["nama" => "Kontrol IUD", "tarif" => 40000]);
        Tindakan::create(["nama" => "Breastcare", "tarif" => 65000]);

    }
}
