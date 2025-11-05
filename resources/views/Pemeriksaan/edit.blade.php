<!--begin::Modal - Update permissions-->
<div class="modal fade" id="pemeriksaanModal" tabindex="-1" aria-hidden="true">
    <!--begin::Modal dialog-->
    <div class="modal-dialog modal-dialog-centered mw-900px">
        <!--begin::Modal content-->
        <div class="modal-content">
            <!--begin::Modal header-->
            <div class="modal-header">
                <!--begin::Modal title-->
                <h2 class="fw-bolder">Pemeriksaan Pasien</h2>
                <!--end::Modal title-->
                <!--begin::Close-->
                <div class="btn btn-icon btn-sm btn-active-icon-primary" data-bs-dismiss="modal" aria-label="close">
                    <!--begin::Svg Icon | path: icons/duotune/arrows/arr061.svg-->
                    <span class="svg-icon svg-icon-1">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                            <rect opacity="0.5" x="6" y="17.3137" width="16" height="2" rx="1" transform="rotate(-45 6 17.3137)" fill="currentColor" />
                            <rect x="7.41422" y="6" width="16" height="2" rx="1" transform="rotate(45 7.41422 6)" fill="currentColor" />
                        </svg>
                    </span>
                    <!--end::Svg Icon-->
                </div>
                <!--end::Close-->
            </div>
            <!--end::Modal header-->
            <!--begin::Modal body-->
            <div class="modal-body scroll-y mx-5 mx-xl-15 my-7">
                <!--begin::Form-->
                <form id="pemeriksaanForm" class="form">
                    @csrf
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="pemeriksaanNoRekamMedis" class="form-label">No. Rekam Medis</label>
                            <input type="text" class="form-control" name="pemeriksaanNoRekamMedis" readonly/>
                            <label for="pemeriksaanNoRekamMedis" class="d-none labelError" id="error_pemeriksaanNoRekamMedis"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="pemeriksaanNamaPasien" class="form-label" tabindex="1">Nama Pasien</label>
                            <input type="text" class="form-control" name="pemeriksaanNamaPasien" readonly/>
                            <label for="pemeriksaanNamaPasien" class="d-none labelError" id="error_pemeriksaanNamaPasien"></label>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="pemeriksaanTD" class="form-label required">TD</label>
                            <div class="input-group mb-5">
                                <input type="number" class="form-control" name="pemeriksaanTD" aria-label="TD" aria-describedby="basic-addon2"/>
                                <span class="input-group-text" id="basic-addon2">mmHg</span>
                            </div>
                            <label for="pemeriksaanTD" class="d-none labelError" id="error_pemeriksaanTD"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="pemeriksaanN" class="form-label required" tabindex="1">N</label>
                            <div class="input-group mb-5">
                                <input type="number" class="form-control" name="pemeriksaanN" aria-label="N" aria-describedby="basic-addon3"/>
                                <span class="input-group-text" id="basic-addon3">x/menit</span>
                            </div>
                            <label for="pemeriksaanN" class="d-none labelError" id="error_pemeriksaanN"></label>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="pemeriksaanR" class="form-label required">R</label>
                            <div class="input-group mb-5">
                                <input type="number" class="form-control" name="pemeriksaanR" aria-label="N" aria-describedby="basic-addon4"/>
                                <span class="input-group-text" id="basic-addon4">x/menit</span>
                            </div>
                            <label for="pemeriksaanR" class="d-none labelError" id="error_pemeriksaanR"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="pemeriksaanS" class="form-label required" tabindex="1">S</label>
                            <div class="input-group mb-5">
                                <input type="number" class="form-control" name="pemeriksaanS" aria-label="N" aria-describedby="basic-addon5"/>
                                <span class="input-group-text" id="basic-addon5">C</span>
                            </div>
                            <label for="pemeriksaanS" class="d-none labelError" id="error_pemeriksaanS"></label>
                        </div>
                    </div>
                    <label for="pemeriksaanPenunjang" class="form-label" tabindex="1">Pemeriksaan Penunjang (jika diperlukan)</label>
                    <textarea class="form-control" name="pemeriksaanPenunjang"/></textarea>
                    <label for="pemeriksaanPenunjang" class="d-none labelError" id="error_pemeriksaanPenunjang"></label>
                    
                    <!--begin::Actions-->
                    <div class="text-center pt-15">
                        <button type="reset" class="btn btn-light me-3" data-bs-dismiss="modal" aria-label="close">Keluar</button>
                        <button type="submit" class="btn btn-warning buttonSubmit">
                            <span class="indicator-label">Simpan</span>
                            <span class="indicator-progress">Mohon tunggu...
                            <span class="spinner-border spinner-border-sm align-middle ms-2"></span></span>
                        </button>
                    </div>
                    <!--end::Actions-->
                </form>
                <!--end::Form-->
            </div>
            <!--end::Modal body-->
        </div>
        <!--end::Modal content-->
    </div>
    <!--end::Modal dialog-->
</div>
<!--end::Modal - Update permissions-->