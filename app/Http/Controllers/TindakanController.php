<?php

namespace App\Http\Controllers;

use App\Models\Tindakan;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class TindakanController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Tindakan";
        $this->middleware('can:Tindakan_list', ['only' => ['index']]);
        $this->middleware('can:Tindakan_create', ['only' => ['store']]);
        $this->middleware('can:Tindakan_edit', ['only' => ['update']]);
        $this->middleware('can:Tindakan_delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $tindakans = Tindakan::all();
            return DataTables::of($tindakans)
                ->addColumn('satuan', function ($tindakans) {
                    return ($tindakans->satuan) ? $tindakans->satuan->nama : null;
                })
                ->make(true);
        }
        $data["title"]      = $this->title;
        $data["breadcrumb"] = [
            [
                "label"  => "Master",
                "active" => false,
                "link"   => false,
            ],
            [
                "label"  => "Tindakan",
                "active" => true,
                "link"   => "/tindakans",
            ],
        ];
        return view("$this->title.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "nama"  => "required",
            "tarif" => "required",
        ], [
            "nama.required"  => "Nama tidak boleh kosong",
            "tarif.required" => "Tarif tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::addErrorReturn($this->title, $validator);
        } else {
            Tindakan::create([
                "nama"  => $request->nama,
                "tarif" => $request->tarif,
            ]);
            $data = Controller::addSuccessReturn($this->title);
        }

        return $data;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "editNama"  => "required",
            "editTarif" => "required",
        ], [
            "editNama.required"  => "Nama tidak boleh kosong",
            "editTarif.required" => "Tarif tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::editErrorReturn($this->title, $validator);
        } else {
            $medikamentosa        = Tindakan::find($id);
            $medikamentosa->nama  = $request->editNama;
            $medikamentosa->tarif = $request->editTarif;
            $medikamentosa->save();
            $data = Controller::editSuccessReturn($this->title);
        }

        return $data;
    }

    public function destroy($id)
    {
        Tindakan::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }
}
