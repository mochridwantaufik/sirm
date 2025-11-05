<?php

namespace App\Http\Controllers;

use App\Models\Diagnosa;
use App\Models\Pasien;
use Illuminate\Foundation\Auth\Access\AuthorizesRequests;
use Illuminate\Foundation\Bus\DispatchesJobs;
use Illuminate\Foundation\Validation\ValidatesRequests;
use Illuminate\Routing\Controller as BaseController;
use Illuminate\Support\Facades\Http;

class Controller extends BaseController
{
    use AuthorizesRequests, DispatchesJobs, ValidatesRequests;

    public function generateNorm()
    {
        $pasien = Pasien::orderBy('id', 'desc')->first();
        $last   = ((int) $pasien->no_rm) + 1;
        $nol    = "";
        for ($i = 0; $i < 6 - strlen($last); $i++) {
            $nol .= "0";
        }
        return $nol . $last;
    }

    public function addErrorReturn($title, $validator)
    {
        return [
            "success" => false,
            "message" => "Data $title gagal ditambahkan",
            "error"   => $validator->errors(),
        ];
    }

    public function addSuccessReturn($title, $data = null)
    {
        return [
            "success" => true,
            "message" => "Data $title berhasil ditambahkan",
            "data"    => $data,
        ];
    }

    public function editErrorReturn($title, $validator)
    {
        return [
            "success" => false,
            "message" => "Data $title gagal disimpan",
            "error"   => $validator->errors(),
        ];
    }

    public function editSuccessReturn($title, $data = null)
    {
        return [
            "success" => true,
            "message" => "Data $title berhasil disimpan",
            "data"    => $data,
        ];
    }

    public function destroySuccessReturn($title)
    {
        return [
            "success" => true,
            "message" => "Data $title berhasil dihapus",
        ];
    }

    public function getDataSibika($nik)
    {
        $karyawan = Http::withoutVerifying()
            ->withHeaders([
                "x-api-key" => "Unisba2022@psitek",
            ])
            ->get("https://sibika.unisba.ac.id/api/data-karyawan/$nik");
        return $karyawan;
    }

    public function getDiagnosa($diagnosa)
    {
        $diagnosa = explode(',', trim($diagnosa, '[]'));
        $diag     = array();
        foreach ($diagnosa as $item) {
            $d      = Diagnosa::find(trim($item, '"'));
            $diag[] = $d->name;
        }
        return implode(',', $diag);
    }
}
