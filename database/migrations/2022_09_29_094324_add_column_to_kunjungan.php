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
            $table->string("diagnosa")->after('anamnesa')->nullable();
            $table->boolean("rencana_medikamentosa")->nullable();
            $table->boolean("rencana_tindakan")->nullable();
            $table->boolean("rencana_rujuk")->nullable();
            $table->text("pelaksanaan_layanan")->nullable();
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
            $table->dropColumn("diagnosa");
            $table->dropColumn("rencana_medikamentosa");
            $table->dropColumn("rencana_tindakan");
            $table->dropColumn("rencana_rujuk");
            $table->dropColumn("pelaksanaan_layanan");
        });
    }
};
