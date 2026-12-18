# MyGram API

Proyek kelas Kominfo untuk membuat API jejaring sosial dengan Go, Gin, PostgreSQL, dan JWT. Dokumentasi interaktif berisi 15 operasi untuk pengguna, foto, komentar dan media sosial.

![Referensi API](docs/desktop.png)

[Tampilan ponsel](docs/mobile.png) · [Skema Swagger](docs/swagger.json)

## Demo lokal di macOS

Siapkan Go, OpenSSL dan PostgreSQL 17 di PATH. Jalankan dari folder proyek.

```sh
bash scripts/demo.sh
```

Buka [referensi lokal](http://127.0.0.1:8588/) atau [Swagger UI](http://127.0.0.1:8588/swagger/index.html). Skrip membangun binary di folder sementara privat, membuat kunci JWT acak dan memakai socket PostgreSQL tanpa akses jaringan. Pesan tentang .env yang tidak ditemukan wajar saat memakai skrip ini.

1. Coba GET /photos tanpa token untuk melihat respons 401.
2. Daftar melalui POST /users/register dengan username, age di atas 18, email fiktif dan password sekali pakai.
3. Masuk melalui POST /users/login. Salin token ke Authorize dengan awalan `Bearer ` termasuk spasi.
4. Kirim title, caption dan photo_url melalui POST /photos. Periksa hasil dengan GET /photos.

Ctrl+C menghentikan demo. Setiap eksekusi memakai database baru dan meninggalkan folder sementara yang dicetak saat mulai. Jangan gunakan data pribadi. Pengujian fungsi mencakup login dan foto. Komentar dan media sosial hanya diperiksa di dokumentasi.

## Author

Muhammad Rizky Yusfian Yusuf ([@rizkyyusfian](https://github.com/rizkyyusfian)). [MIT](LICENSE) covers original contributions only. Third-party assets, datasets and dependencies retain their own terms.
