{{-- Anamnesa --}}
<div class="mb-10">
    <label for="anamnesa" class="required form-label">Anamnesa (S)</label>
    <textarea class="form-control" name="anamnesa" style="height: 100px" tabindex="1" required autofocus>{{ ($kunjungans->anamnesa) ? $kunjungans->anamnesa : old('anamnesa') }}</textarea>
    @error('anamnesa')
        <label for="anamnesa" class="text-danger">{{ $message }}</label>
    @enderror
</div>