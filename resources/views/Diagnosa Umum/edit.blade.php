@extends('layout.index')
@section('content')
    <!--begin::Content-->
    <div class="content d-flex flex-column flex-column-fluid" id="kt_content">
        <!--begin::Post-->
        <div class="post d-flex flex-column-fluid" id="kt_post">
            <!--begin::Container-->
            <div id="kt_content_container" class="container-xxl">
                <!--begin::Card-->
                <div class="card card-flush mt-10">
                    <!--begin::Card header-->
                    <div class="card-header mt-6">
                        <h2 class="fw-bolder">Status Rawat Jalan Layanan Kesehatan Umum</h2>
                    </div>
                    <!--end::Card header-->
                    <form action="/diagnosa-umums/{{ Crypt::encrypt($kunjungans->id) }}" method="POST">
                        @method('PUT')
                        @csrf
                        <!--begin::Card body-->
                        <div class="card-body pt-0">
                            @include('Rekammedis.pendaftaran')

                            <div class="separator my-10"></div>

                            @include('Rekammedis.anamnesa')

                            <div class="separator my-10"></div>
                            <span>Pemeriksaan Fisik (O)</span>
                            <div class="row mt-5">
                                <div class="mb-5 col-md-3">
                                    <div class="input-group mb-5">
                                        <span class="input-group-text">TD</span>
                                        <input type="number" class="form-control" name="pemeriksaanTD" aria-label="TD" aria-describedby="basic-addon2" value="{{ $kunjungans->pemeriksaan_suhu }}" disabled/>
                                        <span class="input-group-text" id="basic-addon2">mmHg</span>
                                    </div>
                                    <label for="pemeriksaanTD" class="d-none labelError" id="error_pemeriksaanTD"></label>
                                </div>
                                <div class="mb-5 col-md-3">
                                    <div class="input-group mb-5">
                                        <span class="input-group-text">N</span>
                                        <input type="number" class="form-control" name="pemeriksaanN" aria-label="N" aria-describedby="basic-addon3" value="{{ $kunjungans->pemeriksaan_tensi }}" disabled/>
                                        <span class="input-group-text" id="basic-addon3">x/menit</span>
                                    </div>
                                    <label for="pemeriksaanN" class="d-none labelError" id="error_pemeriksaanN"></label>
                                </div>
                                <div class="mb-5 col-md-3">
                                    <div class="input-group mb-5">
                                        <span class="input-group-text">R</span>
                                        <input type="number" class="form-control" name="pemeriksaanR" aria-label="N" aria-describedby="basic-addon4" value="{{ $kunjungans->pemeriksaan_tekanan_darah }}" disabled/>
                                        <span class="input-group-text" id="basic-addon4">x/menit</span>
                                    </div>
                                    <label for="pemeriksaanR" class="d-none labelError" id="error_pemeriksaanR"></label>
                                </div>
                                <div class="mb-5 col-md-3">
                                    <div class="input-group mb-5">
                                        <span class="input-group-text">S</span>
                                        <input type="number" class="form-control" name="pemeriksaanS" aria-label="N" aria-describedby="basic-addon5" value="{{ $kunjungans->pemeriksaan_pernafasan }}" disabled/>
                                        <span class="input-group-text" id="basic-addon5">C</span>
                                    </div>
                                    <label for="pemeriksaanS" class="d-none labelError" id="error_pemeriksaanS"></label>
                                </div>
                            </div>
                            <div class="form-floating">
                                <textarea class="form-control" placeholder="Pemeriksaan Penunjang (Jika Diperlukan)" id="penunjang" style="height: 100px" disabled>{{ $kunjungans->pemeriksaan_penunjang }}</textarea>
                                <label for="floatingTextarea2">Pemeriksaan Penunjang (Jika Diperlukan)</label>
                            </div>
                            <div class="separator my-10"></div>

                            @include('Rekammedis.diagnosa')

                            <div class="separator my-10"></div>
                            
                            @include('Rekammedis.rencanaEdukasi')
                        </div>
                        <!--end::Card body-->
                        @can('Diagnosa-Umum_edit')
                        <div class="card-footer pt-6">
                            <a href="/riwayat-kunjungans/{{ Crypt::encrypt($kunjungans->pasien_id) }}" target="_blank" class="btn btn-warning me-3">Riwayat Kunjungan</a>
                            <button type="submit" class="btn btn-primary float-end mb-6">Simpan</button>
                        </div>
                        @endcan
                    </form>
                </div>
                <!--end::Card-->
            </div>
            <!--end::Container-->
        </div>
        <!--end::Post-->
    </div>
    <!--end::Content-->

    @include('Rekammedis.rencanaMedikamentosa')
@endsection
@section('pageScript')
    <script src="{{ asset('plugins/custom/formrepeater/formrepeater.bundle.js') }}"></script>
    <script>
        var baruBuka = 0;
        var kunjunganId = '{{ Crypt::encrypt($kunjungans->id) }}';
        
        @if($kunjungans->diagnosa)
            $("#diagnosa").val(JSON.parse('{!! $kunjungans->diagnosa !!}')).trigger('change');
        @elseif(old('diagnosa'))
            $("#diagnosa").val(JSON.parse('{{ "[". implode(",", old("diagnosa")) ."]" }}')).trigger('change');
        @endif

        @if($kunjungans->rencana_tindakan)
            $("#tindakan").attr("disabled", false);
            $("#tindakan").val(JSON.parse('{!! $kunjungans->rencana_tindakan !!}')).trigger('change');
        @elseif(old('tindakan'))
            $("#tindakan").attr("disabled", false);
            $("#tindakan").val(JSON.parse('{{ "[". implode(",", old("tindakan")) ."]" }}')).trigger('change');
        @endif
    </script>
    <script src="{{ asset('pemeriksaan.js') }}"></script>
@endsection