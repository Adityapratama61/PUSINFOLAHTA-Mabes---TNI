# Sistem Informasi Digitalisasi Perpindahan Personel TNI

## 📌 Deskripsi Proyek
Proyek ini merupakan **tugas magang** yang dikembangkan selama pelaksanaan magang di  
**PUSINFOLAHTA Mabes TNI**.

Aplikasi ini berupa **website sistem informasi** yang bertujuan untuk **mendigitalisasi proses pendataan dan perpindahan personel**, yang sebelumnya masih dilakukan secara manual. Dengan sistem ini, pengelolaan data personel menjadi lebih **terstruktur, efisien, aman, dan terintegrasi**.

---

## 🎯 Tujuan Pengembangan
- Mendigitalisasi data personel TNI
- Mempermudah proses input dan pengelolaan data personel
- Mengintegrasikan data personel dengan sistem login berbasis role
- Mengurangi kesalahan input data dan duplikasi data
- Mendukung transformasi digital di lingkungan PUSINFOLAHTA Mabes TNI

---

## ⚙️ Fitur Utama
- Upload dan import data personel melalui file **Excel**
- Penyimpanan data ke database terstruktur
- Otomatis membuat akun login untuk setiap personel
- Sistem autentikasi dan otorisasi berbasis **role**
  - Admin
  - User (Personel)
- Manajemen data personel
- Riwayat/log aktivitas sistem
- Validasi data untuk mencegah duplikasi

---

## 🧩 Alur Sistem
1. Admin mengunggah data personel melalui file Excel
2. Data tersimpan ke tabel `main_data`
3. Sistem secara otomatis:
   - Mengisi data ke tabel `personel`
   - Membuat akun login di tabel `users`
4. Personel dapat login menggunakan **NRP**
5. Admin dapat mengelola dan memantau data personel

---

## 🗃️ Struktur Database (Ringkas)
- **main_data** → Data master hasil import Excel
- **personel** → Data profil personel aktif
- **users** → Data akun login dan role
- **history_log** → Log aktivitas sistem

---

## 🛠️ Teknologi yang Digunakan
- **PHP Native**
- **MySQL / MariaDB**
- **PhpSpreadsheet** (Import Excel)
- **HTML, CSS, JavaScript**
- **Bootstrap** (UI)
- **Laragon / XAMPP** (Local Server)

---
📝 Catatan

Proyek ini dikembangkan sebagai media pembelajaran dan implementasi nyata selama kegiatan magang, serta diharapkan dapat menjadi dasar pengembangan sistem yang lebih besar di masa depan.

👤 Pengembang

Aditya Pratama
Mahasiswa Teknologi Informasi
Peserta Magang – PUSINFOLAHTA Mabes TNI

📄 Lisensi

Proyek ini dikembangkan untuk keperluan pendidikan dan internal.
Penggunaan lebih lanjut menyesuaikan kebijakan instansi terkait.
![login_page](https://github.com/user-attachments/assets/00e16366-7dc5-4da9-bf3f-fa8187a0a7f7)
![user_page](https://github.com/user-attachments/assets/28e4e057-b544-4673-a651-5e0a276bdbe9)
![admin_page](https://github.com/user-attachments/assets/21f91d26-1ebd-4e78-8ac0-b4d4a9c82337)



