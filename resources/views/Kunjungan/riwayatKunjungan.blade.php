<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Riwayat Kunjungan Pasien</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <style>
        body {
            font-size: 9pt;
        }
        table {
            border: 1px solid #111111;
        }
        .garisAtas{
            border-top: 1px solid #111111;
        }
        .garisBawah{
            border-bottom: 1px solid #111111;
        }
        .garisKanan{
            border-right: 1px solid #111111;
        }
        .page-break {
            page-break-after: always;
        }
        .buttonGigi{
            padding: 5px;
        }
        .table-borderless{
            border:none;
        }
    </style>
</head>
<body>
    @foreach ($kunjungans as $kunjungan)
        @if ($kunjungan->poli_id == 3)
            <table width="100%">
                <tr>
                    <td colspan="2" class="garisBawah text-center"><b>STATUS RAWAT JALAN LAYANAN KESEHATAN GIGI & MULUT</b></td>
                </tr>
                <tr>
                    <td class="garisKanan p-1">
                        Nama Pegawai : {{ $kunjungan->pasien->nama_pegawai }}
                        <br>Hub. Keluarga : {{ $kunjungan->pasien->hubunganKeluarga->hubungan_keluarga ?? null }} 
                        <br>Nama Pasien : {{ $kunjungan->pasien->nama_pasien }}
                        <br>No. RM : {{ $kunjungan->pasien->no_rm }}
                        <br>Jenis Kelamin : {{ $kunjungan->pasien->jenis_kelamin }}
                    </td>
                    <td class="align-top p-1">
                        No. {{ $kunjungan->pasien->jenisIdentitas->jenis_identitas }} : {{ $kunjungan->pasien->no_rm }}
                        <br>
                        <br>Tanggal Pemeriksaan : {{ \Carbon\Carbon::parse($kunjungan->tanggal_kunjungan)->translatedFormat('d M Y') }}
                        <br>Dokter : {{ $kunjungan->dokter->nama }}
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="garisAtas p-1">
                        Anamnesa (S)
                        <br>{{ $kunjungan->anamnesa }}
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="garisAtas garisBawah p-1">
                        @php
                            $posisiGigi = [];
                            $keteranganGigi = [];
                            foreach($kunjungan->pemeriksaanGigi as $item){
                                $posisiGigi[] = $item->posisi;
                                $keteranganGigi[] = "$item->posisi : $item->hasil_pemeriksaan";
                            }
                        @endphp
                        <u>Pemeriksaan Fisik (O) :</u>
                        <br>
                        <table class="table-borderless">
                            <thead>
                                <tr class="fw-bold fs-6 text-gray-800">
                                    <th></th>
                                    <th></th>
                                    <th></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKanan5', $posisiGigi, true) ? 'text-danger' : '' }}">V</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKanan4', $posisiGigi, true) ? 'text-danger' : '' }}">IV</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKanan3', $posisiGigi, true) ? 'text-danger' : '' }}">III</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKanan2', $posisiGigi, true) ? 'text-danger' : '' }}">II</span></th>
                                    <th style="border-right:1px solid #555555"><span class="buttonGigi {{ in_array('anakAtasKanan1', $posisiGigi, true) ? 'text-danger' : '' }}">I</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKiri1', $posisiGigi, true) ? 'text-danger' : '' }}">I</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKiri2', $posisiGigi, true) ? 'text-danger' : '' }}">II</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKiri3', $posisiGigi, true) ? 'text-danger' : '' }}">III</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKiri4', $posisiGigi, true) ? 'text-danger' : '' }}">IV</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakAtasKiri5', $posisiGigi, true) ? 'text-danger' : '' }}">V</span></th>
                                    <th></th>
                                    <th></th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr class="border-bottom border-gray-500">
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKanan8', $posisiGigi, true) ? 'text-danger' : '' }}">8</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKanan7', $posisiGigi, true) ? 'text-danger' : '' }}">7</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKanan6', $posisiGigi, true) ? 'text-danger' : '' }}">6</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKanan5', $posisiGigi, true) ? 'text-danger' : '' }}">5</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKanan4', $posisiGigi, true) ? 'text-danger' : '' }}">4</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKanan3', $posisiGigi, true) ? 'text-danger' : '' }}">3</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKanan2', $posisiGigi, true) ? 'text-danger' : '' }}">2</span></td>
                                    <td style="border-right:1px solid #555555"><span class="buttonGigi {{ in_array('dewasaAtasKanan1', $posisiGigi, true) ? 'text-danger' : '' }}">1</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri1', $posisiGigi, true) ? 'text-danger' : '' }}">1</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri2', $posisiGigi, true) ? 'text-danger' : '' }}">2</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri3', $posisiGigi, true) ? 'text-danger' : '' }}">3</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri4', $posisiGigi, true) ? 'text-danger' : '' }}">4</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri5', $posisiGigi, true) ? 'text-danger' : '' }}">5</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri6', $posisiGigi, true) ? 'text-danger' : '' }}">6</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri7', $posisiGigi, true) ? 'text-danger' : '' }}">7</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaAtasKiri8', $posisiGigi, true) ? 'text-danger' : '' }}">8</span></td>
                                </tr>
                                <tr>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKanan8', $posisiGigi, true) ? 'text-danger' : '' }}">8</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKanan7', $posisiGigi, true) ? 'text-danger' : '' }}">7</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKanan6', $posisiGigi, true) ? 'text-danger' : '' }}">6</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKanan5', $posisiGigi, true) ? 'text-danger' : '' }}">5</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKanan4', $posisiGigi, true) ? 'text-danger' : '' }}">4</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKanan3', $posisiGigi, true) ? 'text-danger' : '' }}">3</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKanan2', $posisiGigi, true) ? 'text-danger' : '' }}">2</span></td>
                                    <td style="border-right:1px solid #555555"><span class="buttonGigi {{ in_array('dewasaBawahKanan1', $posisiGigi, true) ? 'text-danger' : '' }}">1</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri1', $posisiGigi, true) ? 'text-danger' : '' }}">1</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri2', $posisiGigi, true) ? 'text-danger' : '' }}">2</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri3', $posisiGigi, true) ? 'text-danger' : '' }}">3</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri4', $posisiGigi, true) ? 'text-danger' : '' }}">4</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri5', $posisiGigi, true) ? 'text-danger' : '' }}">5</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri6', $posisiGigi, true) ? 'text-danger' : '' }}">6</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri7', $posisiGigi, true) ? 'text-danger' : '' }}">7</span></td>
                                    <td><span class="buttonGigi {{ in_array('dewasaBawahKiri8', $posisiGigi, true) ? 'text-danger' : '' }}">8</span></td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr class="fw-bold fs-6 text-gray-800">
                                    <th></th>
                                    <th></th>
                                    <th></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKanan5', $posisiGigi, true) ? 'text-danger' : '' }}">V</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKanan4', $posisiGigi, true) ? 'text-danger' : '' }}">IV</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKanan3', $posisiGigi, true) ? 'text-danger' : '' }}">III</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKanan2', $posisiGigi, true) ? 'text-danger' : '' }}">II</span></th>
                                    <th style="border-right:1px solid #555555"><span class="buttonGigi {{ in_array('anakBawahKanan1', $posisiGigi, true) ? 'text-danger' : '' }}">I</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKiri1', $posisiGigi, true) ? 'text-danger' : '' }}">I</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKiri2', $posisiGigi, true) ? 'text-danger' : '' }}">II</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKiri3', $posisiGigi, true) ? 'text-danger' : '' }}">III</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKiri4', $posisiGigi, true) ? 'text-danger' : '' }}">IV</span></th>
                                    <th><span class="buttonGigi {{ in_array('anakBawahKiri5', $posisiGigi, true) ? 'text-danger' : '' }}">V</span></th>
                                    <th></th>
                                    <th></th>
                                    <th></th>
                                </tr>
                            </tfoot>
                        </table>
                        <span>
                            {{ implode('<br> ', $keteranganGigi) ?? null}}
                        </span>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="garisBawah p-1">
                        <u>Diagnosa (A)</u>
                        <br>
                        {{ ($kunjungan->diagnosa) ? App\Models\ApiData::getDiagnosa($kunjungan->diagnosa) : null }}
                    </td>
                </tr>
                <tr>
                    <td class="garisBawah garisKanan align-top p-1">
                        Rencana Layanan Klinis (P)
                        <ul>
                            @if($kunjungan->rencana_medikamentosa == 1)
                                <li>Medikamentosa</li>
                            @endif
                            @if(isset($kunjungan->rencana_tindakan))
                                <li>Tindakan</li>
                            @endif
                            @if(isset($kunjungan->rencana_rujuk))
                                <li>Rujuk</li>
                            @endif
                        </ul>
                    </td>
                    <td rowspan="2" class="garisBawah align-top p-1">
                        Edukasi :
                        <ul>
                            @if($kunjungan->edukasi_penjelasan_penyakit == 1)
                                <li>Penjelasan Penyakit</li>
                            @endif
                            @if($kunjungan->edukasi_hasil_pemeriksaan == 1)
                                <li>Hasil Pemeriksaan</li>
                            @endif
                            @if($kunjungan->edukasi_tindakan_medis == 1)
                                <li>Tindakan Medis</li>
                            @endif
                            @if($kunjungan->edukasi_komplikasi_risiko_pengobatan == 1)
                                <li>Komplikasi
                                    <br>Risiko Pengobatan
                                </li>
                            @endif
                            @if($kunjungan->edukasi_lain_lain)
                                <li>Lain-Lain
                                    <br>{{ $kunjungan->edukasi_lain_lain }}
                                </li>                        
                            @endif
                        </ul>
                    </td>
                </tr>
                <tr>
                <td rowspan="2" class="garisKanan align-top p-1">
                        Pelaksanaan Layanan (E)
                        <br> {{ $kunjungan->pelaksanaan_layanan }}
                    </td> 
                </tr>
                <tr>
                    <td class="garisKanan align-top p-1">Paraf Dokter
                        <br>{{ $kunjungan->dokter->nik }}    
                    </td> 
                </tr>
            </table>
        @else    
            <table width="100%">
                <tr>
                    <td colspan="2" class="garisBawah text-center"><b>STATUS RAWAT JALAN LAYANAN KESEHATAN UMUM</b></td>
                </tr>
                <tr>
                    <td class="garisKanan p-1">
                        Nama Pegawai : {{ $kunjungan->pasien->nama_pegawai }}
                        <br>Hub. Keluarga : {{ $kunjungan->pasien->hubunganKeluarga->hubungan_keluarga ?? null }} 
                        <br>Nama Pasien : {{ $kunjungan->pasien->nama_pasien }}
                        <br>No. RM : {{ $kunjungan->pasien->no_rm }}
                        <br>Jenis Kelamin : {{ $kunjungan->pasien->jenis_kelamin }}
                    </td>
                    <td class="align-top p-1">
                        No. {{ $kunjungan->pasien->jenisIdentitas->jenis_identitas }} : {{ $kunjungan->pasien->no_rm }}
                        <br>
                        <br>Tanggal Pemeriksaan : {{ \Carbon\Carbon::parse($kunjungan->tanggal_kunjungan)->translatedFormat('d M Y') }}
                        <br>Dokter : {{ $kunjungan->dokter->nama }}
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="garisAtas p-1">
                        Anamnesa (S)
                        <br>{{ $kunjungan->anamnesa }}
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="garisAtas garisBawah p-1">
                        <u>Pemeriksaan Fisik (O) :</u>
                        <br>
                        Tanda Vital : TD=<u>{{$kunjungan->pemeriksaan_suhu ?? '-'}}</u>mmHg: N=<u>{{$kunjungan->pemeriksaan_tensi ?? '-'}}</u>x/menit;
                        R=<u>{{$kunjungan->pemeriksaan_tekanan_darah ?? '-'}}</u>x/Menit; S=<u>{{$kunjungan->pemeriksaan->pernafasan ?? '-'}}</u>C
                        <br>
                        <br>
                        <br>
                        <u>Pemeriksaan Penunjang (jika diperlukan) :</u><br>
                        {{ $kunjungan->pemeriksaan_penunjang ?? null }}
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="garisBawah p-1">
                        <u>Diagnosa (A)</u>
                        <br>
                        {{ ($kunjungan->diagnosa) ? App\Models\ApiData::getDiagnosa($kunjungan->diagnosa) : null }}
                    </td>
                </tr>
                <tr>
                    <td class="garisBawah garisKanan align-top p-1">
                        Rencana Layanan Klinis (P)
                        <ul>
                            @if($kunjungan->rencana_medikamentosa == 1)
                                <li>Medikamentosa</li>
                            @endif
                            @if(isset($kunjungan->rencana_tindakan))
                                <li>Tindakan</li>
                            @endif
                            @if(isset($kunjungan->rencana_rujuk))
                                <li>Rujuk</li>
                            @endif
                        </ul>
                    </td>
                    <td rowspan="2" class="garisBawah align-top p-1">
                        Edukasi :
                        <ul>
                            @if($kunjungan->edukasi_penjelasan_penyakit == 1)
                                <li>Penjelasan Penyakit</li>
                            @endif
                            @if($kunjungan->edukasi_hasil_pemeriksaan == 1)
                                <li>Hasil Pemeriksaan</li>
                            @endif
                            @if($kunjungan->edukasi_tindakan_medis == 1)
                                <li>Tindakan Medis</li>
                            @endif
                            @if($kunjungan->edukasi_komplikasi_risiko_pengobatan == 1)
                                <li>Komplikasi
                                    <br>Risiko Pengobatan
                                </li>
                            @endif
                            @if($kunjungan->edukasi_lain_lain)
                                <li>Lain-Lain
                                    <br>{{ $kunjungan->edukasi_lain_lain }}
                                </li>                        
                            @endif
                        </ul>
                    </td>
                </tr>
                <tr>
                <td rowspan="2" class="garisKanan align-top p-1">
                        Pelaksanaan Layanan (E)
                        <br> {{ $kunjungan->pelaksanaan_layanan }}
                    </td> 
                </tr>
                <tr>
                    <td class="garisKanan align-top p-1">Paraf Dokter
                        <br>{{ $kunjungan->dokter->nik }}    
                    </td> 
                </tr>
            </table>
        @endif        
        <div class="page-break"></div>
    @endforeach
</body>
</html>