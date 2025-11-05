<?php

namespace App\Http\Controllers;

use App\Models\Diagnosa;
use App\Models\HubunganKeluarga;
use App\Models\JenisIdentitas;
use App\Models\Kunjungan;
use App\Models\Pasien;
use Barryvdh\DomPDF\Facade\Pdf;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class PasienController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Pasien";
        $this->middleware('can:Pasien_list', ['only' => ['index']]);
        $this->middleware('can:Pasien_create', ['only' => ['store']]);
        $this->middleware('can:Pasien_edit', ['only' => ['edit', 'update']]);
        $this->middleware('can:Pasien_delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $pasiens = Pasien::all();

            return DataTables::of($pasiens)
                ->editColumn('tanggal_lahir', function ($pasiens) {
                    return Carbon::parse($pasiens->tanggal_lahir)->translatedFormat("d/m/Y");
                })
                ->editColumn('created_at', function ($pasiens) {
                    return Carbon::parse($pasiens->created_at)->translatedFormat("d/m/Y H:i:s");
                })
                ->addColumn('encrypt_id', function ($pasiens) {
                    return Crypt::encrypt($pasiens->id);
                })
                ->make(true);
        }
        $data["jenisIdentitas"]    = JenisIdentitas::all();
        $data["hubunganKeluargas"] = HubunganKeluarga::all();
        $data["title"]             = $this->title;
        $data["breadcrumb"]        = [
            [
                "label"  => "Master",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => "Pasien",
                "link"   => "/pasiens",
                "active" => true,
            ],
        ];
        return view("Pasien.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "namaPasien"   => "required",
            "tanggalLahir" => "required",
            "jenisKelamin" => "required",
        ], [
            "namaPasien.required"   => "Nama Pasien tidak boleh kosong",
            "tanggalLahir.required" => "Tanggal Lahir tidak boleh kosong",
            "jenisKelamin.required" => "Pilih salah satu Jenis Kelamin",
        ]);

        if ($validator->fails()) {
            $data = Controller::addErrorReturn($this->title, $validator);
        } else {
            $norm = Controller::generateNorm();
            Pasien::create([
                "no_rm"                => $norm,
                "nama_pegawai"         => $request->namaPegawai,
                "nama_pasien"          => $request->namaPasien,
                "tanggal_lahir"        => $request->tanggalLahir,
                "hubungan_keluarga_id" => $request->hubunganKeluarga,
                "jenis_kelamin"        => $request->jenisKelamin,
                "jenis_identitas_id"   => $request->jenisIdentitas,
                "no_identitas"         => $request->noIdentitas,
            ]);

            $data = Controller::addSuccessReturn($this->title);
        }

        return $data;
    }

    public function edit($id)
    {
        return Pasien::find($id);
    }

    public function show($id)
    {
        $encryptId  = Crypt::decrypt($id);
        $pasien     = Pasien::find($encryptId);
        $title      = $this->title;
        $breadcrumb = [
            [
                "label"  => "Master",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => "Pasien",
                "link"   => "/pasiens",
                "active" => false,
            ],
            [
                "label"  => "View",
                "link"   => false,
                "active" => true,
            ],
        ];
        return view("$this->title.view", compact('title', 'pasien', 'breadcrumb'));
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "editNoRekamMedis" => "required",
            "editNamaPasien"   => "required",
            "editTanggalLahir" => "required",
            "editJenisKelamin" => "required",
        ], [
            "editNoRekamMedis.required" => "No. Rekam Medis tidak boleh kosong",
            "editNamaPasien.required"   => "Nama Pasien tidak boleh kosong",
            "editTanggalLahir.required" => "Tanggal Lahir tidak boleh kosong",
            "editJenisKelamin.required" => "Pilih salah satu Jenis Kelamin",
        ]);

        if ($validator->fails()) {
            $data = Controller::editErrorReturn($this->title, $validator);
        } else {
            $pasien                       = Pasien::find($id);
            $pasien->no_rm                = $request->editNoRekamMedis;
            $pasien->nama_pasien          = $request->editNamaPasien;
            $pasien->tanggal_lahir        = $request->editTanggalLahir;
            $pasien->jenis_kelamin        = $request->editJenisKelamin;
            $pasien->nama_pegawai         = $request->editNamaPegawai;
            $pasien->hubungan_keluarga_id = $request->editHubunganKeluarga;
            $pasien->jenis_identitas_id   = $request->editJenisIdentitas;
            $pasien->no_identitas         = $request->editNoIdentitas;
            $pasien->save();

            $data = Controller::editSuccessReturn($this->title);
        }

        return $data;
    }

    public function destroy($id)
    {
        Pasien::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }

    public function cariNamaTanggalLahir(Request $request)
    {
        $parameter = json_decode($request->parameter);
        $pasien    = Pasien::where("nama_pasien", "LIKE", "%" . $parameter->nama . "%")
            ->where("tanggal_lahir", $parameter->tanggalLahir)->first();

        if ($pasien) {
            $kunjungan = Kunjungan::where('pasien_id', $pasien->id)->whereDate('tanggal_kunjungan', date('Y-m-d'));
            $data      = ["success" => true, "data" => $pasien, "kunjungan" => $kunjungan->get(), "jumlahKunjungan" => $kunjungan->count()];
        } else {
            $data = ["success" => false];
        }

        return $data;
    }

    public function cariBy(Request $request)
    {
        $parameter = json_decode($request->parameter);
        $pasien    = Pasien::where($parameter->key, $parameter->value)->first();
        if ($pasien) {
            $kunjungan = Kunjungan::where('id', $pasien->id)->whereDate('tanggal_kunjungan', date('Y-m-d'))->count();
            $data      = ["success" => true, "data" => $pasien, "kunjungan" => $kunjungan];
        } else {
            $data = ["success" => false];
        }
        return $data;
    }

    public function kunjungan(Request $request)
    {
        $kunjunganId = Crypt::decrypt($request->kunjunganId);
        $kunjungan   = Kunjungan::find($kunjunganId);
        if ($kunjungan["poli_id"] == 3) {
            $blade = "Kunjungan Gigi.pdf";
        } else {
            $blade = "Kunjungan.pdf";
        }
        $data['kunjungan'] = $kunjungan;
        $data['diagnosa']  = $this->getDiagnosa($kunjungan->diagnosa);
        $pdf               = Pdf::loadView($blade, $data)->setPaper('A5', 'portrait');
        return $pdf->stream('invoice.pdf');
    }
}
