<?php

namespace App\Http\Controllers;

use App\Models\Diagnosa;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class DiagnosaController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Diagnosa";
        $this->middleware('can:Diagnosa_list', ['only' => ['index']]);
        $this->middleware('can:Diagnosa_create', ['only' => ['store']]);
        $this->middleware('can:Diagnosa_edit', ['only' => ['update']]);
        $this->middleware('can:Diagnosa_delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $diagnosas = Diagnosa::all();
            return DataTables::of($diagnosas)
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
                "label"  => $this->title,
                "active" => true,
                "link"   => "/diagnosas",
            ],
        ];
        return view("$this->title.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "kode" => "required|max:10",
            "name" => "required",
        ], [
            "kode.required" => "Kode tidak boleh kosong",
            "kode.max"      => "Kode tidak boleh lebih dari 10 karakter",
            "name.required" => "Nama tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::addErrorReturn($this->title, $validator);
        } else {
            Diagnosa::create([
                "kode" => $request->kode,
                "name" => $request->name,
            ]);
            $data = Controller::addSuccessReturn($this->title);
        }

        return $data;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "editKode" => "required|max:10",
            "editName" => "required",
        ], [
            "editName.required" => "Nama tidak boleh kosong",
            "kode.required"     => "Kode tidak boleh kosong",
            "kode.max"          => "Kode tidak boleh lebih dari 10 karakter",
        ]);

        if ($validator->fails()) {
            $data = Controller::editErrorReturn($this->title, $validator);
        } else {
            $name       = Diagnosa::find($id);
            $name->name = $request->editName;
            $name->kode = $request->editKode;
            $name->save();
            $data = Controller::editSuccessReturn($this->title);
        }

        return $data;
    }

    public function destroy($id)
    {
        Diagnosa::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }

    public function cariBy(Request $request)
    {
        $parameter = json_decode($request->parameter);
        $diagnosas = Diagnosa::where("kode", $parameter->value)
            ->orWhere("name", $parameter->value)
            ->get();
        if ($diagnosas) {
            $data = ["success" => true, "data" => $diagnosas];
        } else {
            $data = ["success" => false];
        }
        return $data;
    }
}
