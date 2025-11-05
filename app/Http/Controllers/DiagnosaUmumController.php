<?php

namespace App\Http\Controllers;

use App\Models\Diagnosa;
use App\Models\DiagnosaPasien;
use App\Models\Kunjungan;
use App\Models\Medikamentosa;
use App\Models\Tindakan;
use App\Models\TindakanPasien;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class DiagnosaUmumController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Diagnosa Umum";
        $this->middleware('can:Diagnosa-Umum_list', ['only' => ['index', 'show']]);
        $this->middleware('can:Diagnosa-Umum_edit', ['only' => ['edit', 'update']]);
    }

    public function index()
    {
        $data["title"]      = $this->title;
        $data['breadcrumb'] = [
            [
                "label"  => "Diagnosa Umum",
                "link"   => '/diagnosa-umums',
                "active" => true,
            ],
        ];
        return view("$this->title.index", $data);
    }

    public function show($id, Request $request)
    {
        if ($request->ajax()) {
            $kunjungans = Kunjungan::select('kunjungans.*', 'pasiens.nama_pasien', 'pasiens.no_rm', 'polis.poli', 'layanans.layanan')
                ->join('pasiens', 'pasiens.id', '=', 'kunjungans.pasien_id')
                ->join('layanans', 'layanans.id', '=', 'kunjungans.layanan_id')
                ->join('polis', 'polis.id', '=', 'kunjungans.poli_id')
                ->where('kunjungans.pemeriksaan_suhu', '!=', null)
                ->where('dokter_id', Session::get('id'))
                ->whereDate('tanggal_kunjungan', date('Y-m-d'))
                ->orderBy("kunjungans.created_at", "DESC");

            if ($id == 1) {
                $kunjungans->where('anamnesa_at', null);
            } else {
                $kunjungans->where('anamnesa_at', '!=', null);
            }

            return DataTables::of($kunjungans)
                ->addIndexColumn()
                ->editColumn('id', function ($kunjungans) {
                    return Crypt::encrypt($kunjungans->id);
                })
                ->make(true);
        }
    }

    public function edit($id)
    {
        $id                     = Crypt::decrypt($id);
        $data["kunjungans"]     = Kunjungan::find($id);
        $data["diagnosas"]      = Diagnosa::all();
        $data["tindakans"]      = Tindakan::all();
        $data["medikamentosas"] = Medikamentosa::all();
        $data["pasien"]         = $data["kunjungans"]->pasien;
        $data["title"]          = "Edit $this->title";
        $data['breadcrumb']     = [
            [
                "label"  => "Anamnesa & Diagnosa",
                "link"   => '/anamnesas',
                "active" => false,
            ],
            [
                "label"  => "Edit",
                "link"   => false,
                "active" => true,
            ],
        ];
        return view("$this->title.edit", $data);
    }

    public function update(Request $request, $id)
    {
        $rencanaTindakan = "required";
        $validator       = Validator::make($request->all(), [
            "anamnesa"             => "required",
            // "diagnosa"             => "required",
            "rencanaLayananKlinis" => "required",
            "edukasi"              => "required",
            "tindakan"             => in_array("tindakan", $request->rencanaLayananKlinis, true) ? $rencanaTindakan : "",
        ], [
            "anamnesa.required"             => "Anamnesa tidak boleh kosong",
            // "diagnosa.required"             => "Diagnosa tidak boleh kosong",
            "rencanaLayananKlinis.required" => "Pilih salah satu Rencana Layanan Klinis",
            "edukasi.required"              => "Edukasi belum dilakukan",
            "tindakan.required"             => "Tindakan belum dipilih",
        ]);

        if ($validator->fails()) {
            return redirect()->back()->withInput()->withErrors($validator->errors())->with(["success" => "false", "message" => "Anamnesa dan diagnosa gagal disimpan"]);
        } else {
            $kunjungan                                       = Kunjungan::find(Crypt::decrypt($id));
            $kunjungan->anamnesa                             = $request->anamnesa;
            $kunjungan->diagnosa                             = $request->diagnosa;
            $kunjungan->keterangan                           = $request->keterangan;
            $kunjungan->pelaksanaan_layanan                  = $request->pelaksanaanLayanan;
            $kunjungan->anamnesa_at                          = ($kunjungan->anamnesa_at == null) ? date('Y-m-d H:i:s') : $kunjungan->anamnesa_at;
            $kunjungan->rencana_medikamentosa                = in_array("medikamentosa", $request->rencanaLayananKlinis, true) ? true : false;
            $kunjungan->rencana_tindakan                     = in_array("tindakan", $request->rencanaLayananKlinis, true) ? $request->tindakan : false;
            $kunjungan->rencana_rujuk                        = in_array("rujuk", $request->rencanaLayananKlinis, true) ? true : null;
            $kunjungan->edukasi_penjelasan_penyakit          = in_array("penjelasan_penyakit", $request->edukasi, true) ? true : false;
            $kunjungan->edukasi_hasil_pemeriksaan            = in_array("hasil_pemeriksaan", $request->edukasi, true) ? true : false;
            $kunjungan->edukasi_tindakan_medis               = in_array("tindakan_medis", $request->edukasi, true) ? true : false;
            $kunjungan->edukasi_komplikasi_risiko_pengobatan = in_array("komplikasi_risiko_pengobatan", $request->edukasi, true) ? true : false;
            $kunjungan->edukasi_lain_lain                    = in_array("lain_lain", $request->edukasi, true) ? $request->edukasiDeskripsiLainLain : null;
            $kunjungan->save();

            if ($request->rencanaLayananKlinis) {
                $tindakanPasiens = TindakanPasien::where('kunjungan_id', Crypt::decrypt($id))->get();
                foreach ($tindakanPasiens as $item) {
                    TindakanPasien::destroy($item->id);
                }
                if (isset($request->tindakan)) {
                    foreach ($request->tindakan as $tindakan) {
                        $tindakans                     = Tindakan::find($tindakan);
                        $tindakanPasiens               = new TindakanPasien();
                        $tindakanPasiens->kunjungan_id = Crypt::decrypt($id);
                        $tindakanPasiens->tindakan_id  = $tindakan;
                        $tindakanPasiens->tarif        = $tindakans->tarif;
                        $tindakanPasiens->save();
                    }
                }
            }

            if ($request->diagnosa) {
                $diagnosas = DiagnosaPasien::where('kunjungan_id', Crypt::decrypt($id))->get();
                foreach ($diagnosas as $item) {
                    DiagnosaPasien::destroy($item->id);
                }

                foreach ($request->diagnosa as $diagnosa) {
                    $diagnosaPasien               = new DiagnosaPasien();
                    $diagnosaPasien->kunjungan_id = Crypt::decrypt($id);
                    $diagnosaPasien->diagnosa_id  = $diagnosa;
                    $diagnosaPasien->save();
                }
            }
            return redirect('/diagnosa-umums')->with(["success" => true, "message" => "Anamnesa dan diagnosa berhasil disimpan"]);
        }
    }
}
