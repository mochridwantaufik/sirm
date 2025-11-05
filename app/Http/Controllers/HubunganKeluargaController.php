<?php

namespace App\Http\Controllers;

use App\Models\HubunganKeluarga;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Yajra\DataTables\Facades\DataTables;

class HubunganKeluargaController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Hubungan Keluarga";
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $layanans = HubunganKeluarga::all();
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
                "label"  => $this->title,
                "active" => true,
                "link"   => "/hubungan-keluargas",
            ],
        ];
        return view("$this->title.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "hubunganKeluarga" => "required",
        ], [
            "hubunganKeluarga.required" => "Hubungan Keluarga tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::addErrorReturn($this->title, $validator);
        } else {
            HubunganKeluarga::create([
                "hubungan_keluarga" => $request->hubunganKeluarga,
            ]);
            $data = Controller::addSuccessReturn($this->title);
        }

        return $data;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            "editHubunganKeluarga" => "required",
        ], [
            "editHubunganKeluarga.required" => "Hubungan Keluarga tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = Controller::editErrorReturn($this->title, $validator);
        } else {
            $hubunganKeluarga                    = HubunganKeluarga::find($id);
            $hubunganKeluarga->hubungan_keluarga = $request->editHubunganKeluarga;
            $hubunganKeluarga->save();
            $data = Controller::editSuccessReturn($this->title);
        }

        return $data;
    }

    public function destroy($id)
    {
        HubunganKeluarga::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }
}
