<?php

use App\Http\Controllers\DashboardController;
use App\Http\Controllers\DiagnosaController;
use App\Http\Controllers\DiagnosaGigiController;
use App\Http\Controllers\DiagnosaUmumController;
use App\Http\Controllers\HubunganKeluargaController;
use App\Http\Controllers\KontrolInformasiObatController;
use App\Http\Controllers\KunjunganController;
use App\Http\Controllers\KunjunganGigiController;
use App\Http\Controllers\LayananController;
use App\Http\Controllers\LoginController;
use App\Http\Controllers\MedikamentosaController;
use App\Http\Controllers\MedikamentosaPasienController;
use App\Http\Controllers\MenuController;
use App\Http\Controllers\OperatorController;
use App\Http\Controllers\PasienController;
use App\Http\Controllers\PemeriksaanController;
use App\Http\Controllers\PemeriksaanGigiController;
use App\Http\Controllers\PendaftaranController;
use App\Http\Controllers\PermissionController;
use App\Http\Controllers\PoliController;
use App\Http\Controllers\RoleController;
use App\Http\Controllers\TindakanController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
 */

Route::middleware('guest')->group(function () {
    Route::get('/', [LoginController::class, 'index'])->name('login');
    Route::post('/login', [LoginController::class, 'login']);
    Route::post('/login-sisfo', [LoginController::class, 'loginSisfo']);
});

Route::middleware('auth')->group(function () {
    Route::get('/home', [DashboardController::class, 'index']);
    Route::resources([
        'operators'               => OperatorController::class,
        'permissions'             => PermissionController::class,
        'roles'                   => RoleController::class,
        'menus'                   => MenuController::class,
        'pasiens'                 => PasienController::class,
        'layanans'                => LayananController::class,
        'hubungan-keluargas'      => HubunganKeluargaController::class,
        'diagnosas'               => DiagnosaController::class,
        'polis'                   => PoliController::class,
        'medikamentosas'          => MedikamentosaController::class,
        'tindakans'               => TindakanController::class,
        'kunjungans'              => KunjunganController::class,
        'kunjungan-gigis'         => KunjunganGigiController::class,
        'pendaftarans'            => PendaftaranController::class,
        'diagnosa-umums'          => DiagnosaUmumController::class,
        'diagnosa-gigis'          => DiagnosaGigiController::class,
        'medikamentosaPasiens'    => MedikamentosaPasienController::class,
        'pemeriksaans'            => PemeriksaanController::class,
        'pemeriksaan-gigis'       => PemeriksaanGigiController::class,
        'kontrol-informasi-obats' => KontrolInformasiObatController::class,
    ]);

    Route::get('/riwayat-kunjungans/{pasienId}', [KunjunganController::class, 'riwayatKunjungan']);
    Route::get('/kunjungan-export', [KunjunganController::class, 'export']);
    Route::get('/kunjungan-gigi-export', [KunjunganGigiController::class, 'export']);
    Route::get('/pasiens/cari-nama-tanggal-lahir/{parameter}', [PasienController::class, 'cariNamaTanggalLahir']);
    Route::get('/pasien/cari-by/{parameter}', [PasienController::class, 'cariBy']);
    Route::get('/pasiens/kunjungan/{kunjunganId}', [PasienController::class, 'kunjungan']);
    Route::get('/diagnosas/cari-by/{parameter}', [DiagnosaController::class, 'cariBy']);
    Route::get('/ganti-password', [OperatorController::class, 'gantiPassword']);
    Route::post('/ganti-passwords', [OperatorController::class, 'gantiPasswords']);
    Route::post('/menus/set-index', [MenuController::class, 'setIndex']);
    Route::post('/logout', [LoginController::class, 'logout']);
});
