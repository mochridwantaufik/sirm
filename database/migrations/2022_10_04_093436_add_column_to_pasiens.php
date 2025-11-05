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
            $table->string('alamat')->after('nama_pasien')->nullable();
            $table->string('kontak')->after('nama_pasien')->nullable();
            $table->string('no_bpjs')->after('no_identitas')->nullable();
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
            $table->dropColumn('kontak');
            $table->dropColumn('alamat');
            $table->dropColumn('no_bpjs');
        });
    }
};
