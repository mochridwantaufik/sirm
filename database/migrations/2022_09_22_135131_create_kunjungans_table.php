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
        Schema::create('kunjungans', function (Blueprint $table) {
            $table->id();
            $table->foreignId("pasien_id");
            $table->dateTime("tanggal_kunjungan");
            $table->foreignId("layanan_id")->nullable();
            $table->foreignId("dokter_id")->nullable();
            $table->float("pemeriksaan_suhu")->nullable();
            $table->float("pemeriksaan_tensi")->nullable();
            $table->string("pemeriksaan_tekanan_darah")->nullable();
            $table->tinyInteger("pemeriksaan_pernafasan")->nullable();
            $table->tinyText("pemeriksaan_penunjang")->nullable();
            $table->boolean("edukasi_penjelasan_penyakit")->nullable();
            $table->boolean("edukasi_hasil_pemeriksaan")->nullable();
            $table->boolean("edukasi_tindakan_medis")->nullable();
            $table->boolean("edukasi_komplikasi_risiko_pengobatan")->nullable();
            $table->tinyText("edukasi_lain_lain")->nullable();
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
        Schema::dropIfExists('kunjungans');
    }
};
