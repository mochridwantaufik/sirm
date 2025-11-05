@extends('layout.index')
@section('content')
    <!--begin::Content-->
    <div class="content d-flex flex-column flex-column-fluid" id="kt_content">
        <!--begin::Post-->
        <div class="post d-flex flex-column-fluid" id="kt_post">
            <!--begin::Container-->
            <div id="kt_content_container" class="container-xxl">
                <!--begin::Card-->
                <div class="card">
                    <!--begin::Card header-->
                    <div class="card-header border-0 pt-6">
                        <!--begin::Card title-->
                        <div class="card-title">
                            <!--begin::Search-->
                            <div class="d-flex align-items-center position-relative my-1">
                                <!--begin::Svg Icon | path: icons/duotune/general/gen021.svg-->
                                <span class="svg-icon svg-icon-1 position-absolute ms-6">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                        <rect opacity="0.5" x="17.0365" y="15.1223" width="8.15546" height="2" rx="1" transform="rotate(45 17.0365 15.1223)" fill="currentColor" />
                                        <path d="M11 19C6.55556 19 3 15.4444 3 11C3 6.55556 6.55556 3 11 3C15.4444 3 19 6.55556 19 11C19 15.4444 15.4444 19 11 19ZM11 5C7.53333 5 5 7.53333 5 11C5 14.4667 7.53333 17 11 17C14.4667 17 17 14.4667 17 11C17 7.53333 14.4667 5 11 5Z" fill="currentColor" />
                                    </svg>
                                </span>
                                <!--end::Svg Icon-->
                                <input type="text" id="tableCari" class="form-control form-control-solid w-250px ps-14" placeholder="Cari Operator" />
                            </div>
                            <!--end::Search-->
                        </div>
                        <!--begin::Card title-->
                        <!--begin::Card toolbar-->
                        <div class="card-toolbar">
                            <!--begin::Toolbar-->
                            <div class="d-flex justify-content-end" data-kt-user-table-toolbar="base">
                                <!--begin::Add user-->
                                <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalAdd">
                                <!--begin::Svg Icon | path: icons/duotune/arrows/arr075.svg-->
                                    <span class="svg-icon svg-icon-2">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                            <rect opacity="0.5" x="11.364" y="20.364" width="16" height="2" rx="1" transform="rotate(-90 11.364 20.364)" fill="currentColor" />
                                            <rect x="4.36396" y="11.364" width="16" height="2" rx="1" fill="currentColor" />
                                        </svg>
                                    </span>
                                <!--end::Svg Icon-->
                                    Add Operator
                                </button>
                                <!--end::Add user-->
                            </div>
                            <!--end::Toolbar-->
                            
                            @include('Operator.create')
                            @include('Operator.edit')
                        </div>
                        <!--end::Card toolbar-->
                    </div>
                    <!--end::Card header-->
                    <!--begin::Card body-->
                    <div class="card-body py-4">
                        <!--begin::Table-->
                        <table class="table align-middle table-row-dashed fs-6 gy-5" id="kt_table_users">
                            <!--begin::Table head-->
                            <thead>
                                <!--begin::Table row-->
                                <tr class="text-start text-muted fw-bolder fs-7 text-uppercase gs-0">
                                    <th class="w-10px pe-2"></th>
                                    <th class="min-w-125px">User</th>
                                    <th class="min-w-125px">Role</th>
                                    <th class="min-w-125px">Last login</th>
                                    <th class="text-end min-w-100px">Actions</th>
                                </tr>
                                <!--end::Table row-->
                            </thead>
                            <!--end::Table head-->
                            <!--begin::Table body-->
                            <tbody class="text-gray-600 fw-bold">
                            </tbody>
                            <!--end::Table body-->
                        </table>
                        <!--end::Table-->
                    </div>
                    <!--end::Card body-->
                </div>
                <!--end::Card-->
            </div>
            <!--end::Container-->
        </div>
        <!--end::Post-->
    </div>
    <!--end::Content-->
@endsection
@section('pageScript')
    {{-- <script src="{{ asset('js/custom/apps/user-management/users/list/add.js') }}"></script> --}}
    <script>
        var tableOperator = new Object();
        tableOperator = $('#kt_table_users').DataTable({
            serverSide  : true,
            processing  : true,
            lengthChange: false,
            info        : false,
            ajax        : { url : '/operators' },
            columns     : [
                {
                    data    : 'DT_RowIndex', searchable:false, orderable:false, class:'text-center'
                },
                {
                    data    : null,
                    render  : function(data){
                        return `
                            <div class="symbol symbol-circle symbol-50px overflow-hidden me-3">
                                <a href="/operators/${data.id}">
                                    <div class="symbol-label">
                                        <img src="${data.foto}" alt="${data.nama}" class="w-100" />
                                    </div>
                                </a>
                            </div>
                            <div class="d-flex flex-column">
                                <a href="/operators/${data.id}" class="text-gray-800 text-hover-primary mb-1">${data.nama}</a>
                                <span>${data.nik}</span>
                            </div>
                        `;
                    },searchable:false, orderable:false, class:'d-flex align-items-center'
                },
                {
                    data    : 'roles'
                },
                {
                    data    : null,
                    render  : function(data){
                        return (data.login_terakhir != null) ? `<div class="badge badge-light fw-bolder">${data.login_terakhir}</div>` : '';
                    }, searchable:false, orderable:false,
                },
                {
                    data    : null,
                    render  : function(data){
                        return `
                            <!--begin::Update-->
                            <button class="btn btn-icon btn-active-light-primary w-30px h-30px me-3" data-bs-toggle="modal" data-bs-target="#modalEdit" title="Edit Operator" onclick="edit(${data.id})">
                                <span class="svg-icon svg-icon-3">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                        <path d="M17.5 11H6.5C4 11 2 9 2 6.5C2 4 4 2 6.5 2H17.5C20 2 22 4 22 6.5C22 9 20 11 17.5 11ZM15 6.5C15 7.9 16.1 9 17.5 9C18.9 9 20 7.9 20 6.5C20 5.1 18.9 4 17.5 4C16.1 4 15 5.1 15 6.5Z" fill="currentColor" />
                                        <path opacity="0.3" d="M17.5 22H6.5C4 22 2 20 2 17.5C2 15 4 13 6.5 13H17.5C20 13 22 15 22 17.5C22 20 20 22 17.5 22ZM4 17.5C4 18.9 5.1 20 6.5 20C7.9 20 9 18.9 9 17.5C9 16.1 7.9 15 6.5 15C5.1 15 4 16.1 4 17.5Z" fill="currentColor" />
                                    </svg>
                                </span>
                            </button>

                            <!-- DELETE -->
                            <button class="btn btn-icon btn-active-light-primary w-30px h-30px" title="Hapus Operator" onclick="destroy(${data.id}, '${data.nik}', 'operator', tableOperator)">
                                <span class="svg-icon svg-icon-3">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                        <path d="M5 9C5 8.44772 5.44772 8 6 8H18C18.5523 8 19 8.44772 19 9V18C19 19.6569 17.6569 21 16 21H8C6.34315 21 5 19.6569 5 18V9Z" fill="currentColor" />
                                        <path opacity="0.5" d="M5 5C5 4.44772 5.44772 4 6 4H18C18.5523 4 19 4.44772 19 5V5C19 5.55228 18.5523 6 18 6H6C5.44772 6 5 5.55228 5 5V5Z" fill="currentColor" />
                                        <path opacity="0.5" d="M9 4C9 3.44772 9.44772 3 10 3H14C14.5523 3 15 3.44772 15 4V4H9V4Z" fill="currentColor" />
                                    </svg>
                                </span>
                            </button>
                        `;
                    }, searchable:false, orderable:false, class:'text-end'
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

        function edit(id){
            $("#formEdit")[0].reset();
            $(".updateRoleClass").removeAttr('checked');
            $.ajax({
                url     : `operators/${id}/edit`,
                type    : "GET",
                success : function(result){
                    if(result.success){
                        $("#formEdit input[name=nik]").val(result.data.nik);
                        $("#formEdit input[name=id]").val(result.data.id);
                        if(result.data.role != null){
                            $("#updateRole"+result.data.role).attr('checked', true);
                        }
                    }else{
                        var parameter = {message:result.data, icon:'error'};
                        sweetAlert(parameter);
                    }
                }
            });
        }

        $("#formAdd").on('submit', function(e){
            e.preventDefault();
            const i = $(".buttonSubmit");
            i.attr("data-kt-indicator", "on"), i.attr('disabled', true), setTimeout((function() {
                i.removeAttr("data-kt-indicator"), i.attr('disabled', false), 
                $.ajax({
                    type        : 'POST',
                    url         : '/operators',
                    processData : false,
                    contentType : false,
                    data        : new FormData($("#formAdd")[0]),
                    success     : function(result){
                        if(result.success){
                            var parameter = {message:result.message, icon:'success'};
                            $("#modalAdd").modal('hide');
                            $("#formAdd")[0].reset();
                            tableOperator.ajax.reload();
                        }else{
                            var parameter = {message:result.message, icon:'error'};
                            $.each(result.error, function(key, value){
                                $(`#error_${key}`).text(value);
                                $(`#error_${key}`).addClass("text-danger");
                            })
                        }
                        
                        sweetAlert(parameter);
                    }
                })                            
            }), 2e3)
        });

        $("#formEdit").on('submit', function(e){
            e.preventDefault();
            const i     = $(".buttonSubmit");
            const id    = $("#formEdit input[name=id]").val();
            i.attr("data-kt-indicator", "on"), i.attr('disabled', true), setTimeout((function() {
                i.removeAttr("data-kt-indicator"); 
                i.attr('disabled', false);
                $.ajax({
                    url         : '/operators/'+id,
                    type        : 'put',
                    data        : $("#formEdit").serialize(),
                    success     : function(result){
                        if(result.success){
                            var parameter = {message:result.message, icon:'success'};
                            $("#modalEdit").modal('hide');
                            tableOperator.ajax.reload();
                        }else{
                            var parameter = {message:result.message, icon:'error'};
                            $.each(result.error, function(key, value){
                                $(`#error_edit_${key}`).text(value);
                                $(`#error_edit_${key}`).addClass("text-danger");
                            })
                        }
                        
                        sweetAlert(parameter);
                    }
                });                            
            }), 2e3)
        });

        $('#tableCari').on('keyup', function () {
            tableOperator.search( this.value ).draw();
        } );
    </script>
@endsection