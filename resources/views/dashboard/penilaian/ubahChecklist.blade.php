@extends('dashboard.layouts.app')

@section('container')
<h2>Checklist Indikator – {{ $alternatif->nama }}</h2>

<form action="{{ route('penilaian.simpanChecklist', $alternatif->id) }}" method="POST">
    @csrf
    @foreach($indikator as $kKey=>$kriteria)
    <div class="mb-5 bg-white shadow-md p-4 rounded">
        <h3 class="font-bold text-purple-700">{{ $kriteria['label'] }}</h3>
        <table class="w-full mt-2">
            <thead>
                <tr>
                    <th>No</th>
                    <th>Indikator</th>
                    <th class="text-center">Ya</th>
                    <th class="text-center">Tidak</th>
                </tr>
            </thead>
            <tbody>
                @foreach($kriteria['items'] as $kode=>$nama)
                @php
                    $key = $kKey.'_'.$kode;
                    $checked = isset($tersimpan[$key]) && $tersimpan[$key]->tersedia;
                @endphp
                <tr>
                    <td>{{ $kode }}</td>
                    <td>{{ $nama }}</td>
                    <td class="text-center">
                        <input type="checkbox" name="checklist[{{ $kKey }}][{{ $kode }}]" value="1" {{ $checked ? 'checked' : '' }}>
                    </td>
                    <td class="text-center">
                        <input type="checkbox" disabled {{ !$checked ? 'checked' : '' }}>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    @endforeach

    <button type="submit" class="btn btn-success mt-4">Simpan Checklist</button>
</form>
@endsection