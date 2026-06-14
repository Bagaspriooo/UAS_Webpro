@extends('layouts.public')

@section('title', 'Beranda')

@section('content')
<div class="row gx-5">
    <!-- Left Column: Articles -->
    <div class="col-lg-8">
        @forelse($artikel as $item)
            <div class="card border-0 shadow-sm mb-5" style="border-radius: 12px; overflow: hidden;">
                @if($item->gambar)
                    <img src="{{ asset('storage/gambar/' . $item->gambar) }}" class="card-img-top" alt="{{ $item->judul }}" style="height: 300px; object-fit: cover;">
                @endif
                <div class="card-body p-4 p-md-5">
                    <span class="badge badge-category rounded-pill mb-3">
                        {{ $item->kategori->nama_kategori ?? 'Umum' }}
                    </span>
                    
                    <h3 class="card-title fw-bold mb-4" style="color: #2A3644;">{{ $item->judul }}</h3>
                    
                    <div class="d-flex align-items-center mb-4">
                        <div class="avatar-circle me-3">
                            {{ strtoupper(substr($item->penulis->nama_depan ?? 'A', 0, 1)) }}
                        </div>
                        <div class="text-secondary" style="font-size: 0.85rem;">
                            <span style="color: #555;">{{ $item->penulis->nama_depan ?? 'Anonim' }} {{ $item->penulis->nama_belakang ?? '' }}</span> 
                            <span class="mx-2">&bull;</span> 
                            {{ $item->hari_tanggal }}
                        </div>
                    </div>
                    
                    <p class="card-text text-secondary mb-4" style="line-height: 1.7; font-size: 0.95rem;">
                        {{ Str::limit(strip_tags($item->isi), 200) }}
                    </p>
                    
                    <a href="{{ route('pengunjung.detail', $item->id) }}" class="btn btn-success-custom rounded-pill px-4 py-2" style="font-size: 0.85rem; font-weight: 500;">
                        Baca Selengkapnya &rarr;
                    </a>
                </div>
            </div>
        @empty
            <div class="alert alert-info border-0 shadow-sm rounded-4">Belum ada artikel yang diterbitkan.</div>
        @endforelse
    </div>

    <!-- Right Column: Sidebar -->
    <div class="col-lg-4">
        <div class="card border-0 shadow-sm p-3" style="border-radius: 12px;">
            <div class="card-body">
                <h6 class="fw-bold mb-4" style="color: #2A3644;">Kategori Artikel</h6>
                <ul class="list-unstyled mb-0" style="font-size: 0.85rem;">
                    
                    @php $isAllActive = !request('kategori'); @endphp
                    <li class="d-flex justify-content-between align-items-center mb-2 p-2 rounded {{ $isAllActive ? 'bg-success bg-opacity-10' : '' }}">
                        <a href="{{ url('/') }}" class="text-decoration-none {{ $isAllActive ? 'text-success fw-bold' : 'text-secondary' }}">Semua Artikel</a>
                        <span class="badge rounded-pill {{ $isAllActive ? 'bg-success text-white' : 'bg-light text-secondary' }}">
                            {{ \App\Models\Artikel::count() }}
                        </span>
                    </li>

                    @foreach($kategori as $item)
                        @php $isActive = request('kategori') == $item->id; @endphp
                        <li class="d-flex justify-content-between align-items-center mb-2 p-2 rounded {{ $isActive ? 'bg-success bg-opacity-10' : '' }}">
                            <a href="{{ url('/?kategori=' . $item->id) }}" class="text-decoration-none {{ $isActive ? 'text-success fw-bold' : 'text-secondary' }}">
                                {{ $item->nama_kategori }}
                            </a>
                            <span class="badge rounded-pill {{ $isActive ? 'bg-success text-white' : 'bg-light text-secondary' }}">
                                {{ $item->artikel()->count() }}
                            </span>
                        </li>
                    @endforeach

                </ul>
            </div>
        </div>
    </div>
</div>
@endsection
