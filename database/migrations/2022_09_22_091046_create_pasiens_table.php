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
        Schema::create('pasiens', function (Blueprint $table) {
            $table->id();
            $table->string("no_rm");
            $table->string("nama_pegawai");
            $table->string("nama_pasien");
            $table->foreignId("hubungan_keluarga_id");
            $table->enum("jenis_kelamin", ['L', 'P']);
            $table->foreignId("jenis_identitas_id");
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
        Schema::dropIfExists('pasiens');
    }
};
