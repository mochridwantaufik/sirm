<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Http;

class ApiData extends Model
{

    public static function getDataKaryawan($nik)
    {
        $karyawan = Http::get("https://simas.unisba.ac.id/api/lihat_biodata_karyawan.php?nik=$nik&key=psitek2020");
        if ($karyawan["info"]) {
            $data     = $karyawan["data"][0];
            $karyawan = [
                "nama" => $data["nama"],
                "foto" => $data["foto"],
            ];
        } else {
            $karyawan = null;
        }
        return $karyawan;
    }

    public static function getDiagnosa($diagnosa)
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
