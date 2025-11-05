<?php

namespace App\Http\Controllers;

use App\Models\Kunjungan;
use Illuminate\Http\Request;
use Yajra\DataTables\Facades\DataTables;

class DashboardController extends Controller
{
    public function index(Request $request)
    {
        if ($request->ajax()) {
            $kunjungans = Kunjungan::whereDate('tanggal_kunjungan', date('Y-m-d'))
                ->where('verified_at', null)
                ->orderBy('created_at', 'DESC');
            return DataTables::of($kunjungans)
                ->addColumn('nama_pasien', function ($kunjungans) {
                    $nama_pasien = $kunjungans->pasien->nama_pasien;
                    return $nama_pasien;
                })
                ->addColumn('no_rm', function ($kunjungans) {
                    $no_rm = $kunjungans->pasien->no_rm;
                    return $no_rm;
                })
                ->addColumn('poli', function ($kunjungans) {
                    $poli = $kunjungans->poli->poli;
                    return $poli;
                })
                ->addColumn('layanan', function ($kunjungans) {
                    return $kunjungans->layanan->layanan;
                })
                ->addColumn('lokasi', function ($kunjungans) {
                    $lokasi = "Pendaftaran";
                    if ($kunjungans->pemeriksaan_at) {
                        $lokasi = "Pemeriksaan";
                    }
                    if ($kunjungans->anamnesa_at) {
                        $lokasi = "Diagnosa";
                    }
                    return $lokasi;
                })
                ->addColumn('dokter', function ($kunjungans) {
                    return $kunjungans->dokter->nama;
                })
                ->addIndexColumn()
                ->make(true);
        }
        $title = "Home";
        return view('home', compact('title'));
    }
}
