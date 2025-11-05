<?php

namespace App\Http\Controllers;

use App\Models\PemeriksaanGigi;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Validator;

class PemeriksaanGigiController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Pemeriksaan Gigi";
        $this->middleware('can:Diagnosa-Gigi_list', ['only' => ['index', 'store', 'show']]);
        $this->middleware('can:Diagnosa-Gigi_edit', ['only' => ['update']]);
    }

    public function edit($id)
    {
        $id     = explode(',', $id);
        $posisi = $id[0];
        $id     = Crypt::decrypt($id[1]);

        $pemeriksaanGigi = PemeriksaanGigi::where([
            'kunjungan_id' => $id,
            'posisi'       => $posisi,
        ]);

        return [
            "count" => $pemeriksaanGigi->count(),
            "data"  => $pemeriksaanGigi->first(),
        ];
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "kunjunganId"            => "required",
            "posisi"                 => "required",
            "pemeriksaanKondisiGigi" => "required",
        ], [
            "kunjunganId.required"            => "Kunjungan Id tidak boleh kosong",
            "posisi.required"                 => "Pastikan posisi gigi telah dipilih",
            "pemeriksaanKondisiGigi.required" => "Hasil pemeriksaan tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = $this->addErrorReturn($this->title, $validator);
        } else {
            if ($request->id) {
                $pemeriksaanGigi                    = PemeriksaanGigi::find($request->id);
                $pemeriksaanGigi->hasil_pemeriksaan = $request->pemeriksaanKondisiGigi;
                $pemeriksaanGigi->save();

                $data = $this->editSuccessReturn($this->title, ["posisi" => $pemeriksaanGigi->posisi, "hasilPemeriksaan" => $request->pemeriksaanKondisiGigi]);
            } else {
                PemeriksaanGigi::create([
                    "posisi"            => $request->posisi,
                    "kunjungan_id"      => Crypt::decrypt($request->kunjunganId),
                    "hasil_pemeriksaan" => $request->pemeriksaanKondisiGigi,
                ]);

                $data = $this->addSuccessReturn($this->title, ["posisi" => $request->posisi, "hasilPemeriksaan" => $request->pemeriksaanKondisiGigi]);
            }
        }
        return $data;
    }

    public function destroy($id)
    {
        PemeriksaanGigi::destroy($id);
        return Controller::destroySuccessReturn($this->title);
    }
}
