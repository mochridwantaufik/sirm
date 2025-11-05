<?php

namespace App\Exports;

use App\Models\Kunjungan;
use Illuminate\Contracts\View\View;
use Maatwebsite\Excel\Concerns\FromView;
use Maatwebsite\Excel\Concerns\ShouldAutoSize;

class KunjungansExport implements FromView, ShouldAutoSize
{

    public function __construct($tanggalAwal, $tanggalAkhir, $kategori)
    {
        $this->tanggalAwal  = $tanggalAwal;
        $this->tanggalAkhir = $tanggalAkhir;
        $this->kategori     = $kategori;
    }

    public function view(): View
    {
        $kunjungans = Kunjungan::
            select("kunjungans.tanggal_kunjungan",
            "a.no_rm",
            "a.nama_pasien",
            "b.nama as nama_dokter",
            "c.nama as nama_paramedis",
            "kunjungans.diagnosa",
            "d.poli",
            "e.layanan",
            "f.jumlah",
            "g.nama as nama_obat",
            "h.nama as nama_satuan",
            "i.pekerjaan",
            "j.fakultas_unit",
            "k.tarif",
            "l.nama as nama_tindakan",
            "kunjungans.id",
            'n.name as nama_diagnosa'
        )
            ->join('pasiens as a', 'a.id', '=', 'kunjungans.pasien_id')
            ->join('operators as b', 'b.id', '=', 'kunjungans.dokter_id')
            ->join('operators as c', 'c.id', '=', 'kunjungans.paramedis_id')
            ->join('polis as d', 'd.id', '=', 'kunjungans.poli_id')
            ->join('layanans as e', 'e.id', '=', 'kunjungans.layanan_id')
            ->leftJoin('medikamentosa_pasiens as f', 'kunjungans.id', '=', 'f.kunjungan_id')
            ->leftJoin('medikamentosas as g', 'f.medikamentosa_id', '=', 'g.id')
            ->leftJoin('satuans as h', 'h.id', '=', 'g.satuan_id')
            ->leftJoin('pekerjaans as i', 'i.id', 'a.pekerjaan_id')
            ->leftJoin('fakultas_units as j', 'j.id', 'a.fakultas_unit_id')
            ->leftJoin('tindakan_pasiens as k', 'k.kunjungan_id', 'kunjungans.id')
            ->leftJoin('tindakans as l', 'l.id', 'k.tindakan_id')
            ->leftJoin('diagnosa_pasiens as m', 'kunjungans.id', 'm.kunjungan_id')
            ->leftJoin('diagnosas as n', 'n.id', 'm.diagnosa_id')
            ->where('verified_at', '!=', null)
            ->where('tanggal_kunjungan', '>=', "$this->tanggalAwal 00:00:00")
            ->where('tanggal_kunjungan', '<=', "$this->tanggalAkhir 23:59:59");

        if ($this->kategori == 1) { // UMUM
            $kunjungans->where('kunjungans.poli_id', '!=', 3);
        } else {
            $kunjungans->where('kunjungans.poli_id', 3);
        }
        $kunjungans = $kunjungans->orderBy('id')->get();

        return view('Kunjungan.export', [
            'kunjungans' => $kunjungans,
        ]);
    }
}
