<?php

namespace App\Http\Controllers;

use App\Models\Artikel;
use App\Models\KategoriArtikel;
use Illuminate\Http\Request;

class PengunjungController extends Controller
{
    public function index(Request $request)
    {
        $kategoriId = $request->query('kategori');

        $query = Artikel::with(['penulis', 'kategori'])->orderBy('id', 'desc');

        if ($kategoriId) {
            $query->where('id_kategori', $kategoriId);
        }

        $artikel = $query->take(5)->get();
        $kategori = KategoriArtikel::all();

        return view('pengunjung.home', compact('artikel', 'kategori'));
    }

    public function show($id)
    {
        $artikel = Artikel::with(['penulis', 'kategori'])->findOrFail($id);

        $artikelTerkait = Artikel::where('id_kategori', $artikel->id_kategori)
            ->where('id', '!=', $id)
            ->take(5)
            ->get();

        return view('pengunjung.detail', compact('artikel', 'artikelTerkait'));
    }
}
