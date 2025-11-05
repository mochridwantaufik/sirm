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
        Schema::create('medikamentosa_pasiens', function (Blueprint $table) {
            $table->id();
            $table->foreignId('kunjungan_id');
            $table->foreignId('medikamentosa_id');
            $table->decimal('harga', 8, 2)->nullable();
            $table->integer('jumlah', false)->nullable();
            $table->decimal('total', 8, 2)->nullable();
            $table->string('dosis')->nullable();
            $table->string('penggunaan')->nullable();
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
        Schema::dropIfExists('medikamentosa_pasiens');
    }
};
