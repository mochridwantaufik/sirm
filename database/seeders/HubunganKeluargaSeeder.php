<?php

namespace Database\Seeders;

use App\Models\HubunganKeluarga;
use Illuminate\Database\Seeder;

class HubunganKeluargaSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        HubunganKeluarga::create(["hubungan_keluarga" => "Ayah"]);
        HubunganKeluarga::create(["hubungan_keluarga" => "Ibu"]);
        HubunganKeluarga::create(["hubungan_keluarga" => "Anak"]);
        HubunganKeluarga::create(["hubungan_keluarga" => "Saudara"]);
    }
}
