<?php

namespace App\Http\Controllers;

use App\Models\Medikamentosa;
use App\Models\Satuan;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class MedikamentosaController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Medikamentosa";
        $this->middleware('can:Medikamentosa_list', ['only' => ['index']]);
        $this->middleware('can:Medikamentosa_create', ['only' => ['store']]);
        $this->middleware('can:Medikamentosa_edit', ['only' => ['update']]);
        $this->middleware('can:Medikamentosa_delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $medikamentosas = Medikamentosa::all();
            return DataTables::of($medikamentosas)
                ->addColumn('satuan', function ($medikamentosas) {
                    return ($medikamentosas->satuan) ? $medikamentosas->satuan->nama : null;
                })
                ->make(true);
        }
        $data["satuans"]    = Satuan::all();
        $data["title"]      = $this->title;
        $data["breadcrumb"] = [
            [
                "label"  => "Master",
                "active" => false,
                "link"   => false,
            ],
            [
                "label"  => "Medikamentosa",
                "active" => true,
                "link"   => "/medikamentosas",
            ],
        ];
        return view("$this->title.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "nama"   => "required",
            "satuan" => "required",
            "harga"  => "required",
        ], [
            "nama.required"   => "Nama tidak boleh kosong",
            "harga.required"  => "Harga tidak boleh kosong",
            "satuan.required" => "Pilih salah satu satuan",
        ]);

        if ($validator->fails()) {
            $data = Controller::addErrorReturn($this->title, $validator);
        } else {
            Medikamentosa::create([
                "nama"      => $request->nama,
                "satuan_id" => $request->satuan,
                "harga"     => $request->harga,
            ]);
            $data = Controller::addSuccessReturn($this->title);
        }

        return $data;
    }

    public function edit($id)
    {
        $medikamentosa = Medikamentosa::find($id);
        $data          = [
            "medikamentosa" => $medikamentosa,
            "satuan"        => $medikamentosa->satuan->nama,
        ];
        return $medikamentosa;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "editNama"   => "required",
            "editSatuan" => "required",
            "editHarga"  => "required",
        ], [
            "editNama.required"   => "Nama tidak boleh kosong",
            "editHarga.required"  => "Harga tidak boleh kosong",
            "editSatuan.required" => "Pilih salah satu satuan",
        ]);

        if ($validator->fails()) {
            $data = Controller::editErrorReturn($this->title, $validator);
        } else {
            $medikamentosa            = Medikamentosa::find($id);
            $medikamentosa->nama      = $request->editNama;
            $medikamentosa->satuan_id = $request->editSatuan;
            $medikamentosa->harga     = $request->editHarga;
            $medikamentosa->save();
            $data = Controller::editSuccessReturn($this->title);
        }

        return $data;
    }

    public function destroy($id)
    {
        Medikamentosa::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }
}
