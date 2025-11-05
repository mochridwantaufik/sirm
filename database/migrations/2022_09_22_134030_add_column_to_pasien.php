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
        Schema::table('pasiens', function (Blueprint $table) {
            $table->string('no_identitas')->nullable()->after('jenis_identitas_id');
            $table->string('nama_pegawai')->nullable()->change();
            $table->string('jenis_identitas_id')->nullable()->change();
            $table->string('hubungan_keluarga_id')->nullable()->change();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('pasiens', function (Blueprint $table) {
            $table->dropColumn('no_identitas');
            $table->string('nama_pegawai')->change();
            $table->string('jenis_identitas_id')->change();
            $table->string('hubungan_keluarga_id')->change();
        });
    }
};
