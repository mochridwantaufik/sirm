<?php

namespace App\Http\Controllers;

use App\Exports\KunjungansExport;
use App\Models\Kunjungan;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Maatwebsite\Excel\Facades\Excel;
use Yajra\DataTables\Facades\DataTables;

class KunjunganGigiController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Kunjungan Gigi";
        $this->middleware('can:Kunjungan-gigi_list', ['only' => ['index']]);
        $this->middleware('can:Kunjungan-gigi_create', ['only' => ['store']]);
        $this->middleware('can:Kunjungan-gigi_edit', ['only' => ['update']]);
        $this->middleware('can:Kunjungan-gigi_delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $tanggalAwal  = date('Y-m-d 00:00:00', strtotime(explode(' - ', $request->tanggal)[0]));
            $tanggalAkhir = date('Y-m-d 23:59:59', strtotime(explode(' - ', $request->tanggal)[1]));
            $kunjungans   = Kunjungan::select('kunjungans.*', 'pasiens.nama_pasien', 'pasiens.no_rm')
                ->join('pasiens', 'pasiens.id', '=', 'kunjungans.pasien_id')
                ->join('layanans', 'layanans.id', '=', 'kunjungans.layanan_id')
                ->join('polis', 'polis.id', '=', 'kunjungans.poli_id')
                ->where('poli_id', 3)
                ->where('verified_at', "!=", null)
                ->whereBetween('tanggal_kunjungan', [$tanggalAwal, $tanggalAkhir])
                ->orderBy("kunjungans.created_at", "DESC");

            if ($keyword = $request->get('search')['value']) {
                $kunjungans->where('pasiens.nama_pasien', 'like', "%$keyword%");
                $kunjungans->orWhere('pasiens.no_rm', 'like', "%$keyword%");
                $kunjungans->orWhere('tanggal_kunjungan', 'like', "%$keyword%");
            }

            return DataTables::of($kunjungans)
                ->addIndexColumn()
                ->addColumn('layanan', function ($kunjungans) {
                    return $kunjungans->layanan->layanan;
                })
                ->addColumn('poli', function ($kunjungans) {
                    return $kunjungans->poli->poli;
                })
                ->addColumn('pasiens.nama_pasien', function ($kunjungans) {
                    return $kunjungans->pasien->nama_pasien;
                })
                ->addColumn('pasiens.no_rm', function ($kunjungans) {
                    return $kunjungans->pasien->no_rm;
                })
                ->editColumn('tanggal_kunjungan', function ($kunjungans) {
                    return Carbon::parse($kunjungans->tanggal_kunjungan)->translatedFormat("d M Y H:i:s");
                })
                ->addColumn('dokter', function ($kunjungans) {
                    return $kunjungans->dokter->nama ?? null;
                })
                ->make(true);
        } else {
            $data["title"] = $this->title;
            return view("$this->title.index", $data);
        }
    }

    public function export(Request $request)
    {
        $tanggal      = explode(" - ", $request->tanggal);
        $tanggalAwal  = date("Y-m-d", strtotime($tanggal[0]));
        $tanggalAkhir = date("Y-m-d", strtotime($tanggal[1]));
        return Excel::download(new KunjungansExport($tanggalAwal, $tanggalAkhir, 2), "Kunjungan gigi $tanggalAwal - $tanggalAkhir.xlsx");
    }
}
