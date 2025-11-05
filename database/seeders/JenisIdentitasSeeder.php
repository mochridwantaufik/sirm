<?php

namespace Database\Seeders;

use App\Models\JenisIdentitas;
use Illuminate\Database\Seeder;

class JenisIdentitasSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        JenisIdentitas::create(["jenis_identitas" => "No. KK"]);
        JenisIdentitas::create(["jenis_identitas" => "NPM"]);
        JenisIdentitas::create(["jenis_identitas" => "NIK Pegawai"]);
        JenisIdentitas::create(["jenis_identitas" => "No. BPJS"]);
    }
}
