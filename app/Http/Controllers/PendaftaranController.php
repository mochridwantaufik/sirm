<?php

namespace App\Http\Controllers;

use App\Models\FakultasUnit;
use App\Models\HubunganKeluarga;
use App\Models\JenisIdentitas;
use App\Models\Kunjungan;
use App\Models\Layanan;
use App\Models\Operator;
use App\Models\Pekerjaan;
use App\Models\Poli;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Yajra\DataTables\Facades\DataTables;

class PendaftaranController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Pendaftaran";
        $this->middleware('can:Pendaftaran_list', ['only' => ['index']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $kunjungans = Kunjungan::select('kunjungans.*', 'pasiens.nama_pasien', 'pasiens.no_rm', 'layanans.layanan', 'polis.poli', 'operators.nama')
                ->join('pasiens', 'pasiens.id', '=', 'kunjungans.pasien_id')
                ->join('layanans', 'layanans.id', '=', 'kunjungans.layanan_id')
                ->join('polis', 'polis.id', '=', 'kunjungans.poli_id')
                ->join('operators', 'operators.id', '=', 'kunjungans.dokter_id')
                ->where('pemeriksaan_at', null)
                ->whereDate('tanggal_kunjungan', date('Y-m-d'))
                ->orderBy("kunjungans.created_at", "DESC");

            return DataTables::of($kunjungans)
                ->addIndexColumn()
                ->addColumn('crypted_id', function ($kunjungans) {
                    return Crypt::encrypt($kunjungans->id);
                })
                ->make(true);
        } else {
            $data["title"]             = $this->title;
            $data["hubunganKeluargas"] = HubunganKeluarga::all();
            $data["jenisIdentitas"]    = JenisIdentitas::all();
            $data["layanans"]          = Layanan::all();
            $data["polis"]             = Poli::all();
            $data["pekerjaans"]        = Pekerjaan::all();
            $data["fakultasUnits"]     = FakultasUnit::all();
            $data["operators"]         = Operator::role(['Dokter Umum', 'Dokter Gigi & Mulut', 'Bidan'])->get();
            $data["paramedis"]         = Operator::role(['Perawat'])->get();
            return view("Pendaftaran.index", $data);
        }
    }
}
