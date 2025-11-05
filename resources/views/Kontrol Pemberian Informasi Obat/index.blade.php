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
                        <!--begin::Card toolbar-->
                        <div class="card-toolbar">
                            <!--begin::Radio group-->
                            <div class="btn-group w-100" data-kt-buttons="true" data-kt-buttons-target="[data-kt-button]">
                                <label class="btn btn-outline-secondary text-muted text-hover-white text-active-white btn-outline btn-active-success active" data-kt-button="true">
                                    <input class="btn-check" type="radio" name="method" checked="checked" value="1" onchange="changeFilter(this.value)"/>
                                    Live
                                </label>

                                <label class="btn btn-outline-secondary text-muted text-hover-white text-active-white btn-outline btn-active-success" data-kt-button="true">
                                    <input class="btn-check" type="radio" name="method" value="2" onchange="changeFilter(this.value)"/>
                                    Riwayat
                                </label>
                            </div>
                            <!--end::Radio group-->
                        </div>
                        <!--end::Card toolbar-->
                    </div>
                    <!--end::Card header-->
                    <!--begin::Card body-->
                    <div class="card-body pt-0">
                        <div class="table-responsive">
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
                                        <th class="min-w-125px">Verifikasi</th>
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
                    </div>
                    <!--end::Card body-->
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
            ajax        : { url : '/kontrol-informasi-obats/1' },
            columns     : [
                { data    :'no_rm', name : 'pasiens.no_rm', searchable  : true },
                { data    :'nama_pasien', name : 'pasiens.nama_pasien', searchable  : true },
                { data    :'layanan', name : 'layanans.layanan', searchable  : true },
                { data    :'poli', name : 'polis.poli', searchable  : true },
                { data    :'verified_at', name : 'verified_at', searchable  : true },
                {
                    data    :null,sortable : false, searchable  : true, class : 'text-end',
                    render  : function(data){
                        return `
                            @can('Kontrol-Informasi-Obat_edit')
                            <!--begin::Pemeriksaan-->
                            <button class="btn btn-icon btn-active-light-primary w-30px h-30px me-3" data-bs-toggle="modal" data-bs-target="#kontrolInformasiObatModal" onclick="pemeriksaan('${data.crypted_id}')" title="pemeriksaan">
                                <!--begin::Svg Icon | path: icons/duotune/technology/teh004.svg-->
                                <span class="svg-icon svg-icon-2">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                        <path opacity="0.3" d="M21 10.7192H3C2.4 10.7192 2 11.1192 2 11.7192C2 12.3192 2.4 12.7192 3 12.7192H6V14.7192C6 18.0192 8.7 20.7192 12 20.7192C15.3 20.7192 18 18.0192 18 14.7192V12.7192H21C21.6 12.7192 22 12.3192 22 11.7192C22 11.1192 21.6 10.7192 21 10.7192Z" fill="currentColor" />
                                        <path d="M11.6 21.9192C11.4 21.9192 11.2 21.8192 11 21.7192C10.6 21.4192 10.5 20.7191 10.8 20.3191C11.7 19.1191 12.3 17.8191 12.7 16.3191C12.8 15.8191 13.4 15.4192 13.9 15.6192C14.4 15.7192 14.8 16.3191 14.6 16.8191C14.2 18.5191 13.4 20.1192 12.4 21.5192C12.2 21.7192 11.9 21.9192 11.6 21.9192ZM8.7 19.7192C10.2 18.1192 11 15.9192 11 13.7192V8.71917C11 8.11917 11.4 7.71917 12 7.71917C12.6 7.71917 13 8.11917 13 8.71917V13.0192C13 13.6192 13.4 14.0192 14 14.0192C14.6 14.0192 15 13.6192 15 13.0192V8.71917C15 7.01917 13.7 5.71917 12 5.71917C10.3 5.71917 9 7.01917 9 8.71917V13.7192C9 15.4192 8.4 17.1191 7.2 18.3191C6.8 18.7191 6.9 19.3192 7.3 19.7192C7.5 19.9192 7.7 20.0192 8 20.0192C8.3 20.0192 8.5 19.9192 8.7 19.7192ZM6 16.7192C6.5 16.7192 7 16.2192 7 15.7192V8.71917C7 8.11917 7.1 7.51918 7.3 6.91918C7.5 6.41918 7.2 5.8192 6.7 5.6192C6.2 5.4192 5.59999 5.71917 5.39999 6.21917C5.09999 7.01917 5 7.81917 5 8.71917V15.7192V15.8191C5 16.3191 5.5 16.7192 6 16.7192ZM9 4.71917C9.5 4.31917 10.1 4.11918 10.7 3.91918C11.2 3.81918 11.5 3.21917 11.4 2.71917C11.3 2.21917 10.7 1.91916 10.2 2.01916C9.4 2.21916 8.59999 2.6192 7.89999 3.1192C7.49999 3.4192 7.4 4.11916 7.7 4.51916C7.9 4.81916 8.2 4.91918 8.5 4.91918C8.6 4.91918 8.8 4.81917 9 4.71917ZM18.2 18.9192C18.7 17.2192 19 15.5192 19 13.7192V8.71917C19 5.71917 17.1 3.1192 14.3 2.1192C13.8 1.9192 13.2 2.21917 13 2.71917C12.8 3.21917 13.1 3.81916 13.6 4.01916C15.6 4.71916 17 6.61917 17 8.71917V13.7192C17 15.3192 16.8 16.8191 16.3 18.3191C16.1 18.8191 16.4 19.4192 16.9 19.6192C17 19.6192 17.1 19.6192 17.2 19.6192C17.7 19.6192 18 19.3192 18.2 18.9192Z" fill="currentColor" />
                                    </svg>
                                </span>
                                <!--end::Svg Icon-->
                            </button>
                            <!--end::Pemeriksaan-->
                            @endcan
                            `;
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
        function pemeriksaan(id){
            $("#kontrolInformasiObatForm")[0].reset();
            $(".labelError").addClass("d-none");
            idKunjungan = id;
            $.ajax({
                method  : 'GET',
                url     : `/kunjungans/${id}/edit`,
                success : function(result){
                    if(result.medikamentosa_pasiens.length > 0){
                        var tableObat = $('#tableObat').DataTable();

                        tableObat.clear().draw();
                        setTimeout(() => {
                            var iterasi = 1;
                            $.each(result.medikamentosa_pasiens, function(i, value){
                                console.log(i);
                                var rowNode = tableObat
                                .row.add( [
                                    iterasi, 
                                    value.medikamentosa.nama, 
                                    value.medikamentosa.satuan.nama, 
                                    value.jumlah,
                                    value.dosis,
                                    value.penggunaan ] )
                                .draw().node();

                                iterasi++;
                            })
                        }, 500);
                    }
                    $("#tanggal").val(moment(result.tanggal_kunjungan).locale('id').format('L'));
                    $("#unitPelayanan").val(result.poli.poli);
                    $("#kunjunganId").val(result.id);
                    $("#pro").val(result.pasien.nama_pasien);
                    $("#usia").val(moment(result.pasien.tanggal_lahir).locale('id').startOf('day').fromNow(true));
                    $("#alamat").val(result.pasien.alamat);
                    $("#status").val(result.pasien.pekerjaan.pekerjaan);
                    $("#layanan").val(result.layanan.layanan);
                    
                    $("#dokter").val(result.dokter.nama);
                    $(`#kontrolInformasiObatForm input[name=alergi][value=${result.alergi}]`).attr('checked', true);
                    $(`#kontrolInformasiObatForm input[name=hamil][value=${result.hamil}]`).attr('checked', true);
                    $(`#kontrolInformasiObatForm input[name=menyusui][value=${result.menyusui}]`).attr('checked', true);
                    $("#rencanaMedikamentosaPasienDiagnosa").val(result.diagnosaPasien).val();
                }
            })
        }

        function changeFilter(val){
            dataTabel.ajax.url('/kontrol-informasi-obats/'+val).load();
        }

        $("#kontrolInformasiObatForm").on('submit', function(e){
            e.preventDefault();
            const buttonSubmit    = $(".buttonSubmit");
            buttonSubmit.attr("data-kt-indicator", "on");
            buttonSubmit.attr('disabled', true);
            $.ajax({
                url         : '/kontrol-informasi-obats/'+idKunjungan,
                type        : 'PUT',
                data        : $("#kontrolInformasiObatForm").serialize(),
                success     : function(result){
                    if(result.success){
                        var parameter = {message:result.message, icon:'success'};
                        $("#kontrolInformasiObatModal").modal('hide');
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
    </script>
@endsection