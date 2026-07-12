**1. Widget input di StatefulWidget**
Karena input butuh menyimpan state yang berubah-ubah (nilai ketikan), dan hanya StatefulWidget punya `setState()` untuk update UI.

**2. JSON**
JavaScript Object Notation — format pertukaran data ringan antara aplikasi dan server.

**3. CircularProgressIndicator() di FutureBuilder**
Indikator loading saat data asinkron masih diproses.

**4. Penyimpanan konfigurasi sederhana**
SharedPreferences — cocok untuk data key-value kecil (boolean, string).

**5. sqflite vs SharedPreferences**
sqflite mendukung data terstruktur/relasional dan query kompleks, SharedPreferences tidak.

**6. Peran scheduling**
Mengatur urutan & waktu eksekusi tugas agar aplikasi tetap responsif dan efisien.

**7. Splash Screen tidak di routes**
Karena diset via `home`, bukan `routes`, karena hanya tampil sekali di awal sebelum navigasi ke halaman lain.

**8. Deployment**
Tahap merilis/mempublikasikan aplikasi ke store (Play Store/App Store).

**9. Proses Asynchronous**
Proses yang tidak menunggu operasi sebelumnya selesai, agar UI tidak freeze saat menunggu (misal network/file).

**10. SQLite**
Database relasional ringan tersimpan dalam satu file lokal, mendukung SQL standar untuk data terstruktur.