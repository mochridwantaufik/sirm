<!--begin::Modal - New Target-->
<div class="modal fade" id="addModal" tabindex="-1" aria-hidden="true">
    <!--begin::Modal dialog-->
    <div class="modal-dialog modal-dialog-centered mw-650px">
        <!--begin::Modal content-->
        <div class="modal-content">
            <!--begin::Modal header-->
            <div class="modal-header">
                <!--begin::Modal title-->
                <h2 class="fw-bolder">Tambah Pasien</h2>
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
                <form id="addForm" class="form">
                    @csrf
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="noRekamMedis" class="required form-label">No. Rekam Medis</label>
                            <input type="text" class="form-control" name="noRekamMedis" readonly/>
                            <label for="noRekamMedis" class="d-none labelError" id="error_noRekamMedis"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="jenisIdentitas" class="form-label">Jenis Identitas</label>
                            <select class="form-select" aria-label="Select example" name="jenisIdentitas" tabindex="4">
                                <option selected disabled>Pilih Jenis Identitas</option>
                                @foreach ($jenisIdentitas as $item)
                                    <option value="{{ $item->id }}">{{ $item->jenis_identitas }}</option>
                                @endforeach
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="namaPasien" class="required form-label" tabindex="1">Nama Pasien</label>
                            <input type="text" class="form-control" name="namaPasien"/>
                            <label for="namaPasien" class="d-none labelError" id="error_namaPasien"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="noIdentitas" class="form-label">No. Identitas</label>
                            <input type="text" class="form-control" name="noIdentitas" tabindex="5"/>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="tanggalLahir" class="form-label required">Tanggal Lahir</label>
                            <input class="form-control" id="datePicker" name="tanggalLahir" tabindex="2"/>
                            <label for="tanggalLahir" class="d-none labelError" id="error_tanggalLahir"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="namaPegawai" class="form-label">Nama Pegawai</label>
                            <input type="text" class="form-control" name="namaPegawai" tabindex="6"/>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-7 col-md-6">
                            <label for="jenisKelamin" class="required form-label">Jenis Kelamin</label>
                            <div class="form-check form-check-custom form-check-solid form-check-sm">
                                <input class="form-check-input" type="radio" value="L" name="jenisKelamin" id="radioEditLakiLaki" tabindex="3" />
                                <label class="form-check-label me-2" for="jenisKelamin">
                                    Laki-Laki
                                </label>
                                <input class="form-check-input" type="radio" value="P" name="JenisKelamin" id="radioEditPerempuan" />
                                <label class="form-check-label" for="jenisKelamin">
                                    Perempuan
                                </label>
                            </div>
                            <label for="jenisKelamin" class="d-none labelError" id="error_jenisKelamin"></label>
                        </div>
                        <div class="mb-7 col-md-6">
                            <label for="hubunganKeluarga" class="form-label">Hubungan Keluarga</label>
                            <select class="form-select" aria-label="Select example" name="hubunganKeluarga" tabindex="7">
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
                        <button type="submit" class="btn btn-primary buttonSubmit">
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
<!--end::Modal - New Target-->