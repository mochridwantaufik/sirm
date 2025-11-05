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
                    <!--begin::Card body-->
                    <form method="post" id="formGantiPassword">
                        <div class="card-body py-4">
                            @csrf
                            <div class="d-flex flex-column scroll-y me-n7 pe-7" id="kt_modal_add_user_scroll" data-kt-scroll="true" data-kt-scroll-activate="{default: false, lg: true}" data-kt-scroll-max-height="auto" data-kt-scroll-dependencies="#kt_modal_add_user_header" data-kt-scroll-wrappers="#kt_modal_add_user_scroll" data-kt-scroll-offset="300px">
                                <div class="row mb-6 mt-10">
                                    <label class="col-lg-4 col-form-label required fw-bold fs-6">Password Lama</label>
                                    <div class="col-lg-8 fv-row">
                                        <input type="password" name="passwordLama" class="form-control form-control-lg form-control-solid" placeholder="Password Lama" />
                                        <label id="error_passwordLama" class="labelError"></label>
                                    </div>
                                </div>
                            </div>
                            <div class="row mb-6">
                                <label class="col-lg-4 col-form-label required fw-bold fs-6">Password</label>
                                <div class="col-lg-8">
                                    <div class="row">
                                        <div class="col-lg-6 fv-row">
                                            <input type="password" name="password" class="form-control form-control-lg form-control-solid mb-3 mb-lg-0" placeholder="Password Baru" />
                                            <label id="error_password" class="labelError"></label>
                                        </div>
                                        <div class="col-lg-6 fv-row">
                                            <input type="password" name="password_confirmation" class="form-control form-control-lg form-control-solid" placeholder="Konfirmasi Password" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer d-flex justify-content-end py-6 px-9">
                            <button type="submit" class="btn btn-primary buttonSubmit" data-kt-users-modal-action="submit">
                                <span class="indicator-label">Simpan</span>
                                <span class="indicator-progress">Mohon tunggu...
                                <span class="spinner-border spinner-border-sm align-middle ms-2"></span></span>
                            </button>
                        </div>
                    </form>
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
        $("#formGantiPassword").on('submit', function(e){
            e.preventDefault();
            const i = $(".buttonSubmit");
            i.attr("data-kt-indicator", "on"), i.attr('disabled', true), setTimeout((function() {
                i.removeAttr("data-kt-indicator"), i.attr('disabled', false), 
                $.ajax({
                    type        : 'POST',
                    url         : '/ganti-passwords',
                    processData : false,
                    contentType : false,
                    data        : new FormData($("#formGantiPassword")[0]),
                    success     : function(result){
                        if(result.success){
                            var parameter = {message:result.message, icon:'success'};
                            $("#formGantiPassword")[0].reset();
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
    </script>
@endsection