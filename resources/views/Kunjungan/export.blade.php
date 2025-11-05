<table>
    <thead>
    <tr>
        <th>No</th>
        <th>Tanggal</th>
        <th>No. Rekam Medis</th>
        <th>Nama Lengkap</th>
        <th>Status</th>
        <th>Poli</th>
        <th>Pekerjaan</th>
        <th>Fakultas/Unit</th>
        <th>Dokter/Bidan/Paramedis</th>
        <th>Paramedis</th>
        <th>Diagnosis</th>
        <th>Terapi</th>
        <th>Jumlah</th>
        <th>Satuan</th>
        <th>Tindakan</th>
        <th>Tarif Tindakan</th>
        <th>RS Rujukan</th>
        <th>Lab Pengantar</th>
        <th>Jenis Pemeriksaan Lab</th>
        <th>tarif Lab</th>
    </tr>
    </thead>
    <tbody>
    @foreach($kunjungans as $item)
        <tr>
            <td>{{ $loop->iteration }}</td>
            <td>{{ \Carbon\Carbon::parse($item->tanggal_kunjungan)->translatedFormat('d/m/Y') }}</td>
            <td>{{ $item->no_rm }}</td>
            <td>{{ $item->nama_pasien }}</td>
            <td>{{ $item->layanan }}</td>
            <td>{{ $item->poli }}</td>
            <td>{{ $item->pekerjaan }}</td>
            <td>{{ $item->fakultas_unit }}</td>
            <td>{{ $item->nama_dokter }}</td>
            <td>{{ $item->nama_paramedis ?? null }}</td>
            <td>{{ $item->nama_diagnosa }}</td>
            <td>{{ $item->nama_obat }}</td>
            <td>{{ $item->nama_satuan }}</td>
            <td>{{ $item->jumlah }}</td>
            <td>{{ $item->nama_tindakan }}</td>
            <td>{{ $item->tarif }}</td>
            <td>{{ $item->tindakan_id }}</td>
        </tr> 
    @endforeach
    </tbody>
</table>