@extends('layouts.public')

@section('title', $artikel->judul)

@section('content')
<!-- Breadcrumb -->
<div class="mb-4" style="font-size: 0.85rem;">
    <a href="{{ url('/') }}" class="text-success text-decoration-none">Beranda</a> 
    <span class="text-secondary mx-2">/</span> 
    <a href="{{ url('/?kategori=' . ($artikel->id_kategori ?? '')) }}" class="text-success text-decoration-none">{{ $artikel->kategori->nama_kategori ?? 'Umum' }}</a> 
    <span class="text-secondary mx-2">/</span> 
    <span class="text-secondary">{{ $artikel->judul }}</span>
</div>

<div class="row gx-5">
    <!-- Left Column: Article Detail -->
    <div class="col-lg-8">
        <div class="card border-0 bg-transparent mb-5">
            @if($artikel->gambar)
                <img src="{{ asset('storage/gambar/' . $artikel->gambar) }}" class="card-img-top mb-4" alt="{{ $artikel->judul }}" style="height: 400px; object-fit: cover; border-radius: 12px;">
            @endif
            
            <div class="card-body p-0">
                <span class="badge badge-category rounded-pill mb-4">
                    {{ $artikel->kategori->nama_kategori ?? 'Umum' }}
                </span>
                
                <h2 class="card-title fw-bold mb-4" style="color: #2A3644; font-size: 2rem; line-height: 1.3;">{{ $artikel->judul }}</h2>
                
                <div class="d-flex align-items-center mb-5 pb-4 border-bottom">
                    <div class="avatar-circle me-3" style="width: 40px; height: 40px; font-size: 1rem;">
                        {{ strtoupper(substr($artikel->penulis->nama_depan ?? 'A', 0, 1)) }}
                    </div>
                    <div class="text-secondary" style="font-size: 0.85rem;">
                        <div class="fw-bold text-dark mb-1">{{ $artikel->penulis->nama_depan ?? 'Anonim' }} {{ $artikel->penulis->nama_belakang ?? '' }}</div>
                        <div>{{ $artikel->hari_tanggal }}</div>
                    </div>
                </div>
                
                <div class="card-text text-secondary" style="line-height: 1.8; font-size: 1rem; color: #4a5568 !important;">
                    {!! nl2br(e($artikel->isi)) !!}
                </div>
            </div>
        </div>
    </div>

    <!-- Right Column: Related Articles -->
    <div class="col-lg-4">
        <div class="card border-0 shadow-sm p-3" style="border-radius: 12px;">
            <div class="card-body">
                <h6 class="fw-bold mb-4" style="color: #2A3644;">Artikel Terkait</h6>
                <div class="list-group list-group-flush">
                    @forelse($artikelTerkait as $item)
                        <a href="{{ route('pengunjung.detail', $item->id) }}" class="list-group-item list-group-item-action border-0 px-0 py-3 text-decoration-none d-flex align-items-center">
                            @if($item->gambar)
                                <img src="{{ asset('storage/gambar/' . $item->gambar) }}" class="rounded" style="width: 70px; height: 50px; object-fit: cover;" alt="{{ $item->judul }}">
                            @else
                                <div class="rounded bg-light" style="width: 70px; height: 50px;"></div>
                            @endif
                            <div class="ms-3">
                                <h6 class="mb-1 text-dark fw-bold" style="font-size: 0.8rem; line-height: 1.4;">{{ Str::limit($item->judul, 50) }}</h6>
                                <small class="text-secondary" style="font-size: 0.7rem;">{{ $item->hari_tanggal }}</small>
                            </div>
                        </a>
                    @empty
                        <div class="text-muted small">Tidak ada artikel terkait.</div>
                    @endforelse
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
