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
                        <h2 class="fw-bolder">Status Rawat Jalan Layanan Kesehatan Gigi & Mulut</h2>
                    </div>
                    <!--end::Card header-->
                    <form action="/diagnosa-gigis/{{ Crypt::encrypt($kunjungans->id) }}" method="POST" id="pemeriksaanGigiForm">
                        @method('PUT')
                        @csrf
                        <!--begin::Card body-->
                        <div class="card-body pt-0">
                            @include('Rekammedis.pendaftaran')

                            <div class="separator my-10"></div>

                            @include('Rekammedis.anamnesa')

                            <div class="separator my-10"></div>
                            <span>Pemeriksaan Fisik (O)</span>
                            <div class="table-responsive">
                                <table class="table table-rounded border gy-7 gs-7">
                                    <thead>
                                        <tr class="fw-bold fs-6 text-gray-800">
                                            <th></th>
                                            <th></th>
                                            <th></th>
                                            <th><span id="anakAtasKanan5" class="buttonGigi">V</span></th>
                                            <th><span id="anakAtasKanan4" class="buttonGigi">IV</span></th>
                                            <th><span id="anakAtasKanan3" class="buttonGigi">III</span></th>
                                            <th><span id="anakAtasKanan2" class="buttonGigi">II</span></th>
                                            <th style="border-right:1px solid #eff2f5"><span id="anakAtasKanan1" class="buttonGigi">I</span></th>
                                            <th><span id="anakAtasKiri1" class="buttonGigi">I</span></th>
                                            <th><span id="anakAtasKiri2" class="buttonGigi">II</span></th>
                                            <th><span id="anakAtasKiri3" class="buttonGigi">III</span></th>
                                            <th><span id="anakAtasKiri4" class="buttonGigi">IV</span></th>
                                            <th><span id="anakAtasKiri5" class="buttonGigi">V</span></th>
                                            <th></th>
                                            <th></th>
                                            <th></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr class="border-bottom border-gray-200">
                                            <td><span id="dewasaAtasKanan8" class="buttonGigi">8</span></td>
                                            <td><span id="dewasaAtasKanan7" class="buttonGigi">7</span></td>
                                            <td><span id="dewasaAtasKanan6" class="buttonGigi">6</span></td>
                                            <td><span id="dewasaAtasKanan5" class="buttonGigi">5</span></td>
                                            <td><span id="dewasaAtasKanan4" class="buttonGigi">4</span></td>
                                            <td><span id="dewasaAtasKanan3" class="buttonGigi">3</span></td>
                                            <td><span id="dewasaAtasKanan2" class="buttonGigi">2</span></td>
                                            <td style="border-right:1px solid #eff2f5"><span id="dewasaAtasKanan1" class="buttonGigi">1</span></td>
                                            <td><span id="dewasaAtasKiri1" class="buttonGigi">1</span></td>
                                            <td><span id="dewasaAtasKiri2" class="buttonGigi">2</span></td>
                                            <td><span id="dewasaAtasKiri3" class="buttonGigi">3</span></td>
                                            <td><span id="dewasaAtasKiri4" class="buttonGigi">4</span></td>
                                            <td><span id="dewasaAtasKiri5" class="buttonGigi">5</span></td>
                                            <td><span id="dewasaAtasKiri6" class="buttonGigi">6</span></td>
                                            <td><span id="dewasaAtasKiri7" class="buttonGigi">7</span></td>
                                            <td><span id="dewasaAtasKiri8" class="buttonGigi">8</span></td>
                                        </tr>
                                        <tr>
                                            <td><span id="dewasaBawahKanan8" class="buttonGigi">8</span></td>
                                            <td><span id="dewasaBawahKanan7" class="buttonGigi">7</span></td>
                                            <td><span id="dewasaBawahKanan6" class="buttonGigi">6</span></td>
                                            <td><span id="dewasaBawahKanan5" class="buttonGigi">5</span></td>
                                            <td><span id="dewasaBawahKanan4" class="buttonGigi">4</span></td>
                                            <td><span id="dewasaBawahKanan3" class="buttonGigi">3</span></td>
                                            <td><span id="dewasaBawahKanan2" class="buttonGigi">2</span></td>
                                            <td style="border-right:1px solid #eff2f5"><span id="dewasaBawahKanan1" class="buttonGigi">1</span></td>
                                            <td><span id="dewasaBawahKiri1" class="buttonGigi">1</span></td>
                                            <td><span id="dewasaBawahKiri2" class="buttonGigi">2</span></td>
                                            <td><span id="dewasaBawahKiri3" class="buttonGigi">3</span></td>
                                            <td><span id="dewasaBawahKiri4" class="buttonGigi">4</span></td>
                                            <td><span id="dewasaBawahKiri5" class="buttonGigi">5</span></td>
                                            <td><span id="dewasaBawahKiri6" class="buttonGigi">6</span></td>
                                            <td><span id="dewasaBawahKiri7" class="buttonGigi">7</span></td>
                                            <td><span id="dewasaBawahKiri8" class="buttonGigi">8</span></td>
                                        </tr>
                                    </tbody>
                                    <tfoot>
                                        <tr class="fw-bold fs-6 text-gray-800">
                                            <th></th>
                                            <th></th>
                                            <th></th>
                                            <th><span id="anakBawahKanan5" class="buttonGigi">V</span></th>
                                            <th><span id="anakBawahKanan4" class="buttonGigi">IV</span></th>
                                            <th><span id="anakBawahKanan3" class="buttonGigi">III</span></th>
                                            <th><span id="anakBawahKanan2" class="buttonGigi">II</span></th>
                                            <th style="border-right:1px solid #eff2f5"><span id="anakBawahKanan1" class="buttonGigi">I</span></th>
                                            <th><span id="anakBawahKiri1" class="buttonGigi">I</span></th>
                                            <th><span id="anakBawahKiri2" class="buttonGigi">II</span></th>
                                            <th><span id="anakBawahKiri3" class="buttonGigi">III</span></th>
                                            <th><span id="anakBawahKiri4" class="buttonGigi">IV</span></th>
                                            <th><span id="anakBawahKiri5" class="buttonGigi">V</span></th>
                                            <th></th>
                                            <th></th>
                                            <th></th>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                            <div class="separator my-10"></div>

                            @include('Rekammedis.diagnosa')

                            <div class="separator my-10"></div>
                            
                            @include('Rekammedis.rencanaEdukasi')
                        </div>
                        <!--end::Card body-->
                        @can('Diagnosa-Gigi_edit')
                        <div class="card-footer pt-6">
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
    @include("Diagnosa Gigi & Mulut.pemeriksaanModal")
    @include("Rekammedis.rencanaMedikamentosa")
@endsection
@section('pageScript')
    <script src="{{ asset('plugins/custom/formrepeater/formrepeater.bundle.js') }}"></script>
    <script>
        var baruBuka = 0;
        var kunjunganId = '{{ Crypt::encrypt($kunjungans->id) }}';

        var popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'))
        var popoverList = popoverTriggerList.map(function (popoverTriggerEl) {
            return new bootstrap.Popover(popoverTriggerEl)
        })

        @if($pemeriksaanGigis)
            @foreach($pemeriksaanGigis as $item)
                $("#{{ $item->posisi }}").addClass("badge badge-primary");
                $("#{{ $item->posisi }}").attr("title", "{{ $item->posisi }}");
                $("#{{ $item->posisi }}").attr("data-bs-toggle", "popover");
                $("#{{ $item->posisi }}").attr("data-bs-placement", "auto");
                $("#{{ $item->posisi }}").attr("data-bs-content", "{{ $item->hasil_pemeriksaan }}");
                $("#{{ $item->posisi }}").attr("data-bs-trigger", "hover");
            @endforeach
        @endif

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
        
        $(".buttonGigi").on('click', function(){
            var posisi = $(this).attr('id');
            $("#posisiGigi").text(posisi);
            $("#pemeriksaanForm input[name=kunjunganId]").val(kunjunganId);
            $("#pemeriksaanForm input[name=posisi]").val(posisi);
            var kirim = posisi +','+ kunjunganId;
            $.ajax({
                type    : 'GET',
                url     : `/pemeriksaan-gigis/${kirim}/edit`,
                processData : false,
                contentType : false,
                success : function(result){
                    if(result.count > 0){
                        $("#pemeriksaanForm input[name=pemeriksaanKondisiGigi]").val(result.data.hasil_pemeriksaan);
                        $("#pemeriksaanForm input[name=id]").val(result.data.id);
                        $("#hapusPemeriksaanGigiButton").removeClass('d-none');
                    }else{
                        $("#pemeriksaanForm input[name=id]").val(null);
                        $("#pemeriksaanForm input[name=pemeriksaanKondisiGigi]").val(null);
                        $("#hapusPemeriksaanGigiButton").addClass('d-none');
                    }
                }
            });
            $("#pemeriksaanModal").modal('show');
        });

        $("#pemeriksaanForm").on('submit', function(e){
            e.preventDefault();
            const buttonSubmit = $(".buttonSubmit");
            buttonSubmit.attr("data-kt-indicator", "on"); 
            buttonSubmit.attr('disabled', true);
            $.ajax({
                type        : 'POST',
                url         : '/pemeriksaan-gigis',
                processData : false,
                contentType : false,
                data        : new FormData($("#pemeriksaanForm")[0]),
                success     : function(result){
                    if(result.success){
                        var parameter = {message:result.message, icon:'success'};
                        $("#pemeriksaanModal").modal('hide');
                        $("#pemeriksaanForm")[0].reset();
                        $(`#${result.data.posisi}`).addClass("badge badge-primary");
                        $(`#${result.data.posisi}`).attr("title", result.data.hasilPemeriksaan);
                        $(".labelError").addClass("d-none");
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
        
        $("#hapusPemeriksaanGigiButton").on('click', function(){
            var id = $("#pemeriksaanForm input[name=id]").val();
            var posisi = $("#pemeriksaanForm input[name=posisi]").val();
            destroy(id, posisi, 'pemeriksaan-gigi', null);
        });

        function list(){
            $("#pemeriksaanModal").modal('hide');
            var posisi = $("#pemeriksaanForm input[name=posisi]").val();
            $(`#${posisi}`).removeClass("badge badge-primary");
            $(`#${posisi}`).removeAttr("title data-bs-toggle data-bs-placement data-bs-content data-bs-trigger");
            $("#pemeriksaanForm")[0].reset();
        }
    </script>
    <script src="{{ asset('pemeriksaan.js') }}"></script>
@endsection