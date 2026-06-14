<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Blog Kami')</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f6f9;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            color: #333;
        }
        .navbar-custom {
            background-color: #2A3644;
            padding-top: 1rem;
            padding-bottom: 1rem;
        }
        .navbar-custom .navbar-brand-title {
            font-weight: 700;
            color: #ffffff;
            font-size: 1.25rem;
            line-height: 1.2;
        }
        .navbar-custom .navbar-brand-sub {
            color: #a0aab5;
            font-size: 0.75rem;
            font-weight: 400;
        }
        .navbar-custom .nav-link {
            color: #e2e8f0;
            font-size: 0.85rem;
            font-weight: 500;
            transition: color 0.2s;
        }
        .navbar-custom .nav-link:hover {
            color: #ffffff;
        }
        .footer-custom {
            background-color: #2A3644;
            color: #a0aab5;
            font-size: 0.8rem;
            padding: 1.5rem 0;
            margin-top: 4rem;
        }
        .btn-success-custom {
            background-color: #198754;
            border-color: #198754;
            color: white;
            transition: background-color 0.2s;
        }
        .btn-success-custom:hover {
            background-color: #157347;
            border-color: #146c43;
            color: white;
        }
        .badge-category {
            background-color: #e8f0fe;
            color: #1a73e8;
            font-weight: 600;
            padding: 0.4em 0.8em;
        }
        .avatar-circle {
            width: 32px;
            height: 32px;
            background-color: #1a73e8;
            color: white;
            font-size: 0.8rem;
            font-weight: bold;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-custom sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex flex-column text-decoration-none" href="{{ url('/') }}">
                <span class="navbar-brand-title">Blog Kami</span>
                <span class="navbar-brand-sub">Artikel terbaru seputar teknologi dan pemrograman</span>
            </a>
            <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon" style="filter: invert(1);"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto gap-2">
                    <li class="nav-item">
                        <a class="nav-link" href="{{ url('/') }}">Beranda</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Artikel</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Kategori</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Tentang</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <main class="container my-5">
        @yield('content')
    </main>

    <footer class="footer-custom text-center">
        <div class="container">
            <p class="mb-0">&copy; {{ date('Y') }} Blog Kami. Seluruh hak cipta dilindungi.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
