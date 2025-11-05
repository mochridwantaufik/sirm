<div class="mb-10">
    <div class="row">
        <div class="col-6">
            <label for="diagnosa" class="required form-label">Diagnosa (A)</label>
            <select class="form-select mt-5" data-control="select2" name="diagnosa[]" id="diagnosa" data-placeholder="Pilih Salah Satu Diagnosa" data-allow-clear="true" multiple="multiple" tabindex="2">
                @foreach ($diagnosas as $item)
                <option value="{{ $item->id }}">{{ $item->kode . ' | '. $item->name }}</option>
                @endforeach
            </select>
            @error('diagnosa')
            <label for="diagnosa" class="text-danger">{{ $message }}</label>
            @enderror
        </div>
        <div class="col-6">
            <label for="diagnosa" class="form-label">&nbsp;</label>
            <input type="text" name="keterangan" id="keterangan" placeholder="Keterangan" class="form-control mt-5" value="{{ $kunjungans->keterangan }}">
        </div>
    </div>
</div>