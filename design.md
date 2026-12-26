# Hutatsu — Design System: Sakura Glass

Keputusan owner ANDIKA, 27 Des 2026: mock **C Sakura Glass** dipilih dari
empat arah UI (A Torii Cream, B Torii Dark, C Sakura Glass, D Neon Night).

Dokumen ini adalah sumber kebenaran visual Hutatsu. Ia mengubah **token
visual saja** — warna, gradasi, permukaan kaca, radius, bayangan — di atas
struktur UI/UX projek lama apa adanya.

## Aturan keras: struktur tidak berubah

- Penempatan seluruhnya mengikuti struktur UI/UX yang sudah ada: layout,
  urutan komponen, navigasi, nama layar, dan logika **tidak diubah**.
- Tidak ada layar, tab, tombol, atau komponen yang ditambah, dihapus,
  dipindah, atau diganti namanya karena design system ini.
- Perubahan visual hanya lewat token di `lib/core/theme/app_colors.dart`
  dan pemetaan tema di `lib/core/theme/app_theme.dart`. Layar fitur tidak
  diedit untuk gaya Sakura Glass.
- Logo tetap mark resmi owner: gerbang torii vermilion membentuk H dengan
  play putih. Mark lama (bulan sabit/katana) dilarang.
- Teks putih di atas artwork/poster/player tetap putih — itu di atas gambar
  dengan scrim gelap, bukan di atas permukaan tema.

## Palet Sakura Glass (persis)

| Token | Hex | Peran |
|---|---|---|
| `sakuraLavender` | `#E9E4F7` | Awal gradasi latar (ungu muda) |
| `sakuraPinkMist` | `#F7DCE8` | Tengah gradasi latar (pink sakura) |
| `sakuraBlush` | `#FBEFF3` | Akhir gradasi latar |
| `defaultBg` | `#F3EAF6` | Latar scaffold (titik tengah gradasi) |
| `defaultSurface` | `#FFFFFF` | Permukaan kaca kartu (dipakai dengan alpha) |
| `defaultSurface2` | `#F1E6F4` | Permukaan kaca tingkat dua / chip nonaktif |
| `glassFill` | `#FFFFFF` @ 55–72% | Isi kartu, search, navigasi bawah |
| `glassBorder` | `#FFFFFF` @ 65% | Tepi kaca |
| `hairline` | `#2B2A5E` @ 10% | Garis pemisah di atas permukaan terang |
| `textPrimary` | `#2B2A5E` | Teks utama (indigo tua) |
| `textSecondary` | `#5B5570` | Teks sekunder |
| `textTertiary` | `#8A8199` | Teks tersier / ikon nonaktif |
| `sakura` (`defaultAccent`) | `#E84A6F` | Aksen utama: chip aktif, CTA, indikator |
| `sakuraDeep` | `#C73A5B` | Aksen tekan / container aksen |
| `sakuraSoft` | `#F0627A` | Awal gradasi CTA |
| `vermilion` | `#E34234` | Logo torii dan aksen merek |
| `violet` | `#8B7FD4` | Aksen sekunder |
| `cream` | `#FFF7F9` | Teks/ikon di atas aksen |

Gradasi latar: `sakuraLavender → sakuraPinkMist → sakuraBlush`
(atas ke bawah). Gradasi CTA: `sakuraSoft → sakura`.

## Permukaan kaca (glassmorphism)

- Kartu, search bar, chip, dan navigasi bawah memakai `glassFill` di atas
  gradasi latar, tepi `glassBorder` 1px, tanpa elevation Material.
- Bayangan lembut satu-satunya: indigo `#2B2A5E` @ 8%, blur 24, offset
  (0, 8). Tidak ada bayangan keras.
- Radius: kartu 20, kartu poster 16, dialog/sheet 24, chip dan tombol
  999 (pill), navigasi bawah mengikuti bentuk existing-nya.
- Scrim di atas artwork tetap gelap (`#2B2A5E` pekat ke transparan) agar
  judul di atas poster/hero tetap terbaca.

## Pemetaan ke struktur existing (penempatan sama)

| Permukaan existing | Token Sakura Glass |
|---|---|
| Scaffold semua layar | `defaultBg` + gradasi latar |
| AppBar (transparan, judul kiri) | Teks `textPrimary`, ikon `textPrimary` |
| Search bar Home/Search | Kaca pill, ikon `sakura`, hint `textTertiary` |
| Chip kategori (Anime/Film/Manga/Novel, filter) | Nonaktif kaca `defaultSurface2`, aktif `sakura` teks `cream` |
| Hero / sorotan | Artwork apa adanya + scrim + CTA pill gradasi sakura |
| Shelf (Lanjut Nonton, Trending, dll.) | Judul `textPrimary`, "Lihat Semua" `sakuraDeep` |
| Kartu poster | Radius 16, badge progres kaca, judul `textPrimary`, meta `textSecondary` |
| Navigasi bawah / rail / mode bar | Kaca `glassFill`, indikator `sakura` @ 22%, label aktif `sakuraDeep`, nonaktif `textTertiary` |
| Tombol filled | `sakura`, teks `cream`, pill |
| Tombol outlined/text | Tepi/teks `sakura` |
| Input | Isi kaca, fokus tepi `sakura` 1.6px |
| Dialog, sheet, popup menu, snackbar | Permukaan kaca/`defaultSurface`, radius 24/20 |
| Switch, checkbox, radio, slider, progress | Aktif `sakura`, nonaktif `defaultSurface2` |
| Player, reader, TV | Struktur dan kontrol sama; chrome mengikuti token, teks di atas video/artwork tetap putih |

Layar yang tercakup pemetaan ini adalah seluruh layar existing
(home, search, detail, player, reader, sources, downloads, history,
schedule, profiles, settings, auth, shell/TV) — semuanya lewat tema
pusat, tanpa edit per layar.

## Mode gelap yang sudah ada

AMOLED, Material You, dan background kustom adalah override pengguna yang
sudah ada di `ThemeController` dan tidak dihapus oleh design system ini.
Sakura Glass adalah tampilan bawaan (default) instalasi bersih. Override
gelap tetap menjadi pilihan pengguna di Pengaturan Tampilan.

## Larangan

- Mengubah layout, urutan, atau nama komponen demi mock.
- Menambah warna di luar palet di atas di layar fitur.
- Mengganti logo torii atau memakai mark lama.
- Mengklaim tampilan selesai tanpa bukti perangkat: suite hijau bukan
  bukti visual; verifikasi akhir di HP owner.
