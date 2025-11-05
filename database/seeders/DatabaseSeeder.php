<?php

namespace Database\Seeders;

// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     *
     * @return void
     */
    public function run()
    {
        // $this->call(HubunganKeluargaSeeder::class);
        // $this->call(JenisIdentitasSeeder::class);
        // $this->call(PoliSeeder::class);
        // $this->call(LayananSeeder::class);
        // $this->call(DiagnosaSeeder::class);
        // $this->call(SatuanSeeder::class);
        $this->call(MedikamentosaSeeder::class);
        // $this->call(TindakanSeeder::class);
    }
}
