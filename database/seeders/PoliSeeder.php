<?php

namespace Database\Seeders;

use App\Models\Poli;
use Illuminate\Database\Seeder;

class PoliSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        Poli::create(["poli" => "Umum"]);
        Poli::create(["poli" => "KIA"]);
        Poli::create(["poli" => "Gigi & Mulut"]);
        Poli::create(["poli" => "Mata"]);
    }
}
