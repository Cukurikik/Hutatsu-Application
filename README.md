<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/brand/hutatsu-logo-for-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/brand/hutatsu-logo-for-light.png">
  <img src="assets/brand/hutatsu-logo-for-light.png" width="470" alt="Hutatsu" />
</picture>

### Hutatsu — anime, film, manga & light novel dalam satu aplikasi

**Hutatsu by Cukurikik (ANDIKA)** · Android · Android TV · iOS

</div>

Hutatsu adalah aplikasi Flutter untuk menonton anime dan film, membaca
manga dan light novel, melacak progres, dan menyinkronkan pustaka pribadi
antarperangkat. Nama repositorinya **Hutatsu-Application**; nama
aplikasinya **Hutatsu** (package Dart `hutatsu`, applicationId
`com.hutatsu.app`).

## Fitur

- **Streaming** — anime, film, dan serial dengan player bawaan
  (`packages/cukurikik_mpv`), subtitle, dan lanjut nonton dari progres
  terakhir.
- **Manga & light novel** — reader bawaan dengan progres baca, riwayat,
  dan unduhan untuk dibaca offline.
- **Extension/provider bawaan** — provider dan extractor yang ikut di
  dalam repo (`providers/`, `extractors/`), plus dukungan sumber
  eksternal lewat bridge in-repo (`packages/hutatsu_source_bridge`).
- **Login Supabase** — akun, sinkronisasi pustaka, progres, dan riwayat
  antarperangkat.
- **Android TV** — antarmuka khusus remote, bukan sekadar layar sentuh
  yang diperbesar.
- **Pustaka pribadi** — daftar tontonan/bacaan, jadwal rilis, statistik,
  backup, dan pengaturan tampilan.

## Desain

Antarmuka Hutatsu memakai design system **Sakura Glass**: gradasi
ungu muda ke pink sakura, permukaan kartu kaca, aksen vermilion/pink,
dan logo gerbang torii membentuk huruf H dengan tombol play putih.
Penempatan seluruhnya mengikuti struktur UI/UX yang sudah ada — hanya
token visual yang berubah. Aturan lengkapnya ada di
[`design.md`](design.md).

## Membangun dari sumber

Butuh Flutter dengan Dart SDK `^3.11.5` (lihat `environment.sdk` di
[`pubspec.yaml`](pubspec.yaml)) dan, untuk Android, JDK 17 serta Android
SDK.

```bash
git clone https://github.com/Cukurikik/Hutatsu-Application.git
cd Hutatsu-Application
flutter pub get
flutter run
```

Build rilis Android:

```bash
flutter build apk --release
```

Analisis dan test:

```bash
flutter analyze
flutter test
```

CI di [`.github/workflows/ci.yml`](.github/workflows/ci.yml) menjalankan
analyze dan test ter-shard pada setiap push dan pull request ke `main`.

## Struktur proyek

| Path | Isi |
|---|---|
| `lib/` | Kode aplikasi: `core/` (tema, DI, provider, backup) dan `features/` (home, detail, player, reader, auth, downloads, dll.) |
| `providers/` | Provider konten bawaan |
| `extractors/` | Extractor stream bawaan |
| `packages/` | Package in-repo: `hutatsu_source_bridge`, `cukurikik_mpv`, `hutatsu_ios_hls` |
| `android/`, `ios/`, `tvos/` | Runner platform |
| `design.md` | Design system Sakura Glass |
| `test/` | Test suite |

## Lisensi

Hutatsu dirilis di bawah lisensi GPL-3.0 — lihat [`LICENSE`](LICENSE),
[`NOTICE.md`](NOTICE.md), dan [`CLA.md`](CLA.md).

Copyright (C) 2026 ANDIKA (Cukurikik).
