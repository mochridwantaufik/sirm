<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('kontrol_informasi_obats', function (Blueprint $table) {
            $table->id();
            $table->foreignId('kunjungan_id');
            $table->boolean('tanggal_resep');
            $table->boolean('paraf_dokter');
            $table->boolean('identifikasi_pasien');
            $table->boolean('usia_tanggal_lahir');
            $table->boolean('tinggi_badan_berat_badan');
            $table->boolean('nama_obat');
            $table->boolean('kekuatan_sediaan');
            $table->boolean('jumlah_obat');
            $table->boolean('signa');
            $table->boolean('verifikasi');
            $table->boolean('duplikasi');
            $table->boolean('kontra_indikasi');
            $table->boolean('interaksi');
            $table->boolean('dosis_tak_lazim');
            $table->boolean('alergi');
            $table->boolean('benar_obat');
            $table->boolean('benar_dosis');
            $table->boolean('benar_pasien');
            $table->boolean('benar_waktu');
            $table->boolean('benar_rute_pemberian');
            $table->boolean('konseling');
            $table->boolean('PIO');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('kontrol_informasi_obats');
    }
};
