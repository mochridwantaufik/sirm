<!--begin::Modal - Update permissions-->
<div class="modal fade" id="editModal" tabindex="-1" aria-hidden="true">
    <!--begin::Modal dialog-->
    <div class="modal-dialog modal-dialog-centered mw-650px">
        <!--begin::Modal content-->
        <div class="modal-content">
            <!--begin::Modal header-->
            <div class="modal-header">
                <!--begin::Modal title-->
                <h2 class="fw-bolder">Edit Pasien</h2>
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
                <form id="editForm" class="form">
                    @csrf
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="noRekamMedis" class="required form-label">No. Rekam Medis</label>
                            <input type="text" class="form-control" name="editNoRekamMedis" readonly/>
                            <label for="noRekamMedis" class="d-none labelError" id="error_editNoRekamMedis"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="editJenisIdentitas" class="form-label">Jenis Identitas</label>
                            <select class="form-select" aria-label="Select example" name="editJenisIdentitas" tabindex="4">
                                <option selected disabled>Pilih Jenis Identitas</option>
                                @foreach ($jenisIdentitas as $item)
                                    <option value="{{ $item->id }}">{{ $item->jenis_identitas }}</option>
                                @endforeach
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="editNamaPasien" class="required form-label" tabindex="1">Nama Pasien</label>
                            <input type="text" class="form-control" name="editNamaPasien"/>
                            <label for="editNamaPasien" class="d-none labelError" id="error_editNamaPasien"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="editNoIdentitas" class="form-label">No. Identitas</label>
                            <input type="text" class="form-control" name="editNoIdentitas" tabindex="5"/>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="editTanggalLahir" class="form-label required">Tanggal Lahir</label>
                            <input class="form-control" id="datePicker2" name="editTanggalLahir" tabindex="2"/>
                            <label for="editTanggalLahir" class="d-none labelError" id="error_editTanggalLahir"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="editNamaPegawai" class="form-label">Nama Pegawai</label>
                            <input type="text" class="form-control" name="editNamaPegawai" tabindex="6"/>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="editJenisKelamin" class="required form-label">Jenis Kelamin</label>
                            <div class="form-check form-check-custom form-check-solid form-check-sm">
                                <input class="form-check-input" type="radio" value="L" name="editJenisKelamin" id="radioEditLakiLaki" tabindex="3" />
                                <label class="form-check-label me-2" for="editJenisKelamin">
                                    Laki-Laki
                                </label>
                                <input class="form-check-input" type="radio" value="P" name="editJenisKelamin" id="radioEditPerempuan" />
                                <label class="form-check-label" for="editJenisKelamin">
                                    Perempuan
                                </label>
                            </div>
                            <label for="jenisKelamin" class="d-none labelError" id="error_editJenisKelamin"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="editHubunganKeluarga" class="form-label">Hubungan Keluarga</label>
                            <select class="form-select" aria-label="Select example" name="editHubunganKeluarga" tabindex="7">
                                <option selected disabled>Pilih Hubungan Keluarga</option>
                                @foreach ($hubunganKeluargas as $item)
                                    <option value="{{ $item->id }}">{{ $item->hubungan_keluarga }}</option>
                                @endforeach
                            </select>
                        </div>
                    </div>
                    <!--begin::Actions-->
                    <div class="text-center pt-15">
                        <button type="reset" class="btn btn-light me-3" data-bs-dismiss="modal" aria-label="close">Keluar</button>
                        <button type="submit" class="btn btn-success buttonSubmit">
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