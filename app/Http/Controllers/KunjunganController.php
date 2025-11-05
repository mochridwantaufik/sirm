<?php

namespace App\Http\Controllers;

use App\Exports\KunjungansExport;
use App\Models\Kunjungan;
use App\Models\Pasien;
use Barryvdh\DomPDF\Facade\Pdf;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Date;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\Validator;
use Maatwebsite\Excel\Facades\Excel;
use Yajra\DataTables\Facades\DataTables;

class KunjunganController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Kunjungan";
        // $this->middleware('can:Pendaftaran_list|Kunjungan_list', ['only' => ['index']]);
        $this->middleware('role_or_permission:Kepala UPT|Pendaftaran_list', ['only' => ['index']]);
        $this->middleware('can:Pendaftaran_create', ['only' => ['store']]);
        $this->middleware('can:Pendaftaran_edit', ['only' => ['update']]);
        $this->middleware('can:Pendaftaran_delete', ['only' => ['destroy']]);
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
                ->where('poli_id', "!=", 3)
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

    public function show($id, Request $request)
    {
        dd($request->all());
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "namaPasien"   => "required",
            "tanggalLahir" => "required",
            "jenisKelamin" => "required",
            "layanan"      => "required",
            "poli"         => "required",
            "dokter"       => "required",
            "paramedis"    => "required",
            "kontak"       => "required|max:13",
            "alamat"       => "required|max:255",
        ], [
            "namaPasien.required"   => "Nama Pasien tidak boleh kosong",
            "tanggalLahir.required" => "Tanggal tidak boleh kosong",
            "jenisKelamin.required" => "Pilih salah satu Jenis Kelamin",
            "layanan.required"      => "Pilih salah satu layanan",
            "poli.required"         => "Pilih salah satu poli",
            "dokter.required"       => "Pilih salah satu dokter",
            "paramedis.required"    => "Pilih salah satu paramedis",
            "kontak.required"       => "No. Kontak tidak boleh kosong",
            "kontak.max"            => "No. Kontak tidak boleh lebih dari 13 Karakter",
            "alamat.required"       => "Alamat tidak boleh kosong",
            "alamat.max"            => "No. Kontak tidak boleh lebih dari 255 Karakter",
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Data pendaftaran gagal ditambahkan",
                "error"   => $validator->errors(),
            ];
        } else {
            if (!$request->noRekamMedis) { // Pasien Baru
                $norm   = Controller::generateNorm();
                $pasien = Pasien::create([
                    "no_rm"                => $norm,
                    "nama_pegawai"         => $request->namaPegawai,
                    "nama_pasien"          => $request->namaPasien,
                    "tanggal_lahir"        => $request->tanggalLahir,
                    "hubungan_keluarga_id" => $request->hubunganKeluarga,
                    "jenis_kelamin"        => $request->jenisKelamin,
                    "jenis_identitas_id"   => $request->jenisIdentitas,
                    "no_identitas"         => $request->noIdentitas,
                    "no_bpjs"              => $request->noBpjs,
                    "kontak"               => $request->kontak,
                    "alamat"               => $request->alamat,
                    "pekerjaan_id"         => $request->pekerjaan,
                    "fakultas_unit_id"     => $request->fakultasUnit,
                ]);
            } else { // Pasien lama

                $pasien                       = Pasien::where(["no_rm" => $request->noRekamMedis])->first();
                $pasien->nama_pegawai         = $request->namaPegawai;
                $pasien->nama_pasien          = $request->namaPasien;
                $pasien->tanggal_lahir        = $request->tanggalLahir;
                $pasien->hubungan_keluarga_id = $request->hubunganKeluarga;
                $pasien->jenis_kelamin        = $request->jenisKelamin;
                $pasien->jenis_identitas_id   = $request->jenisIdentitas;
                $pasien->no_identitas         = $request->noIdentitas;
                $pasien->kontak               = $request->kontak;
                $pasien->alamat               = $request->alamat;
                $pasien->no_bpjs              = ($request->noBpjs) ? $request->noBpjs : $pasien->noBpjs;
                $pasien->pekerjaan_id         = $request->pekerjaan;
                $pasien->fakultas_unit_id     = $request->fakultasUnit;
                $pasien->save();
            }

            Kunjungan::create([
                "pasien_id"         => $pasien->id,
                "tanggal_kunjungan" => date("Y-m-d H:i:s"),
                "layanan_id"        => $request->layanan,
                "poli_id"           => $request->poli,
                "dokter_id"         => $request->dokter,
                "created_by"        => Session::get('id'),
                "paramedis_id"      => $request->paramedis,
            ]);
            $data = [
                "success" => true,
                "message" => "Data pendaftaran berhasil ditambahkan",
            ];
        }

        return $data;
    }

    public function edit($id)
    {
        $id         = Crypt::decrypt($id);
        $kunjungans = Kunjungan::find($id);
        $data       = [
            "pasiens"        => $kunjungans->pasien,
            "layanan"        => $kunjungans->layanan,
            "poli"           => $kunjungans->poli,
            "medikamentosas" => $kunjungans->medikamentosaPasiens,
            "pekerjaans"     => $kunjungans->pasien->pekerjaan->pekerjaan ?? null,
            "dokter"         => $kunjungans->dokter,
            // "medikamentosasPasiens" => $kunjungans->medikamentosaPasiens->medikamentosa,
        ];
        foreach ($kunjungans->medikamentosaPasiens as $item) {
            $data["medikamentosaPasien"][]           = $item->medikamentosa;
            $data["medikamentosaPasien"]["satuan"][] = $item->medikamentosa->satuan;
        }
        if ($kunjungans->diagnosa) {
            $kunjungans["diagnosaPasien"] = $this->getDiagnosa($kunjungans->diagnosa);
        }
        return $kunjungans;
    }

    public function update(Request $request, $id)
    {
        $bpjs      = ($request->editLayanan == 2) ? "required" : "";
        $validator = Validator::make($request->all(), [
            "editNamaPasien"   => "required",
            "editTanggalLahir" => "required",
            "editJenisKelamin" => "required",
            "editLayanan"      => "required",
            "editPoli"         => "required",
            "editDokter"       => "required",
            "editParamedis"    => "required",
            "editNoBpjs"       => $bpjs,
        ], [
            "editNamaPasien.required"   => "Nama Pasien tidak boleh kosong",
            "editTanggalLahir.required" => "Tanggal tidak boleh kosong",
            "editJenisKelamin.required" => "Jenis Kelamin tidak boleh kosong",
            "editLayanan.required"      => "Layanan belum dipilih",
            "editPoli.required"         => "Poli belum dipilih",
            "editDokter.required"       => "Dokter belum dipilih",
            "editParamedis.required"    => "Paramedis belum dipilih",
            "editNoBpjs.required"       => "No. BPJS tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Data pendaftaran gagal disimpan",
                "error"   => $validator->errors(),
            ];
        } else {
            $kunjungan                    = Kunjungan::find(Crypt::decrypt($id));
            $pasien                       = Pasien::find($kunjungan->pasien_id);
            $pasien->nama_pegawai         = $request->editNamaPegawai;
            $pasien->nama_pasien          = $request->editNamaPasien;
            $pasien->tanggal_lahir        = $request->editTanggalLahir;
            $pasien->hubungan_keluarga_id = $request->editHubunganKeluarga;
            $pasien->jenis_kelamin        = $request->editJenisKelamin;
            $pasien->jenis_identitas_id   = $request->editJenisIdentitas;
            $pasien->pekerjaan_id         = $request->editPekerjaan;
            $pasien->fakultas_unit_id     = $request->editFakultasUnit;
            $pasien->no_identitas         = $request->editNoIdentitas;
            $pasien->no_bpjs              = $request->editNoBpjs;
            $pasien->kontak               = $request->editKontak;
            $pasien->alamat               = $request->editAlamat;
            $pasien->save();

            $kunjungan->poli_id      = $request->editPoli;
            $kunjungan->layanan_id   = $request->editLayanan;
            $kunjungan->dokter_id    = $request->editDokter;
            $kunjungan->paramedis_id = $request->editParamedis;
            $kunjungan->save();

            $data = [
                "success" => true,
                "message" => "Data pendaftaran berhasil disimpan",
            ];
        }

        return $data;
    }

    public function destroy($id)
    {
        Kunjungan::destroy($id);
        $data = [
            "success" => true,
            "message" => "Data kunjungan berhasil dihapus (Tidak menghapus data pasien)",
        ];

        return $data;
    }

    public function export(Request $request)
    {
        $tanggal      = explode(" - ", $request->tanggal);
        $tanggalAwal  = date("Y-m-d", strtotime($tanggal[0]));
        $tanggalAkhir = date("Y-m-d", strtotime($tanggal[1]));
        return Excel::download(new KunjungansExport($tanggalAwal, $tanggalAkhir, 1), 'kunjungan.xlsx');
    }

    public function riwayatKunjungan(Request $request)
    {
        $pasienId           = Crypt::decrypt($request->pasienId);
        $kunjungans         = Kunjungan::where("pasien_id", $pasienId)->where('verified_at', '!=', null)->get();
        $data['kunjungans'] = $kunjungans;
        $pdf                = Pdf::loadView("Kunjungan.riwayatKunjungan", $data)->setPaper('A5', 'portrait');
        return $pdf->stream('riwayatKunjungan.pdf');
    }
}
