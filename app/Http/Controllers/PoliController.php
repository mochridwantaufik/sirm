<?php

namespace App\Http\Controllers;

use App\Models\Poli;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class PoliController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Poli";
        $this->middleware('can:Poli_list', ['only' => ['index']]);
        $this->middleware('can:Poli_create', ['only' => ['store']]);
        $this->middleware('can:Poli_edit', ['only' => ['update']]);
        $this->middleware('can:Poli_delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $layanans = Poli::all();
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
                "label"  => "Poli",
                "active" => true,
                "link"   => "/polis",
            ],
        ];
        return view("Poli.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "poli" => "required",
        ], [
            "poli.required" => "poli tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::addErrorReturn($this->title, $validator);
        } else {
            Poli::create([
                "poli" => $request->poli,
            ]);
            $data = Controller::addSuccessReturn($this->title);
        }

        return $data;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "editPoli" => "required",
        ], [
            "editPoli.required" => "Poli tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::editErrorReturn($this->title, $validator);
        } else {
            $poli       = Poli::find($id);
            $poli->poli = $request->editPoli;
            $poli->save();
            $data = Controller::editSuccessReturn($this->title);
        }

        return $data;
    }

    public function destroy($id)
    {
        Poli::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }
}
