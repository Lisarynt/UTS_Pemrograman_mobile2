1. Bagaimana state management dengan Cubit membantu pengelolaan transaksi dengan logika diskon dinamis?
2. Menggunakan *Cubit* membuat pengelolaan transaksi jauh lebih terstruktur karena:Logika perhitungan diskon, subtotal, total akhir semuanya terjadi di dalam Cubit, bukan di widget.Ini membuat kode UI tetap bersih, sementara Cubit menangani hitung-hitungan rumit, Update otomatis setiap kali ada perubahan, Mengelola logika diskon yang dinamis

3. 2. Perbedaan antara Diskon Per Item dan Diskon Total Transaksi
   3. Diskon Per Item: Diskon ini berlaku pada masing-masing produk
   4. Diskon Total Transaksi: Diskon ini berlaku setelah semua item dijumlahkan

5. 3. Contoh penerapan nyata di aplikasi kasir:
   4. Spagetti 20.000, 2 barang,  diskon 10%
   5. kopi 5.000 1 barang diskon 20%
   6. Perhitungan: 20.000 × 2 + 5.000 × 1 = *45.000*

Diskon per item

Spagetti: 2.000 × 2 = 4.000
Kopi: 1.000 × 1 = 1.000
  Total = *5.000*

Total setelah diskon item = 45.000 − 5.000 = 40.000

Karena belum > 100.000 → tidak ada diskon total

4. Manfaat penggunaan widget Stack pada tampilan kategori menu di Flutter: Stack memungkinkan widget ditumpuk di atas widget lain (overlapping)
5. Manfaatnya pada tampilan kategori menu:Menempatkan label kategori di atas gambar, Lebih fleksibel untuk desain modern, Memudahkan layering (lapisan) UI

6. Stack(
  children: [
    Image(...),               
    Container(...),           
    Center(child: Text()),    
  ],
)

Penjelasan project:
Proyek aplikasi Order System (Kasir Warung Makan) ini dirancang untuk membantu proses pemesanan menu makanan dan minuman secara digital. Pengguna dapat melihat daftar menu lengkap beserta harga asli dan harga setelah diskon, lalu menambahkannya ke pesanan secara dinamis. Sistem ini juga menghitung total transaksi secara otomatis menggunakan OrderCubit, termasuk subtotal, total diskon dari tiap item, dan total akhir setelah diskon tambahan. Dengan perhitungan otomatis ini, aplikasi dapat meminimalkan kesalahan dalam penghitungan manual dan membantu proses transaksi lebih cepat, efisien, dan akurat.

Aplikasi ini juga menerapkan fitur kategori menggunakan Stack UI, di mana pengguna dapat memilih kategori Makanan atau Minuman dan aplikasi akan menampilkan daftar menu sesuai kategori terpilih. Setiap perubahan pada pesanan seperti menambah item, menghapus item, atau mengubah jumlah pembelian langsung diperbarui pada halaman ringkasan pesanan melalui state management BLoC/Cubit. Dengan struktur arsitektur yang rapi berbasis BLoC, aplikasi ini mudah dikembangkan lebih lanjut, misalnya menambahkan pencarian menu, pembayaran digital, atau koneksi ke basis data. Proyek ini menunjukkan pemahaman student terhadap Flutter UI, BLoC, dan logika bisnis dalam sebuah aplikasi kasir modern.


