<div class="row">
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="000001" value="{{ $pasien->no_rm }}" name="noRekamMedis" disabled/>
            <label for="floatingInput">No Rekam Medis</label>
        </div>
    </div>
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="000001" value="{{ ($pasien->jenisIdentitas) ? $pasien->jenisIdentitas->jenis_identitas : null }}" name="jenisIdentitas" disabled/>
            <label for="floatingInput">Jenis Identitas</label>
        </div>
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="Nama Pasien" value="{{ $pasien->nama_pasien }}" name="namaPasien" disabled/>
            <label for="floatingInput">Nama Pasien</label>
        </div>
    </div>
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="No. Identitas" value="{{ $pasien->no_identitas }}" name="noIdentitas" disabled/>
            <label for="floatingInput">No. Identitas</label>
        </div>
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="Tanggal Lahir" value="{{ date("d/m/Y", strtotime($pasien->tanggal_lahir)) }}" name="tanggalLahir" disabled/>
            <label for="floatingInput">Tanggal Lahir</label>
        </div>
    </div>
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="Nama Pegawai" value="{{ $pasien->nama_pegawai }}" name="namaPegawai" disabled/>
            <label for="floatingInput">Nama Pegawai</label>
        </div>
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="Jenis Kelamin" value="{{ $pasien->jenis_kelamin }}" name="jenisKelamin" disabled/>
            <label for="floatingInput">Jenis Kelamin</label>
        </div>
    </div>
    <div class="col-md-6 mb-5">
        <div class="form-floating">
            <input type="text" class="form-control" placeholder="Hubungan Keluarga" value="{{ ($pasien->hubunganKeluarga) ? $pasien->hubunganKeluarga->hubungan_keluarga : null }}" name="hubunganKeluarga" disabled/>
            <label for="floatingInput">Hubungan Keluarga</label>
        </div>
    </div>
</div>