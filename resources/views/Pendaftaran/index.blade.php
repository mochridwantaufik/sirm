@extends('layout.index')
@section('content')
    <!--begin::Content-->
    <div class="content d-flex flex-column flex-column-fluid" id="kt_content">
        <!--begin::Post-->
        <div class="post d-flex flex-column-fluid" id="kt_post">
            <!--begin::Container-->
            <div id="kt_content_container" class="container-xxl">
                <!--begin::Card-->
                <div class="row">
                    @can('Pendaftaran_create')
                    <div class="card shadow-sm">
                        <div class="card-header">
                            <h3 class="card-title">Kunjungan Pasien Baru</h3>
                        </div>
                        <form id="addForm">
                            @csrf
                            <div class="card-body">
                                <div class="row">
                                    <div class="mb-7 col-md-6">
                                        <label for="noRekamMedis" class="required form-label">No. Rekam Medis</label>
                                        <input type="text" class="form-control" name="noRekamMedis" readonly/>
                                        <label for="noRekamMedis" class="d-none labelError" id="error_noRekamMedis"></label>
                                    </div>
                                    <div class="mb-7 col-md-3">
                                        <label for="jenisIdentitas" class="form-label">Jenis Identitas</label>
                                        <select class="form-select" aria-label="Select example" name="jenisIdentitas" tabindex="9">
                                            <option selected disabled>Pilih Jenis Identitas</option>
                                            @foreach ($jenisIdentitas as $item)
                                                <option value="{{ $item->id }}">{{ $item->jenis_identitas }}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                    <div class="mb-7 col-md-3">
                                        <label for="noIdentitas" class="form-label">No. Identitas</label>
                                        <input type="text" class="form-control" name="noIdentitas" tabindex="10"/>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="mb-7 col-md-6">
                                        <label for="namaPasien" class="required form-label">Nama Pasien</label>
                                        <input type="text" class="form-control" name="namaPasien" tabindex="1" autofocus/>
                                        <label for="namaPasien" class="d-none labelError" id="error_namaPasien"></label>
                                    </div>
                                    <div class="mb-7 col-md-6">
                                        <label for="namaPegawai" class="form-label">Nama Pegawai</label>
                                        <input type="text" class="form-control" name="namaPegawai" tabindex="11"/>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="mb-7 col-md-6">
                                        <label for="tanggalLahir" class="form-label required">Tanggal Lahir</label>
                                        <input class="form-control" id="datePicker" name="tanggalLahir" tabindex="2" placeholder="dd/mm/YYYY"/>
                                        <label for="tanggalLahir" class="d-none labelError" id="error_tanggalLahir"></label>
                                    </div>
                                    <div class="mb-7 col-md-6">
                                        <label for="hubunganKeluarga" class="form-label">Hubungan Keluarga</label>
                                        <select class="form-select" aria-label="Pilih Hubungan Keluarga" name="hubunganKeluarga" tabindex="12">
                                            <option selected disabled>Pilih Hubungan Keluarga</option>
                                            @foreach ($hubunganKeluargas as $item)
                                                <option value="{{ $item->id }}">{{ $item->hubungan_keluarga }}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="mb-7 col-md-6">
                                        <label for="jenisKelamin" class="required form-label">Jenis Kelamin</label>
                                        <div class="form-check form-check-custom form-check-solid form-check-sm">
                                            <input class="form-check-input" type="radio" value="L" name="jenisKelamin"  tabindex="3" />
                                            <label class="form-check-label me-2" for="jenisKelamin">
                                                Laki-Laki
                                            </label>
                                            <input class="form-check-input" type="radio" value="P" name="jenisKelamin"  />
                                            <label class="form-check-label" for="jenisKelamin">
                                                Perempuan
                                            </label>
                                        </div>
                                        <label for="jenisKelamin" class="d-none labelError" id="error_jenisKelamin"></label>
                                    </div>
                                    <div class="mb-7 col-md-3">
                                        <label for="pekerjaan" class="form-label">Pekerjaan</label>
                                        <select class="form-select" aria-label="Pilih Pekerjaan" name="pekerjaan" tabindex="13">
                                            <option selected disabled>Pilih Pekerjaan</option>
                                            @foreach ($pekerjaans as $item)
                                                <option value="{{ $item->id }}">{{ $item->pekerjaan }}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                    <div class="mb-7 col-md-3">
                                        <label for="fakultasUnit" class="form-label">Fakultas/Unit</label>
                                        <select class="form-select" aria-label="Pilih Fakultas/Unit" name="fakultasUnit" tabindex="14">
                                            <option selected disabled>Pilih Fakultas/Unit</option>
                                            @foreach ($fakultasUnits as $item)
                                                <option value="{{ $item->id }}">{{ $item->fakultas_unit }}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                </div>                                
                                <div class="row">
                                    <div class="mb-7 col-md-3">
                                        <label for="poli" class="form-label required">Poli</label>
                                        <select class="form-select" aria-label="Pilih Poli" name="poli" tabindex="4">
                                            <option selected disabled>Pilih Poli</option>
                                            @foreach ($polis as $item)
                                                <option value="{{ $item->id }}">{{ $item->poli }}</option>
                                            @endforeach
                                        </select>
                                        <label for="poli" class="d-none labelError" id="error_poli"></label>
                                    </div>
                                    <div class="mb-7 col-md-3">
                                        <label for="dokter" class="form-label required">Dokter</label>
                                        <select class="form-select" aria-label="Pilih Dokter" name="dokter" tabindex="5">
                                            <option selected disabled>Pilih Dokter</option>
                                            @foreach ($operators as $item)
                                                <option value="{{ $item->id }}">{{ $item->nama }}</option>
                                            @endforeach
                                        </select>
                                        <label for="dokter" class="d-none labelError" id="error_dokter"></label>
                                    </div>
                                    <div class="mb-7 col-md-6">
                                        <label for="kontak" class="form-label required">No. Kontak</label>
                                        <input type="text" class="form-control" name="kontak">
                                        <label for="kontak" class="d-none labelError" id="error_kontak"></label>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="mb-7 col-md-3">
                                        <label for="layanan" class="form-label required">Layanan</label>
                                        <div class="form-check form-check-custom form-check-solid form-check-sm">
                                            @foreach ($layanans as $item)
                                                <input class="form-check-input" type="radio" value="{{ $item->id }}" name="layanan"  tabindex="6" />
                                                <label class="form-check-label me-2" for="layanan">
                                                    {{ $item->layanan }}
                                                </label>
                                            @endforeach
                                        </div>
                                        <label for="layanan" class="d-none labelError" id="error_layanan"></label>
                                    </div>
                                    <div class="mb-7 col-md-3">
                                        <label for="noBpjs" class="form-label">No. BPJS</label>
                                        <input type="text" class="form-control" name="noBpjs" disabled tabindex="7"/>
                                    </div>
                                    <div class="mb-7 col-md-6">
                                        <label for="alamat" class="form-label required">Alamat</label>
                                        <textarea class="form-control" name="alamat"/></textarea>
                                        <label for="alamat" class="d-none labelError" id="error_alamat"></label>
                                    </div>
                                </div>                               
                                <div class="row">
                                    <div class="mb-7 col-md-6">
                                        <label for="paramedis" class="form-label required">Paramedis</label>
                                        <select class="form-select" aria-label="Pilih Dokter" name="paramedis" tabindex="8">
                                            <option selected disabled>Pilih paramedis</option>
                                            @foreach ($paramedis as $item)
                                                <option value="{{ $item->id }}">{{ $item->nama }}</option>
                                            @endforeach
                                        </select>
                                        <label for="paramedis" class="d-none labelError" id="error_paramedis"></label>
                                    </div>
                                </div>                               
                            </div>
                            <div class="card-footer">
                                <button type="submit" class="btn btn-sm btn-primary buttonSubmit">
                                    <span class="indicator-label">Simpan</span>
                                    <span class="indicator-progress">Mohon tunggu...
                                    <span class="spinner-border spinner-border-sm align-middle ms-2"></span></span>
                                </button>
                            </div>
                        </form>
                    </div>
                    @endcan
                    <div class="card card-flush mt-10">
                        <!--begin::Card header-->
                        <div class="card-header mt-6">
                            <!--begin::Card title-->
                            <div class="card-title">
                                <!--begin::Search-->
                                <div class="d-flex align-items-center position-relative my-1 me-5">
                                    <!--begin::Svg Icon | path: icons/duotune/general/gen021.svg-->
                                    <span class="svg-icon svg-icon-1 position-absolute ms-6">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                            <rect opacity="0.5" x="17.0365" y="15.1223" width="8.15546" height="2" rx="1" transform="rotate(45 17.0365 15.1223)" fill="currentColor" />
                                            <path d="M11 19C6.55556 19 3 15.4444 3 11C3 6.55556 6.55556 3 11 3C15.4444 3 19 6.55556 19 11C19 15.4444 15.4444 19 11 19ZM11 5C7.53333 5 5 7.53333 5 11C5 14.4667 7.53333 17 11 17C14.4667 17 17 14.4667 17 11C17 7.53333 14.4667 5 11 5Z" fill="currentColor" />
                                        </svg>
                                    </span>
                                    <!--end::Svg Icon-->
                                    <input type="text" id="tableCari" class="form-control form-control-solid w-250px ps-15" placeholder="Cari Data" />
                                </div>
                                <!--end::Search-->
                            </div>
                            <!--end::Card title-->
                        </div>
                        <!--end::Card header-->
                        <!--begin::Card body-->
                        <div class="card-body pt-0">
                            <!--begin::Table-->
                            <table class="table align-middle table-row-dashed fs-6 gy-5 mb-0" id="dataTabel">
                                <!--begin::Table head-->
                                <thead>
                                    <!--begin::Table row-->
                                    <tr class="text-start text-gray-400 fw-bolder fs-7 text-uppercase gs-0">
                                        <th class="min-w-125px">No. Rekam Medis</th>
                                        <th class="min-w-250px">Nama Pasien</th>
                                        <th class="min-w-125px">Layanan</th>
                                        <th class="min-w-125px">Poli</th>
                                        <th class="min-w-125px">Dokter</th>
                                        <th class="text-end min-w-100px">Aksi</th>
                                    </tr>
                                    <!--end::Table row-->
                                </thead>
                                <!--end::Table head-->
                                <!--begin::Table body-->
                                <tbody class="fw-bold text-gray-600">
                                    
                                </tbody>
                                <!--end::Table body-->
                            </table>
                            <!--end::Table-->
                        </div>
                        <!--end::Card body-->
                    </div>
                </div>
                <!--end::Card-->
                <!--begin::Modals-->
                @include($title.'.edit')
                <!--end::Modals-->
            </div>
            <!--end::Container-->
        </div>
        <!--end::Post-->
    </div>
    <!--end::Content-->
@endsection
@section('pageScript')
    <script>
        var dataTabel = $('#dataTabel').DataTable({
            serverSide  : true,
            processing  : false,
            lengthChange: false,
            info        : false,
            sorting     : false,
            ajax        : { url : '/pendaftarans' },
            columns     : [
                { data    :'no_rm', name : 'pasiens.no_rm', searchable  : true },
                { data    :'nama_pasien', name : 'pasiens.nama_pasien', searchable  : true },
                { data    :'layanan', name : 'layanans.layanan', searchable  : true },
                { data    :'poli', name : 'polis.poli', searchable  : true },
                { data    :'nama', name : 'operators.nama', searchable  : true },
                {
                    data    :null,sortable : false, searchable  : true, class : 'text-end',
                    render  : function(data){
                        if(data.anamnesa_at == null || data.pemeriksaan_at == null){
                            return `
                                @can('Pendaftaran_edit')
                                <!--begin::Update-->
                                <button class="btn btn-icon btn-active-light-primary w-30px h-30px me-3" data-bs-toggle="modal" data-bs-target="#kt_modal_update_permission" onclick="edit('${data.crypted_id}')">
                                    <!--begin::Svg Icon | path: icons/duotune/general/gen019.svg-->
                                    <span class="svg-icon svg-icon-3">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                            <path d="M17.5 11H6.5C4 11 2 9 2 6.5C2 4 4 2 6.5 2H17.5C20 2 22 4 22 6.5C22 9 20 11 17.5 11ZM15 6.5C15 7.9 16.1 9 17.5 9C18.9 9 20 7.9 20 6.5C20 5.1 18.9 4 17.5 4C16.1 4 15 5.1 15 6.5Z" fill="currentColor" />
                                            <path opacity="0.3" d="M17.5 22H6.5C4 22 2 20 2 17.5C2 15 4 13 6.5 13H17.5C20 13 22 15 22 17.5C22 20 20 22 17.5 22ZM4 17.5C4 18.9 5.1 20 6.5 20C7.9 20 9 18.9 9 17.5C9 16.1 7.9 15 6.5 15C5.1 15 4 16.1 4 17.5Z" fill="currentColor" />
                                        </svg>
                                    </span>
                                    <!--end::Svg Icon-->
                                </button>
                                <!--end::Update-->
                                @endcan
                                @can('Pendaftaran_delete')
                                <!--begin::Delete-->
                                <button class="btn btn-icon btn-active-light-primary w-30px h-30px" onclick="destroy(${data.id}, '${data.nama_pasien +' '+ data.tanggal_kunjungan}', 'kunjungan', dataTabel)">
                                    <!--begin::Svg Icon | path: icons/duotune/general/gen027.svg-->
                                    <span class="svg-icon svg-icon-3">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                            <path d="M5 9C5 8.44772 5.44772 8 6 8H18C18.5523 8 19 8.44772 19 9V18C19 19.6569 17.6569 21 16 21H8C6.34315 21 5 19.6569 5 18V9Z" fill="currentColor" />
                                            <path opacity="0.5" d="M5 5C5 4.44772 5.44772 4 6 4H18C18.5523 4 19 4.44772 19 5V5C19 5.55228 18.5523 6 18 6H6C5.44772 6 5 5.55228 5 5V5Z" fill="currentColor" />
                                            <path opacity="0.5" d="M9 4C9 3.44772 9.44772 3 10 3H14C14.5523 3 15 3.44772 15 4V4H9V4Z" fill="currentColor" />
                                        </svg>
                                    </span>
                                    <!--end::Svg Icon-->
                                </button>
                                <!--end::Delete-->
                                @endcan
                                `;
                        }
                    }
                }
            ],
            language    : {
                processing  : 'Sedang proses...',
                lengthMenu  : 'Tampilan _MENU_ entri',
                zeroRecords : 'Data tidak ditemukan',
                info        : 'Tampilan _START_ sampai _END_ dari _TOTAL_ entri',
                infoEmpty   : 'Tampilan 0 sampai 0 dari 0 entri',
                infoFiltered: '(tersaring dari _MAX_ entri keseluruhan)',
                search      : 'Cari:',
                paginate    : {
                    previous: '&nbsp;',
                    next    : '&nbsp;'
                }
            },
        });

        var idKunjungan;
        function edit(id){
            idKunjungan = id;
            $.ajax({
                method  : 'GET',
                url     : `/kunjungans/${id}/edit`,
                success : function(result){
                    $("#editForm input[name=editNoRekamMedis]").val(result.pasien.no_rm);
                    $("#editForm input[name=editNamaPasien]").val(result.pasien.nama_pasien);
                    $("#editForm input[name=editNamaPegawai]").val(result.pasien.nama_pegawai);
                    $("#editForm input[name=editNoIdentitas]").val(result.pasien.no_identitas);
                    $("#editForm input[name=editNoBpjs]").val(result.pasien.no_bpjs);
                    $("#editForm input[name=editKontak]").val(result.pasien.kontak);
                    $("#editForm textarea[name=editAlamat]").val(result.pasien.alamat);
                    $("#editForm select[name=editJenisIdentitas]").val(result.pasien.jenis_identitas_id);
                    $("#editForm select[name=editHubunganKeluarga]").val(result.pasien.hubungan_keluarga_id);
                    $("#editForm select[name=editPoli]").val(result.poli_id);
                    $("#editForm select[name=editDokter]").val(result.dokter_id);
                    $("#editForm select[name=editPekerjaan]").val(result.pasien.pekerjaan_id);
                    $("#editForm select[name=editFakultasUnit]").val(result.pasien.fakultas_unit_id);
                    $("#editForm select[name=editParamedis]").val(result.paramedis_id);
                    $("#editForm input:radio[name=editLayanan]").attr('checked', false);
                    $("#editForm input:radio[name=editJenisKelamin]").attr('checked', false);
                    $("#editForm input:radio[name=editLayanan]").filter(`[value=${result.layanan_id}]`).attr('checked', true);
                    $("#editForm input:radio[name=editJenisKelamin]").filter(`[value=${result.pasien.jenis_kelamin}]`).attr('checked', true);
                    let tanggalLahir = new Date(result.pasien.tanggal_lahir);
                    datePicker2.setDate(tanggalLahir);

                    if(result.layanan_id == 2){
                        $("#editForm input[name=editNoBpjs]").attr('disabled', false);
                    }
                }
            })
        }

        function setValuePasien(result){
            $("#addForm input[name=noRekamMedis]").val(result.data.no_rm);
            $("#addForm input[name=namaPasien]").val(result.data.nama_pasien);
            $("#addForm input[name=namaPegawai]").val(result.data.nama_pegawai);
            $("#addForm input[name=noIdentitas]").val(result.data.no_identitas);
            $("#addForm input[name=noBpjs]").val(result.data.no_bpjs);
            $("#addForm input[name=kontak]").val(result.data.kontak);
            $("#addForm textarea[name=alamat]").val(result.data.alamat);
            $("#addForm select[name=jenisIdentitas]").val(result.data.jenis_identitas_id);
            $("#addForm select[name=pekerjaan]").val(result.data.pekerjaan_id);
            $("#addForm select[name=fakultasUnit]").val(result.data.fakultas_unit_id);
            $("#addForm select[name=hubunganKeluarga]").val(result.data.hubungan_keluarga_id);
            $("#addForm input:radio[name=jenisKelamin]").filter(`[value=${result.data.jenis_kelamin}]`).prop('checked', true);
            let tanggal = new Date(result.data.tanggal_lahir);
            datePicker.setDate(tanggal);
        }

        function cariNamaTanggalLahir(nama, tanggalLahir){
            var data = {nama:nama, tanggalLahir:tanggalLahir};
            var value = JSON.stringify(data);
            $.ajax({
                    url     : '/pasiens/cari-nama-tanggal-lahir/'+value,
                    type    : 'GET',
                    success : function(result){
                        if(result.success){
                            setValuePasien(result);
                        }else{
                            $("#addForm")[0].reset();
                            $("#addForm input[name=namaPasien]").val(nama);
                            let tanggal = new Date(tanggalLahir);
                            datePicker.setDate(tanggal);
                            // $("#addForm input[name=tanggalLahir]").setDate(tanggal);
                        }
                    }
                })
        }

        $("#addForm").on('submit', function(e){
            e.preventDefault();
            const buttonSubmit = $(".buttonSubmit");
            buttonSubmit.attr("data-kt-indicator", "on"); 
            buttonSubmit.attr('disabled', true);
            $.ajax({
                    type        : 'POST',
                    url         : '/kunjungans',
                    processData : false,
                    contentType : false,
                    data        : new FormData($("#addForm")[0]),
                    success     : function(result){
                        if(result.success){
                            var parameter = {message:result.message, icon:'success'};
                            dataTabel.ajax.reload();
                            $("#addForm")[0].reset();
                        }else{
                            var parameter = {message:result.message, icon:'error'};
                            $.each(result.error, function(key, value){
                                $('.labelError').removeClass("d-none");
                                $(`#error_${key}`).text(value);
                                $(`#error_${key}`).addClass("text-danger");
                            })
                        }
                        
                        sweetAlert(parameter);
                    },
                    complete    : function(){
                        buttonSubmit.removeAttr("data-kt-indicator");
                        buttonSubmit.attr('disabled', false);
                    }
                }) 
        });

        $("#editForm").on('submit', function(e){
            e.preventDefault();
            const buttonSubmit    = $(".buttonSubmit");
            const id    = $("#editForm input[name=id]").val();
            buttonSubmit.attr("data-kt-indicator", "on");
            buttonSubmit.attr('disabled', true);
            $.ajax({
                url         : '/kunjungans/'+idKunjungan,
                type        : 'PUT',
                data        : $("#editForm").serialize(),
                success     : function(result){
                    if(result.success){
                        var parameter = {message:result.message, icon:'success'};
                        $("#kt_modal_update_permission").modal('hide');
                        dataTabel.ajax.reload();
                    }else{
                        var parameter = {message:result.message, icon:'error'};
                        $.each(result.error, function(key, value){
                            $(`#error_${key}`).removeClass("d-none");
                            $(`#error_${key}`).text(value);
                            $(`#error_${key}`).addClass("text-danger");
                        })
                    }
                    sweetAlert(parameter);
                },
                complete    : function(){
                    buttonSubmit.removeAttr("data-kt-indicator"); 
                    buttonSubmit.attr('disabled', false);
                }
            });  
        });

        $("#pemeriksaanForm").on('submit', function(e){
            e.preventDefault();
            const buttonSubmit    = $(".buttonSubmit");
            buttonSubmit.attr("data-kt-indicator", "on");
            buttonSubmit.attr('disabled', true);
            $.ajax({
                url         : '/pemeriksaans/'+idKunjungan,
                type        : 'PUT',
                data        : $("#pemeriksaanForm").serialize(),
                success     : function(result){
                    if(result.success){
                        var parameter = {message:result.message, icon:'success'};
                        $("#pemeriksaanModal").modal('hide');
                        dataTabel.ajax.reload();
                    }else{
                        var parameter = {message:result.message, icon:'error'};
                        $.each(result.error, function(key, value){
                            $(`#error_${key}`).removeClass("d-none");
                            $(`#error_${key}`).text(value);
                            $(`#error_${key}`).addClass("text-danger");
                        })
                    }
                    sweetAlert(parameter);
                },
                complete    : function(){
                    buttonSubmit.removeAttr("data-kt-indicator"); 
                    buttonSubmit.attr('disabled', false);
                }
            });  
        });
        
        $('#tableCari').on('keyup', function () {
            dataTabel.search( this.value ).draw();
        } );

        $("#addForm input[name=namaPasien]").on('change', function(){
            var tanggalLahir = $("#addForm input[name=tanggalLahir]").val();
            var nama = $(this).val();
            if(tanggalLahir.length > 0){
                cariNamaTanggalLahir(nama, tanggalLahir);
            }
        });

        $("#addForm input[name=tanggalLahir]").on('change', function(){
            var nama = $("#addForm input[name=namaPasien]").val();
            var tanggalLahir = $(this).val();
            if(nama.length > 0){
                cariNamaTanggalLahir(nama, tanggalLahir);
            }
        });

        $("#addForm input[name=layanan]").on('change', function(){
            if($(this).val() == 2){
                $("#addForm input[name=noBpjs]").attr('disabled', false);
                $("#addForm input[name=noBpjs]").attr('required', true);
            }else{
                $("#addForm input[name=noBpjs]").attr('disabled', true);
                $("#addForm input[name=noBpjs]").attr('required', false);
            }
        });

        $("#addForm input[name=noIdentitas]").on('change', function(){
            var parameter = JSON.stringify({key:"no_identitas",value:$(this).val()});
            $.ajax({
                url     : "/pasien/cari-by/"+parameter,
                type    : "get",
                success : function(results){
                    if(results.success){
                        Swal.fire({
                            html: `Apa anda akan melakukan pencarian data pasien berdasarkan no. identitas?`,
                            icon: "question",
                            buttonsStyling: false,
                            showCancelButton: true,
                            confirmButtonText: "Iya, betul",
                            cancelButtonText: 'Tidak, hanya input saja',
                            customClass: {
                                confirmButton: "btn btn-primary",
                                cancelButton: 'btn btn-danger'
                            }
                        }).then((result) => {
                            if (result.isConfirmed) {
                                setValuePasien(results);
                            }
                        })
                    }else{
                        var parameter = {message:'Pasien tidak ditemukan', icon:'error'};
                        sweetAlert(parameter);
                    }
                }
            });
        });

        $("#addForm input[name=noBpjs]").on('change', function(){
            Swal.fire({
                html: `Apa anda akan melakukan pencarian data pasien berdasarkan no. bpjs?`,
                icon: "question",
                buttonsStyling: false,
                showCancelButton: true,
                confirmButtonText: "Iya, betul",
                cancelButtonText: 'Tidak, hanya input saja',
                customClass: {
                    confirmButton: "btn btn-primary",
                    cancelButton: 'btn btn-danger'
                }
            }).then((result) => {
                if (result.isConfirmed) {
                    var parameter = JSON.stringify({key:"no_bpjs",value:$(this).val()});
                    $.ajax({
                        url     : "/pasien/cari-by/"+parameter,
                        type    : "get",
                        success : function(result){
                            if(result.success){
                                setValuePasien(result);
                            }else{
                                var parameter = {message:'Pasien tidak ditemukan', icon:'error'};
                                sweetAlert(parameter);
                            }
                        }
                    });
                }
            });


        });

        $("#editForm input:radio[name=editLayanan]").on("change", function(){
            if(this.value == 2){
                $("#editForm input[name=editNoBpjs]").attr('disabled', false);
            }else{
                $("#editForm input[name=editNoBpjs]").attr('disabled', true);
            }
        })
    </script>
@endsection