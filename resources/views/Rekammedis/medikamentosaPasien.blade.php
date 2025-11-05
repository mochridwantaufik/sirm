@foreach ($data as $data)
    {{-- @php dd($data) @endphp --}}
    <div class="form-group" id="medikamentosaPasien{{ $data->id }}">
        <div class="form-group row mt-3">
            <div class="col-md-3">
                <select name="namaObat[{{ $data->id }}]" class="form-select" data-control="select2" data-dropdown-parent="#rencanaMedikamentosaModal" tabindex="-1" 
                    data-placeholder="Pilih Nama Obat" id="namaObat{{ $data->id }}" onchange="pilihObatTersimpan('{{ $data->id }}', this.value)">
                    <option selected disabled>Pilih Nama Obat</option>
                    @foreach ($medikamentosas as $item)
                        <option value="{{ $item->id }}" {{ $item->id == $data->medikamentosa_id ? "selected" : "" }}>{{ $item->nama }}</option>
                    @endforeach
                </select>
            </div>
            <div class="col-md-2">
                <input type="text" class="form-control mb-2 mb-md-0" name="sediaan[{{ $data->id }}]" id="sediaan{{ $data->id }}" placeholder="Sediaan" value="{{ $data->medikamentosa->satuan->nama }}" readonly />
            </div>
            <div class="col-md-2">
                <input type="number" class="form-control mb-2 mb-md-0" name="jumlah[{{ $data->id }}]" id="jumlah[{{ $data->id }}]" placeholder="jumlah" value="{{ $data->jumlah }}" />
            </div>
            <div class="col-md-2">
                <input type="text" class="form-control mb-2 mb-md-0" name="dosis[{{ $data->id }}]" id="dosis[{{ $data->id }}]" placeholder="Dosis" value="{{ $data->dosis }}" />
            </div>
            <div class="col-md-2">
                <input type="text" class="form-control mb-2 mb-md-0" name="penggunaan[{{ $data->id }}]" id="penggunaan[{{ $data->id }}]" placeholder="Penggunaan" value="{{ $data->penggunaan }}" />
            </div>
            <div class="col-md-1">
                <a href="javascript:;" onclick="deleteMedikamentosaPasien('{{ $data->id }}')" class="btn btn-sm btn-light-danger">
                    <i class="la la-trash-o"></i>
                </a>
            </div>
        </div>
    </div>
@endforeach