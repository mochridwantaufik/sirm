<?php

namespace App\Http\Controllers;

use App\Models\Kunjungan;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class PemeriksaanController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Pemeriksaan";
        $this->middleware('can:Pemeriksaan_list', ['only' => ['index', 'show']]);
        $this->middleware('can:Pemeriksaan_edit', ['only' => ['update']]);
    }

    public function index()
    {
        $data["title"]      = $this->title;
        $data['breadcrumb'] = [
            [
                "label"  => "Pemeriksaan",
                "link"   => '/pemeriksaan',
                "active" => true,
            ],
        ];
        return view("Pemeriksaan.index", $data);
    }

    public function show($id, Request $request)
    {
        if ($request->ajax()) {
            $kunjungans = Kunjungan::select('kunjungans.*', 'pasiens.nama_pasien', 'pasiens.no_rm', 'polis.poli', 'layanans.layanan', 'operators.nama')
                ->join('pasiens', 'pasiens.id', '=', 'kunjungans.pasien_id')
                ->join('layanans', 'layanans.id', '=', 'kunjungans.layanan_id')
                ->join('polis', 'polis.id', '=', 'kunjungans.poli_id')
                ->join('operators', 'operators.id', '=', 'kunjungans.dokter_id')
                ->where('poli_id', '!=', 3)
                ->whereDate('kunjungans.tanggal_kunjungan', date('Y-m-d'))
                ->orderBy("kunjungans.created_at", "DESC");

            if ($id == 1) {
                $kunjungans->where('pemeriksaan_at', null);
            } else {
                $kunjungans->where('pemeriksaan_at', '!=', null);
            }

            return DataTables::of($kunjungans)
                ->addIndexColumn()
                ->editColumn('crypted_id', function ($kunjungans) {
                    return Crypt::encrypt($kunjungans->id);
                })
                ->make(true);
        }
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "pemeriksaanTD" => "required",
            "pemeriksaanN"  => "required",
            "pemeriksaanR"  => "required",
            "pemeriksaanS"  => "required",
        ], [
            "pemeriksaanTD.required" => "TD tidak boleh kosong",
            "pemeriksaanN.required"  => "N tidak boleh kosong",
            "pemeriksaanR.required"  => "R tidak boleh kosong",
            "pemeriksaanS.required"  => "S tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Data pemeriksaan gagal disimpan",
                "error"   => $validator->errors(),
            ];
        } else {
            $id                                   = Crypt::decrypt($id);
            $kunjungan                            = Kunjungan::find($id);
            $kunjungan->pemeriksaan_suhu          = $request->pemeriksaanTD;
            $kunjungan->pemeriksaan_tensi         = $request->pemeriksaanN;
            $kunjungan->pemeriksaan_tekanan_darah = $request->pemeriksaanR;
            $kunjungan->pemeriksaan_pernafasan    = $request->pemeriksaanS;
            $kunjungan->pemeriksaan_penunjang     = $request->pemeriksaanPenunjang;
            $kunjungan->pemeriksaan_at            = ($kunjungan->pemeriksaan_at == null) ? date("Y-m-d H:i:s") : $kunjungan->pemeriksaan_at;
            $kunjungan->save();

            $data = [
                "success" => true,
                "message" => "Data pemeriksaan berhasil disimpan",
            ];
        }

        return $data;
    }
}
