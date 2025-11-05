<div class="row">
    <div class="col-md-6">
        <div class="mb-10">
            <label for="rencanaLayananKlinis" class="required form-label">Rencana Layanan Klinis (P)</label>
            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" id="rencanaMedikamentosa" 
                    value="medikamentosa" {{ ($kunjungans->rencana_medikamentosa == 1) ? "checked" : "" }} name="rencanaLayananKlinis[]" tabindex="3"/>
                <span class="form-check-label">
                    Medikamentosa
                </span>
            </label>
            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" id="rencanaTindakan" value="tindakan" {{ ($kunjungans->rencana_tindakan) ? "checked" : "" }} name="rencanaLayananKlinis[]" tabindex="4"/>
                <span class="form-check-label">
                    Tindakan
                </span>
            </label>
            
            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" value="rujuk" {{ ($kunjungans->rencana_rujuk == 1) ? "checked" : "" }} name="rencanaLayananKlinis[]" tabindex="5"/>
                <span class="form-check-label">
                    Rujuk
                </span>
            </label>
            @error('rencanaLayananKlinis')
                <label for="rencanaLayananKlinis" class="text-danger">{{ $message }}</label>
            @enderror
            
            {{-- tindakan --}}
            <select class="form-select mt-3" data-control="select2" name="tindakan[]" id="tindakan" data-placeholder="Pilih Salah Satu Tindakan" data-allow-clear="true" multiple="multiple" disabled>
                @foreach ($tindakans as $item)
                    <option value="{{ $item->id }}">{{ $item->nama }}</option>
                @endforeach
            </select>
            @error('tindakan')
            <label for="tindakan" class="text-danger">{{ $message }}</label>
            @enderror

            {{-- pelaksanaanLayanan --}}
            <div class="form-floating mt-2">
                <textarea class="form-control" placeholder="Pelaksanaan Layanan (E)" name="pelaksanaanLayanan" style="height: 100px" tabindex="6">{{ ($kunjungans->pelaksanaan_layanan) ? $kunjungans->pelaksanaan_layanan : old('pelaksanaanLayanan') }}</textarea>
                <label for="floatingTextarea2">Pelaksanaan Layanan (E)</label>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="mb-10">
            <label for="edukasi" class="required form-label">Edukasi</label>
            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" value="penjelasan_penyakit" {{ ($kunjungans->edukasi_penjelasan_penyakit == 1) ? "checked" : "" }} name="edukasi[]" tabindex="7"/>
                <span class="form-check-label">
                    PenjelasanPenyakit
                </span>
            </label>
            
            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" value="hasil_pemeriksaan" {{ ($kunjungans->edukasi_hasil_pemeriksaan == 1) ? "checked" : "" }} name="edukasi[]" tabindex="8"/>
                <span class="form-check-label">
                    Hasil Pemeriksaan
                </span>
            </label>
            
            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" value="tindakan_medis" {{ ($kunjungans->edukasi_tindakan_medis == 1) ? "checked" : "" }} name="edukasi[]" tabindex="9"/>
                <span class="form-check-label">
                    Tindakan Medis
                </span>
            </label>
            
            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" value="komplikasi_risiko_pengobatan" {{ ($kunjungans->edukasi_komplikasi_risiko_pengobatan == 1) ? "checked" : "" }} name="edukasi[]" tabindex="10"/>
                <span class="form-check-label">
                    Komplikasi Risiko Pengobatan
                </span>
            </label>

            <label class="form-check form-check-custom mt-1">
                <input class="form-check-input" type="checkbox" value="lain_lain" {{ ($kunjungans->edukasi_lain_lain != null) ? "checked" : "" }} name="edukasi[]" id="edukasiLainLain" tabindex="11"/>
                <span class="form-check-label">
                    Lain-lain
                </span>
            </label>

            <div class="form-floating mt-2">
                <textarea class="form-control" placeholder="Lain-Lain" name="edukasiDeskripsiLainLain" id="edukasiDeskripsiLainLain" style="height: 100px" tabindex="12" disabled>{{ ($kunjungans->edukasi_lain_lain) ? $kunjungans->edukasi_lain_lain : old('edukasiLainLain') }}</textarea>
                <label for="floatingTextarea2">Lain-Lain</label>
            </div>

            @error('edukasi')
                <label for="edukasi" class="text-danger">{{ $message }}</label>
            @enderror
        </div>
    </div>
</div>