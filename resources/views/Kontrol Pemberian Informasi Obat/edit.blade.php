<!--begin::Modal - Update permissions-->
<div class="modal fade" id="kontrolInformasiObatModal" tabindex="-1" aria-hidden="true">
    <!--begin::Modal dialog-->
    <div class="modal-dialog modal-dialog-centered mw-900px">
        <!--begin::Modal content-->
        <div class="modal-content">
            <!--begin::Modal header-->
            <div class="modal-header">
                <!--begin::Modal title-->
                <h2 class="fw-bolder">Medikamentosa</h2>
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
                <form id="kontrolInformasiObatForm" class="form">
                    @csrf
                    <div class="form-group row mt-3">
                        <div class="col-md-6">
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="dokter" value="{{ Session::get('nama') }}" placeholder="Dokter" readonly/>
                                <input type="hidden" class="form-control" id="kunjunganId" name="kunjunganId"/>
                                <label for="dokter">Dokter</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="tanggal" placeholder="Tanggal" readonly/>
                                <label for="tanggal">Tanggal</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="unitPelayanan" placeholder="Unit Pelayanan" readonly/>
                                <label for="unitPelayanan">Unit Pelayanan</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="rencanaMedikamentosaPasienDiagnosa" placeholder="Diagnosa" readonly/>
                                <label for="diagnosa">Diagnosa</label>
                            </div>
                        </div>
                    </div>
                    <div class="separator my-5"></div>

                    <table class="table" id="tableObat">
                        <thead>
                            <tr>
                                <th>No.</th>
                                <th>Nama Obat</th>
                                <th>Sediaan</th>
                                <th>Jumlah</th>
                                <th>Dosis</th>
                                <th>Penggunaan</th>
                            </tr>
                        </thead>
                        <tbody>
                        </tbody>
                    </table>
                    
                    <div class="separator my-5"></div>
                    <div class="form-group row mt-3">
                        <div class="col-md-6">
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="pro" placeholder="Pro" readonly/>
                                <label for="pro">Pro</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="usia" placeholder="Usia" readonly/>
                                <label for="usia">Usia</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="bb" placeholder="BB" readonly/>
                                <label for="bb">BB</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="alamat" placeholder="Alamat" readonly/>
                                <label for="alamat">Alamat</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="status" placeholder="Status" readonly/>
                                <label for="status">Status</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="layanan" placeholder="Layanan" readonly/>
                                <label for="layanan">Layanan</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group mb-2">
                                <label class="form-label">Alergi</label>
                                <div class="form-check form-check-custom form-check-solid">
                                    <input class="form-check-input" type="radio" value="1" name="alergi" />
                                    <label class="form-check-label me-3" for="alergi">
                                        Ya
                                    </label>
                                    <input class="form-check-input" type="radio" value="0" name="alergi" />
                                    <label class="form-check-label" for="alergi">
                                        Tidak
                                    </label>
                                </div>
                            </div>
                            <div class="form-group mb-2">
                                <label class="form-label">Hamil</label>
                                <div class="form-check form-check-custom form-check-solid">
                                    <input class="form-check-input" type="radio" value="1" name="hamil" />
                                    <label class="form-check-label me-3" for="hamil">
                                        Ya
                                    </label>
                                    <input class="form-check-input" type="radio" value="0" name="hamil" />
                                    <label class="form-check-label" for="hamil">
                                        Tidak
                                    </label>
                                </div>
                            </div>
                            <div class="form-group mb-2">
                                <label class="form-label">Menyusui</label>
                                <div class="form-check form-check-custom form-check-solid">
                                    <input class="form-check-input" type="radio" value="1" name="menyusui" />
                                    <label class="form-check-label me-3" for="menyusui">
                                        Ya
                                    </label>
                                    <input class="form-check-input" type="radio" value="0" name="menyusui" />
                                    <label class="form-check-label" for="menyusui">
                                        Tidak
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!--begin::Actions-->
                    <div class="text-center pt-15">
                        <button type="reset" class="btn btn-light me-3" data-bs-dismiss="modal" aria-label="close">Keluar</button>
                        <button type="submit" class="btn btn-success buttonSubmit">
                            <span class="indicator-label">Verifikasi</span>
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