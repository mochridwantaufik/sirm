<?php

namespace App\Http\Controllers;

use App\Models\Kunjungan;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Session;
use Yajra\DataTables\Facades\DataTables;

class KontrolInformasiObatController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Kontrol Pemberian Informasi Obat";
        $this->middleware('can:Kontrol-Informasi-Obat_list', ['only' => ['index', 'show']]);
        $this->middleware('can:Kontrol-Informasi-Obat_create', ['only' => ['create', 'store']]);
        $this->middleware('can:Kontrol-Informasi-Obat_edit', ['only' => ['edit', 'update']]);
        $this->middleware('can:Kontrol-Informasi-Obat_delete', ['only' => ['destroy']]);
    }

    public function index()
    {
        $data["title"]      = $this->title;
        $data['breadcrumb'] = [
            [
                "label"  => $this->title,
                "link"   => '/kontrol-informasi-obats',
                "active" => true,
            ],
        ];
        return view("$this->title.index", $data);
    }

    public function create()
    {
        //
    }

    public function store(Request $request)
    {
        //
    }

    public function show($id, Request $request)
    {
        if ($request->ajax()) {
            $kunjungans = Kunjungan::select('kunjungans.*', 'pasiens.nama_pasien', 'pasiens.no_rm', 'polis.poli', 'layanans.layanan')
                ->join('pasiens', 'pasiens.id', '=', 'kunjungans.pasien_id')
                ->join('layanans', 'layanans.id', '=', 'kunjungans.layanan_id')
                ->join('polis', 'polis.id', '=', 'kunjungans.poli_id')
                ->where('anamnesa_at', '!=', null)
                ->whereDate('kunjungans.tanggal_kunjungan', date('Y-m-d'))
                ->orderBy("kunjungans.created_at", "DESC");

            if ($id == 1) {
                $kunjungans->where('verified_at', null);
            } else {
                $kunjungans->where('verified_at', '!=', null);
            }

            return DataTables::of($kunjungans)
                ->addIndexColumn()
                ->editColumn('crypted_id', function ($kunjungans) {
                    return Crypt::encrypt($kunjungans->id);
                })
                ->editColumn('verified_at', function ($kunjungans) {
                    return ($kunjungans->verified_at) ? Carbon::parse($kunjungans->verified_at)->translatedFormat('d/m/Y H:i:s') : null;
                })
                ->make(true);
        }
    }

    public function edit($id)
    {
        //
    }

    public function update(Request $request, $id)
    {
        $kunjungan              = Kunjungan::find(Crypt::decrypt($id));
        $kunjungan->verified_at = now();
        $kunjungan->verified_by = Session::get('id');
        $kunjungan->save();

        return Controller::editSuccessReturn($this->title);
    }

    public function destroy($id)
    {
        //
    }
}
