<?php

namespace App\Http\Controllers;

use App\Models\Layanan;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class LayananController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Layanan";
        $this->middleware('can:Layanan_list', ['only' => ['index']]);
        $this->middleware('can:Layanan_create', ['only' => ['store']]);
        $this->middleware('can:Layanan_edit', ['only' => ['update']]);
        $this->middleware('can:Layanan_delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $layanans = Layanan::all();
            return DataTables::of($layanans)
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
                "label"  => "Layanan",
                "active" => true,
                "link"   => "/layanans",
            ],
        ];
        return view("Layanan.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "layanan" => "required",
        ], [
            "layanan.required" => "layanan tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::addErrorReturn($this->title, $validator);
        } else {
            Layanan::create([
                "layanan" => $request->layanan,
            ]);
            $data = Controller::addSuccessReturn($this->title);
        }

        return $data;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "editLayanan" => "required",
        ], [
            "editLayanan.required" => "Layanan tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::editErrorReturn($this->title, $validator);
        } else {
            $layanan          = Layanan::find($id);
            $layanan->layanan = $request->editLayanan;
            $layanan->save();
            $data = Controller::editSuccessReturn($this->title);
        }

        return $data;
    }

    public function destroy($id)
    {
        Layanan::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }
}
