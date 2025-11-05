<?php

namespace App\Http\Controllers;

use App\Models\Kunjungan;
use App\Models\Medikamentosa;
use App\Models\MedikamentosaPasien;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class MedikamentosaPasienController extends Controller
{
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "kunjunganId"          => "required",
            "resepObat"            => "required|array",
            "resepObat.*.namaObat" => "required",
        ], [
            "kunjunganId.required"          => "Pastikan pasien telah terdaftar dalam kunjungan",
            "resepObat.required"            => "Data Resep tidak boleh kosong",
            "resepObat.*.namaObat.required" => "Obat belum dipilih",
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Data medikamentosa gagal ditambahkan",
                "error"   => $validator->errors(),
            ];
        } else {
            $kunjungan                        = Kunjungan::find($request->kunjunganId);
            $kunjungan->hamil                 = $request->hamil;
            $kunjungan->menyusui              = $request->menyusui;
            $kunjungan->alergi                = $request->alergi;
            $kunjungan->rencana_medikamentosa = 1;
            $kunjungan->medikamentosa_at      = date("Y-m-d H:i:s");
            $kunjungan->save();

            foreach ($request->resepObat as $resep) {
                $medikamentosa = Medikamentosa::find($resep["namaObat"]);
                if ($medikamentosa) {
                    MedikamentosaPasien::create([
                        "kunjungan_id"     => $request->kunjunganId,
                        "medikamentosa_id" => $resep["namaObat"],
                        "harga"            => $medikamentosa->harga,
                        "jumlah"           => $resep["jumlah"],
                        "total"            => $medikamentosa->harga * $resep["jumlah"],
                        "dosis"            => $resep["dosis"],
                        "penggunaan"       => $resep["penggunaan"],
                    ]);
                }
            }

            $data = [
                "success" => true,
                "message" => "Data medikamentosa berhasil ditambahkan",
            ];
        }

        return $data;
    }

    public function show($id)
    {
        $medikamentosaPasiens = MedikamentosaPasien::where('kunjungan_id', $id);
        if ($medikamentosaPasiens->count() > 0) {
            $data = [
                "success"        => true,
                "data"           => $medikamentosaPasiens->with('medikamentosa')->get(),
                "medikamentosas" => Medikamentosa::all(),
            ];
            // return $data;
            return view("Rekammedis.medikamentosaPasien", $data);
        } else {
            $data = [
                "success" => false,
            ];
            return $data;
        }

    }

    public function update($id, Request $request)
    {
        $validator = Validator::make($request->all(), [
            "kunjunganId"  => "required",
            "namaObat.*"   => "required",
            "jumlah.*"     => "required",
            "dosis.*"      => "required",
            "penggunaan.*" => "required",
        ], [
            "kunjunganId.required"  => "Pastikan pasien telah terdaftar dalam kunjungan",
            "namaObat.*.required"   => "Pilih salah satu obat",
            "jumlah.*.required"     => "Jumlah Obat tidak boleh kosong",
            "dosis.*.required"      => "Dosis tidak boleh kosong",
            "penggunaan.*.required" => "Penggunaan tidak boleh kosong",
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Data medikamentosa gagal diupdate",
                "error"   => $validator->errors(),
            ];
        } else {
            $kunjungan           = Kunjungan::find($request->kunjunganId);
            $kunjungan->hamil    = $request->hamil;
            $kunjungan->menyusui = $request->menyusui;
            $kunjungan->alergi   = $request->alergi;
            $kunjungan->save();

            $medikamentosaPasiens = MedikamentosaPasien::where('kunjungan_id', $kunjungan->id)->get();
            foreach ($medikamentosaPasiens as $data) {
                $medikamentosaPasien = MedikamentosaPasien::find($data->id);
                if (isset($request->namaObat[$data->id])) {
                    $medikamentosa                         = Medikamentosa::find($medikamentosaPasien->medikamentosa_id);
                    $medikamentosaPasien->medikamentosa_id = $request->namaObat[$data->id];
                    $medikamentosaPasien->harga            = $medikamentosa->harga;
                    $medikamentosaPasien->jumlah           = $request->jumlah[$data->id];
                    $medikamentosaPasien->total            = $request->jumlah[$data->id] * $medikamentosa->harga;
                    $medikamentosaPasien->dosis            = $request->dosis[$data->id];
                    $medikamentosaPasien->penggunaan       = $request->penggunaan[$data->id];
                    $medikamentosaPasien->save();
                } else {
                    $medikamentosaPasien->destroy($data->id);
                }
            }

            if ($request->resepObat) {
                foreach ($request->resepObat as $resep) {
                    if (isset($resep["namaObat"])) {
                        $medikamentosa = Medikamentosa::find($resep["namaObat"]);
                        if ($medikamentosa) {
                            MedikamentosaPasien::create([
                                "kunjungan_id"     => $request->kunjunganId,
                                "medikamentosa_id" => $resep["namaObat"],
                                "harga"            => $medikamentosa->harga,
                                "jumlah"           => $resep["jumlah"],
                                "total"            => $medikamentosa->harga * $resep["jumlah"],
                                "dosis"            => $resep["dosis"],
                                "penggunaan"       => $resep["penggunaan"],
                            ]);
                        }
                    }
                }
            }

            $data = [
                "success" => true,
                "message" => "Data medikamentosa berhasil diupdate",
            ];
        }

        return $data;
    }

    public function destroy($id)
    {
        MedikamentosaPasien::destroy($id);
        return Controller::destroySuccessReturn("Medikamentosa Pasien");
    }
}
