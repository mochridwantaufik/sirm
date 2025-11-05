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
                    <div class="card card-flush mt-10">
                        <!--begin::Card header-->
                        <div class="card-header mt-6">
                            <!--begin::Card title-->
                            <div class="card-title">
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

                                    <input class="form-control form-control-solid ms-5" placeholder="Pick date rage" id="kt_daterangepicker_4"/>
                                </div>
                            </div>
                            <div class="card-toolbar">
                                <!--begin::Button-->
                                <button type="button" id="buttonExport" class="btn btn-light-primary" onclick="exportKunjungan()">
                                <!--begin::Svg Icon | path: icons/duotune/general/gen035.svg-->
                                <span class="svg-icon svg-icon-2">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                        <rect opacity="0.3" x="12.75" y="4.25" width="12" height="2" rx="1" transform="rotate(90 12.75 4.25)" fill="currentColor"></rect>
                                        <path d="M12.0573 6.11875L13.5203 7.87435C13.9121 8.34457 14.6232 8.37683 15.056 7.94401C15.4457 7.5543 15.4641 6.92836 15.0979 6.51643L12.4974 3.59084C12.0996 3.14332 11.4004 3.14332 11.0026 3.59084L8.40206 6.51643C8.0359 6.92836 8.0543 7.5543 8.44401 7.94401C8.87683 8.37683 9.58785 8.34458 9.9797 7.87435L11.4427 6.11875C11.6026 5.92684 11.8974 5.92684 12.0573 6.11875Z" fill="currentColor"></path>
                                        <path d="M18.75 8.25H17.75C17.1977 8.25 16.75 8.69772 16.75 9.25C16.75 9.80228 17.1977 10.25 17.75 10.25C18.3023 10.25 18.75 10.6977 18.75 11.25V18.25C18.75 18.8023 18.3023 19.25 17.75 19.25H5.75C5.19772 19.25 4.75 18.8023 4.75 18.25V11.25C4.75 10.6977 5.19771 10.25 5.75 10.25C6.30229 10.25 6.75 9.80228 6.75 9.25C6.75 8.69772 6.30229 8.25 5.75 8.25H4.75C3.64543 8.25 2.75 9.14543 2.75 10.25V19.25C2.75 20.3546 3.64543 21.25 4.75 21.25H18.75C19.8546 21.25 20.75 20.3546 20.75 19.25V10.25C20.75 9.14543 19.8546 8.25 18.75 8.25Z" fill="#C4C4C4"></path>
                                    </svg>
                                </span>
                                <!--end::Svg Icon-->Export {{ $title }}</button>
                            </div>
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
                                        <th class="min-w-125px">Tanggal</th>
                                        <th class="min-w-125px">No. Rekam Medis</th>
                                        <th class="min-w-250px">Nama Pasien</th>
                                        <th class="min-w-125px">Layanan</th>
                                        <th class="min-w-125px">Poli</th>
                                        <th class="min-w-125px">Dokter</th>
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
            </div>
            <!--end::Container-->
        </div>
        <!--end::Post-->
    </div>
    <!--end::Content-->
@endsection
@section('pageScript')
    <script>
        var start = moment().subtract(29, "days");
        var end = moment();

        function exportKunjungan(){
            var parameter       = $("#tableCari").val();
            var tanggal         = $("#kt_daterangepicker_4").val();
            window.location     = `/kunjungan-export/?parameter=${parameter}&tanggal=${tanggal}`;
        }

        function cb(start, end) {
            $("#kt_daterangepicker_4").html(start.format("MMMM D, YYYY") + " - " + end.format("MMMM D, YYYY"));
        }

        $("#kt_daterangepicker_4").daterangepicker({
            startDate: start,
            endDate: end,
            ranges: {
            "Hari Ini": [moment(), moment()],
            "Kemarin": [moment().subtract(1, "days"), moment().subtract(1, "days")],
            "7 Hari terakhir": [moment().subtract(6, "days"), moment()],
            "30 Hari terakhir": [moment().subtract(29, "days"), moment()],
            "Bulan ini": [moment().startOf("month"), moment().endOf("month")],
            "Bulan lalu": [moment().subtract(1, "month").startOf("month"), moment().subtract(1, "month").endOf("month")]
            }
        }, cb);

        $("#kt_daterangepicker_4").on('change', function() {
            dataTabel.ajax.url('/kunjungans/?tanggal='+encodeURI($(this).val())).load();
        });
        
        // $("#buttonExport").on('click', function (event) {
        //     event.preventDefault();
        //     var parameter   = $("#tableCari").val();
        //     var tanggal     = $("#kt_daterangepicker_4").val();
        //     $.ajax({
        //         type    : "POST",
        //         url     : "/kunjungan-export",
        //         data    : {parameter:parameter, tanggal:tanggal},
        //         success : function(result){
        //             console.log(result);
        //         }
        //     });
        // });

        cb(start, end);

        var dataTabel = $('#dataTabel').DataTable({
            serverSide  : true,
            processing  : false,
            lengthChange: false,
            info        : false,
            sorting     : false,
            ajax        : { url : '/kunjungans/?tanggal='+encodeURI($("#kt_daterangepicker_4").val()) },
            columns     : [
                { data    :'tanggal_kunjungan', name : 'tanggal_kunjungan', searchable  : true },
                { data    :'no_rm', name : 'pasiens.no_rm', searchable  : true },
                { data    :'nama_pasien', name : 'pasiens.nama_pasien', searchable  : true },
                { data    :'layanan', name : 'layanan', searchable  : true },
                { data    :'poli', name : 'poli', searchable  : true },
                { data    :'dokter', name : 'dokter', searchable  : true },
                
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
    </script>
@endsection