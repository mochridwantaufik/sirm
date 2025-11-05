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
            $table->dateTime('verified_at')->after('anamnesa_at')->nullable();
            $table->foreignId('verified_by')->after('dokter_id')->nullable();
            $table->foreignId('created_by')->after('poli_id')->nullable();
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
            $table->dropColumn('verified_at');
            $table->dropColumn('verified_by');
            $table->dropColumn('created_by');
        });
    }
};
