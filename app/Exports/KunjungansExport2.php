<?php

namespace App\Exports;

use App\Models\Kunjungan;
use Carbon\Carbon;
use Maatwebsite\Excel\Concerns\Exportable;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\ShouldAutoSize;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithMapping;

class KunjungansExport implements FromCollection, WithHeadings, WithMapping, ShouldAutoSize
{
    use Exportable;

    public function __construct($tanggalAwal, $tanggalAkhir)
    {
        $this->tanggalAwal  = $tanggalAwal;
        $this->tanggalAkhir = $tanggalAkhir;
    }

    public function headings(): array
    {
        return [
            'No.',
            'Tanggal',
            'No. Rekam Medis',
            'Nama Lengkap',
            'Status',
            'Poli',
            'Pekerjaan',
            'Fakultas/Unit',
            'Dokter/Bidan/Paramedis',
            'Paramedis',
            'Diagnosis',
            'Terapi',
            'Jumlah',
            'Satuan',
            'Tindakan',
            'Tarif Tindakan',
            'RS Rujukan',
            'Lab Pengantar',
            'Jenis Pemeriksaan Lab',
            'tarif Lab',
        ];
    }

    public function map($kunjungan): array
    {
        $i = 0;
        foreach ($kunjungan->medikamentosaPasiens as $item) {
            if ($i == 0) {
                $data[] = [
                    1,
                    Carbon::parse($kunjungan->tanggal_kunjungan)->translatedFormat('d/m/Y'),
                    $kunjungan->pasien->no_rm,
                    $kunjungan->pasien->nama_pasien,
                    $kunjungan->layanan->layanan,
                    $kunjungan->poli->poli,
                    $kunjungan->pasien->pekerjaan->pekerjaan,
                    $kunjungan->pasien->fakultasUnit->fakultas_unit,
                    $kunjungan->dokter->nama,
                    $kunjungan->paramedis->nama,
                    $kunjungan->diagnosa,
                    $item->medikamentosa->nama,
                    $item->jumlah,
                    $item->medikamentosa->satuan->nama,
                    $kunjungan->rencana_tindakan,
                    $kunjungan->rencana_tindakan,
                    $kunjungan->rencana_rujukan,
                ];
            } else {
                $data[] = [
                    null,
                    null,
                    null,
                    null,
                    null,
                    null,
                    null,
                    null,
                    null,
                    null,
                    null,
                    $item->medikamentosa->nama,
                    $item->jumlah,
                    $item->medikamentosa->satuan->nama,
                    null,
                    null,
                    null,
                ];

            }
            $i++;
        }
        return $data;
    }

    public function collection()
    {
        return Kunjungan::all()
            ->where('verified_at', '!=', null)
            ->where('tanggal_kunjungan', '>=', "$this->tanggalAwal 00:00:00")
            ->where('tanggal_kunjungan', '<=', "$this->tanggalAkhir 23:59:59");
    }
}
