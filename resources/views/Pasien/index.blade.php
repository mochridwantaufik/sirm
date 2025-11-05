@extends('layout.index')
@section('content')
    <!--begin::Content-->
    <div class="content d-flex flex-column flex-column-fluid" id="kt_content">
        <!--begin::Post-->
        <div class="post d-flex flex-column-fluid" id="kt_post">
            <!--begin::Container-->
            <div id="kt_content_container" class="container-xxl">
                <!--begin::Card-->
                <div class="card card-flush">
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
                        @can('Pasien_create')
                        <!--begin::Card toolbar-->
                        <div class="card-toolbar">
                            <!--begin::Button-->
                            <button type="button" class="btn btn-light-primary" data-bs-toggle="modal" data-bs-target="#addModal">
                            <!--begin::Svg Icon | path: icons/duotune/general/gen035.svg-->
                            <span class="svg-icon svg-icon-3">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                    <rect opacity="0.3" x="2" y="2" width="20" height="20" rx="5" fill="currentColor" />
                                    <rect x="10.8891" y="17.8033" width="12" height="2" rx="1" transform="rotate(-90 10.8891 17.8033)" fill="currentColor" />
                                    <rect x="6.01041" y="10.9247" width="12" height="2" rx="1" fill="currentColor" />
                                </svg>
                            </span>
                            <!--end::Svg Icon-->Tambah {{ $title }}</button>
                            <!--end::Button-->
                        </div>
                        <!--end::Card toolbar-->
                        @endcan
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
                                    <th class="min-w-125px">Norm</th>
                                    <th class="min-w-125px">Nama Pasien</th>
                                    <th class="min-w-250px">Tanggal lahir</th>
                                    <th class="min-w-125px">L/P</th>
                                    <th class="min-w-125px">Tanggal Daftar</th>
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
                <!--end::Card-->
                <!--begin::Modals-->
                @include($title.'.create')                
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
            ajax        : { url : '/pasiens' },
            columns     : [
                {   data    :'no_rm', name : 'no_rm', sortable : true },
                {
                    data    :null,sortable : false,
                    render  : function(data){
                        return `<a href="pasiens/${data.encrypt_id}">${data.nama_pasien}</a>`;
                    }
                },
                {   data    :'tanggal_lahir', name : 'tanggal_lahir', sortable : true },
                {   data    :'jenis_kelamin', name : 'jenis_kelamin', sortable : true },
                {   data    :`created_at`,sortable : true },
                {
                    data    :null,sortable : false, class : 'text-end',
                    render  : function(data){
                        return `
                            @can('Pasien_edit')
                            <!--begin::Update-->
                            <button class="btn btn-icon btn-active-light-primary w-30px h-30px me-3" data-bs-toggle="modal" data-bs-target="#editModal" onclick="edit(${data.id})">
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
                            @can('Pasien_delete')
                            <!--begin::Delete-->
                            <button class="btn btn-icon btn-active-light-primary w-30px h-30px" onclick="destroy(${data.id}, '${data.nama_pasien}', 'pasien', dataTabel)">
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

        var idPasien = 0;
        function edit(id){
            idPasien = id;
            $.ajax({
                url     : `/pasiens/${id}/edit`,
                method  : 'get',
                success : function(result){
                    $("#editForm input[name=editNoRekamMedis]").val(result.no_rm);
                    $("#editForm input[name=editNamaPasien]").val(result.nama_pasien);
                    $("#editForm input[name=editNamaPegawai]").val(result.nama_pegawai);
                    $("#editForm input[name=editNoIdentitas]").val(result.no_identitas);
                    $("#editForm select[name=editJenisIdentitas]").val(result.jenis_identitas_id);
                    $("#editForm select[name=editHubunganKeluarga]").val(result.hubungan_keluarga_id);
                    $("#editForm input:radio[name=editJenisKelamin]").filter(`[value=${result.jenis_kelamin}]`).attr('checked', true);
                    let tanggalLahir = new Date(result.tanggal_lahir);
                    datePicker2.setDate(tanggalLahir);
                }
            })
        }

        $("#addForm").on('submit', function(e){
            e.preventDefault();
            e.preventDefault();
            const buttonSubmit = $(".buttonSubmit");
            buttonSubmit.attr("data-kt-indicator", "on"); 
            buttonSubmit.attr('disabled', true);
            $.ajax({
                    type        : 'POST',
                    url         : '/pasiens',
                    processData : false,
                    contentType : false,
                    data        : new FormData($("#addForm")[0]),
                    success     : function(result){
                        if(result.success){
                            var parameter = {message:result.message, icon:'success'};
                            $("#addModal").modal('hide');
                            $("#addForm")[0].reset();
                            dataTabel.ajax.reload();
                        }else{
                            var parameter = {message:result.message, icon:'error'};
                            $.each(result.error, function(key, value){
                                $(`#error_${key}`).text(value);
                                $(`#error_${key}`).removeClass("d-none");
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
            buttonSubmit.attr("data-kt-indicator", "on");
            buttonSubmit.attr('disabled', true);
            $.ajax({
                url         : '/pasiens/'+idPasien,
                type        : 'put',
                data        : $("#editForm").serialize(),
                success     : function(result){
                    if(result.success){
                        var parameter = {message:result.message, icon:'success'};
                        $("#editModal").modal('hide');
                        $("#editForm")[0].reset();
                        dataTabel.ajax.reload();
                    }else{
                        var parameter = {message:result.message, icon:'error'};
                        $.each(result.error, function(key, value){
                            $(`#error_edit${key}`).text(value);
                            $(`#error_edit${key}`).removeClass("d-none");
                            $(`#error_edit${key}`).addClass("text-danger");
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