<!--begin::Modal - Update permissions-->
<div class="modal fade" id="kt_modal_update_permission" tabindex="-1" aria-hidden="true">
    <!--begin::Modal dialog-->
    <div class="modal-dialog modal-dialog-centered mw-900px">
        <!--begin::Modal content-->
        <div class="modal-content">
            <!--begin::Modal header-->
            <div class="modal-header">
                <!--begin::Modal title-->
                <h2 class="fw-bolder">Edit Kunjungan Pasien</h2>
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
                        <div class="mb-3 col-md-6">
                            <label for="noRekamMedis" class="required form-label">No. Rekam Medis</label>
                            <input type="text" class="form-control" name="editNoRekamMedis" readonly/>
                            <label for="noRekamMedis" class="d-none labelError" id="error_editNoRekamMedis"></label>
                        </div>
                        <div class="mb-3 col-md-3">
                            <label for="editJenisIdentitas" class="form-label">Jenis Identitas</label>
                            <select class="form-select" aria-label="Select example" name="editJenisIdentitas" >
                                <option selected disabled>Pilih Jenis Identitas</option>
                                @foreach ($jenisIdentitas as $item)
                                    <option value="{{ $item->id }}">{{ $item->jenis_identitas }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="mb-3 col-md-3">
                            <label for="editNoIdentitas" class="form-label">No. Identitas</label>
                            <input type="text" class="form-control" name="editNoIdentitas" />
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="editNamaPasien" class="required form-label">Nama Pasien</label>
                            <input type="text" class="form-control" name="editNamaPasien" />
                            <label for="editNamaPasien" class="d-none labelError" id="error_editNamaPasien"></label>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="editNamaPegawai" class="form-label">Nama Pegawai</label>
                            <input type="text" class="form-control" name="editNamaPegawai" />
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="editTanggalLahir" class="form-label required">Tanggal Lahir</label>
                            <input class="form-control" id="datePicker2" name="editTanggalLahir" />
                            <label for="editTanggalLahir" class="d-none labelError" id="error_editTanggalLahir"></label>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="editHubunganKeluarga" class="form-label">Hubungan Keluarga</label>
                            <select class="form-select" aria-label="Select example" name="editHubunganKeluarga" >
                                <option selected disabled>Pilih Hubungan Keluarga</option>
                                @foreach ($hubunganKeluargas as $item)
                                    <option value="{{ $item->id }}">{{ $item->hubungan_keluarga }}</option>
                                @endforeach
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="editJenisKelamin" class="required form-label">Jenis Kelamin</label>
                            <div class="form-check form-check-custom form-check-solid form-check-sm">
                                <input class="form-check-input" type="radio" value="L" name="editJenisKelamin" id="radioEditLakiLaki"  />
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
                        <div class="mb-3 col-md-3">
                            <label for="editPekerjaan" class="form-label">Pekerjaan</label>
                            <select class="form-select" aria-label="Pilih Pekerjaan" name="editPekerjaan" tabindex="11">
                                <option selected disabled>Pilih Pekerjaan</option>
                                @foreach ($pekerjaans as $item)
                                    <option value="{{ $item->id }}">{{ $item->pekerjaan }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="mb-3 col-md-3">
                            <label for="editFakultasUnit" class="form-label">Fakultas/Unit</label>
                            <select class="form-select" aria-label="Pilih Fakultas/Unit" name="editFakultasUnit" tabindex="12">
                                <option selected disabled>Pilih Fakultas/Unit</option>
                                @foreach ($fakultasUnits as $item)
                                    <option value="{{ $item->id }}">{{ $item->fakultas_unit }}</option>
                                @endforeach
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-3">
                            <label for="editPoli" class="required form-label">Poli</label>
                            <select class="form-select" aria-label="Pilih Poli" name="editPoli" >
                                <option selected disabled>Pilih Poli</option>
                                @foreach ($polis as $item)
                                    <option value="{{ $item->id }}">{{ $item->poli }}</option>
                                @endforeach
                            </select>
                            <label for="poli" class="d-none labelError" id="error_editPoli"></label>
                        </div>
                        <div class="mb-3 col-md-3">
                            <label for="editDokter" class="required form-label">Dokter</label>
                            <select class="form-select" aria-label="Pilih Dokter" name="editDokter" >
                                <option selected disabled>Pilih Dokter</option>
                                @foreach ($operators as $item)
                                <option value="{{ $item->id }}">{{ $item->nama }}</option>
                                @endforeach
                            </select>
                            <label for="dokter" class="d-none labelError" id="error_editDokter"></label>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="editKontak" class="form-label required">No. Kontak</label>
                            <input type="text" class="form-control" name="editKontak" >
                            <label for="editKontak" class="d-none labelError" id="error_editKontak"></label>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-3">
                            <label for="editLayanan" class="required form-label">Layanan</label>
                            <div class="form-check form-check-custom form-check-solid form-check-sm">
                                @foreach ($layanans as $item)
                                    <input class="form-check-input" type="radio" value="{{ $item->id }}" name="editLayanan"   />
                                    <label class="form-check-label me-2" for="layanan">
                                        {{ $item->layanan }}
                                    </label>
                                @endforeach
                            </div>
                            <label for="layanan" class="d-none labelError" id="error_editLayanan"></label>
                        </div>
                        <div class="mb-3 col-md-3">
                            <label for="noBpjs" class="required form-label">No. BPJS</label>
                            <input type="text" class="form-control" name="editNoBpjs" disabled />
                            <label for="noBpjs" class="d-none labelError" id="error_editNoBpjs"></label>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="editAlamat" class="form-label required">Alamat</label>
                            <textarea class="form-control" name="editAlamat" /></textarea>
                            <label for="editAlamat" class="d-none labelError" id="error_editAlamat"></label>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="editParamedis" class="form-label required">Paramedis</label>
                            <select class="form-select" aria-label="Pilih Dokter" name="editParamedis" >
                                <option selected disabled>Pilih paramedis</option>
                                @foreach ($paramedis as $item)
                                    <option value="{{ $item->id }}">{{ $item->nama }}</option>
                                @endforeach
                            </select>
                            <label for="editParamedis" class="d-none labelError" id="error_editParamedis"></label>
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