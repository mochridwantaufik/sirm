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
        Schema::table('kunjungans', function (Blueprint $table) {
            $table->dateTime('medikamentosa_at')->after('anamnesa_at')->nullable();
            $table->boolean('alergi')->after('pelaksanaan_layanan')->nullable();
            $table->boolean('hamil')->after('pelaksanaan_layanan')->nullable();
            $table->boolean('menyusui')->after('pelaksanaan_layanan')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('kunjungans', function (Blueprint $table) {
            $table->dropColumn('medikamentosa_at');
            $table->dropColumn('alergi');
            $table->dropColumn('hamil');
            $table->dropColumn('menyusui');
        });
    }
};
