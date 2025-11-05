<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Kunjungan {{ \Carbon\Carbon::parse($kunjungan->tanggal_kunjungan)->translatedFormat('d F Y') }}</title>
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
    </style>
</head>
<body>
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
                {{ $diagnosa }}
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
</body>
</html>