# MyShop Mini - E-Commerce Mobile Application

Aplikasi E-Commerce mobile yang dibangun menggunakan Flutter dengan fitur lengkap seperti katalog produk, wishlist, keranjang belanja, dan profil pengguna.

## Fitur Utama

- **Halaman Beranda**: Menampilkan banner carousel dan daftar produk pilihan
- **Kategori Produk**: Filter produk berdasarkan kategori (Makanan, Minuman, Elektronik)
- **Detail Produk**: Informasi lengkap produk dengan rating dan review
- **Wishlist**: Simpan produk favorit untuk dibeli nanti
- **Keranjang Belanja**: Kelola produk yang akan dibeli dengan fitur select, quantity, dan delete
- **Profil Pengguna**: Informasi akun dan pengaturan
- **Responsive Design**: Mendukung berbagai ukuran layar (mobile, tablet, desktop)

## Teknologi yang Digunakan

- **Flutter SDK**: Framework utama untuk pengembangan aplikasi
- **Dart**: Bahasa pemrograman
- **Provider**: State management untuk mengelola data aplikasi
- **Material Design**: Komponen UI yang mengikuti Material Design guidelines

## Struktur Project

```
lib/
├── main.dart                          # Entry point aplikasi
├── models/
│   ├── product.dart                   # Model data produk
│   └── cart_item.dart                 # Model item keranjang
├── providers/
│   ├── cart_provider.dart             # State management untuk keranjang
│   └── wishlist_provider.dart         # State management untuk wishlist
├── pages/
│   ├── home_page.dart                 # Halaman beranda dengan bottom navigation
│   ├── detail_product_page.dart       # Halaman detail produk
│   ├── cart_page.dart                 # Halaman keranjang belanja
│   ├── wishlist_page.dart             # Halaman wishlist
│   ├── profile_page.dart              # Halaman profil pengguna
│   └── product_list_page.dart         # Halaman daftar produk per kategori
└── widgets/
    ├── banner_carousel.dart           # Widget banner slider otomatis
    ├── product_card.dart              # Widget card produk
    └── cart_item_card.dart            # Widget card item keranjang

assets/
└── images/                            # Folder gambar produk dan banner
```

---

## Widget yang Digunakan dalam Project

### 1. **Material & Structural Widgets**

#### **MaterialApp** (main.dart:21)
- **Fungsi**: Widget root aplikasi yang mengatur tema, routing, dan konfigurasi global aplikasi
- **Penggunaan**: Mendefinisikan tema warna (Charcoal & Gold), home page, dan title aplikasi

#### **Scaffold** (home_page.dart:38, cart_page.dart:11, dll)
- **Fungsi**: Menyediakan struktur dasar halaman dengan AppBar, Body, dan BottomNavigationBar
- **Penggunaan**: Digunakan di semua halaman sebagai kerangka utama layout

#### **SafeArea** (home_page.dart:211, cart_page.dart:190, dll)
- **Fungsi**: Memastikan konten tidak tertutup oleh notch, status bar, atau navigation bar
- **Penggunaan**: Membungkus konten untuk menghindari area sistem pada berbagai perangkat

#### **AppBar** (cart_page.dart:13, wishlist_page.dart:13)
- **Fungsi**: Bar di bagian atas halaman yang menampilkan judul dan action buttons
- **Penggunaan**: Menampilkan judul halaman seperti "Keranjang Belanja" dan "Wishlist Saya"

---

### 2. **Layout Widgets**

#### **Column** (home_page.dart:212, detail_product_page.dart:90)
- **Fungsi**: Menyusun children widgets secara vertikal dari atas ke bawah
- **Penggunaan**: Mengatur layout utama halaman, menumpuk header, content, dan footer

#### **Row** (home_page.dart:226, cart_item_card.dart:32)
- **Fungsi**: Menyusun children widgets secara horizontal dari kiri ke kanan
- **Penggunaan**: Menyusun elemen header (avatar, nama, ikon), tombol quantity, dll

#### **Expanded** (home_page.dart:248, cart_page.dart:133)
- **Fungsi**: Membuat child widget mengisi ruang yang tersedia di dalam Row/Column
- **Penggunaan**: Membuat text atau scrollview mengambil sisa ruang yang ada

#### **Container** (home_page.dart:215, product_card.dart:84)
- **Fungsi**: Widget serbaguna untuk styling, padding, margin, dan decoration
- **Penggunaan**: Memberikan background color, border radius, shadow, padding pada berbagai elemen

#### **Padding** (home_page.dart:387, detail_product_page.dart:117)
- **Fungsi**: Memberikan jarak/padding di sekitar child widget
- **Penggunaan**: Memberikan spacing pada konten agar tidak menempel di tepi layar

#### **SizedBox** (home_page.dart:247, cart_page.dart:34)
- **Fungsi**: Membuat box dengan ukuran tetap atau memberikan spacing
- **Penggunaan**: Memberikan jarak vertikal/horizontal antar widget

#### **Stack** (home_page.dart:270, product_card.dart:41)
- **Fungsi**: Menumpuk widgets di atas satu sama lain
- **Penggunaan**: Menampilkan badge notifikasi di atas ikon, atau tombol wishlist di atas gambar produk

#### **Positioned** (home_page.dart:280, product_card.dart:77)
- **Fungsi**: Memposisikan widget di dalam Stack dengan koordinat tertentu
- **Penggunaan**: Menempatkan badge notifikasi di pojok kanan atas ikon

#### **Center** (cart_page.dart:25, banner_carousel.dart:93)
- **Fungsi**: Menempatkan child widget di tengah
- **Penggunaan**: Menampilkan empty state dan banner carousel di tengah

---

### 3. **Scrolling Widgets**

#### **SingleChildScrollView** (home_page.dart:378, detail_product_page.dart:89)
- **Fungsi**: Membuat area yang bisa di-scroll untuk satu child widget
- **Penggunaan**: Membuat halaman bisa di-scroll ketika konten melebihi tinggi layar

#### **ListView.builder** (cart_page.dart:134)
- **Fungsi**: Membuat list yang di-render secara lazy (hanya item yang terlihat)
- **Penggunaan**: Menampilkan daftar item keranjang belanja secara efisien

#### **GridView.builder** (home_page.dart:446, wishlist_page.dart:70)
- **Fungsi**: Membuat grid layout yang di-render secara lazy
- **Penggunaan**: Menampilkan produk dalam bentuk grid 2 kolom (mobile) hingga 4 kolom (desktop)

#### **PageView.builder** (banner_carousel.dart:97)
- **Fungsi**: Membuat halaman yang bisa di-swipe horizontal
- **Penggunaan**: Membuat banner carousel yang bisa di-swipe dan auto-play

---

### 4. **Input & Interactive Widgets**

#### **TextField** (home_page.dart:350)
- **Fungsi**: Input field untuk user memasukkan text
- **Penggunaan**: Search bar untuk mencari produk

#### **GestureDetector** (home_page.dart:479, product_card.dart:21)
- **Fungsi**: Mendeteksi gesture seperti tap, long press, swipe
- **Penggunaan**: Membuat custom button (category chip), toggle wishlist, navigate ke detail

#### **IconButton** (home_page.dart:272, cart_item_card.dart:129)
- **Fungsi**: Button berbentuk ikon yang bisa di-tap
- **Penggunaan**: Tombol notifikasi, shopping cart, dan delete item

#### **ElevatedButton** (cart_page.dart:284, detail_product_page.dart:321)
- **Fungsi**: Button dengan elevasi/shadow yang mengikuti Material Design
- **Penggunaan**: Tombol "Lanjut ke Pembayaran" dan "Beli Sekarang"

#### **TextButton** (home_page.dart:418, cart_page.dart:91)
- **Fungsi**: Button text tanpa background yang bisa di-tap
- **Penggunaan**: Tombol "Lihat Semua" dan "Hapus"

#### **Checkbox** (cart_page.dart:74, cart_item_card.dart:35)
- **Fungsi**: Checkbox untuk select/unselect item
- **Penggunaan**: Select item keranjang untuk checkout atau delete

---

### 5. **Display Widgets**

#### **Text** (home_page.dart:252, product_card.dart:119)
- **Fungsi**: Menampilkan text dengan styling
- **Penggunaan**: Menampilkan nama user, judul, harga, deskripsi produk, dll

#### **Icon** (home_page.dart:239, cart_page.dart:29)
- **Fungsi**: Menampilkan ikon dari Material Icons
- **Penggunaan**: Ikon person, notification, shopping cart, favorite, dll

#### **Image.asset** (home_page.dart:232, product_card.dart:57)
- **Fungsi**: Menampilkan gambar dari asset lokal
- **Penggunaan**: Menampilkan foto profil, gambar produk, dan banner

#### **CircleAvatar** (home_page.dart:228)
- **Fungsi**: Membuat avatar berbentuk lingkaran
- **Penggunaan**: Menampilkan foto profil user di header

#### **Card** (product_card.dart:30, cart_item_card.dart:24)
- **Fungsi**: Container dengan elevasi dan corner radius (Material Design)
- **Penggunaan**: Membuat card untuk produk dan item keranjang

#### **Divider** (cart_page.dart:255)
- **Fungsi**: Garis horizontal pemisah
- **Penggunaan**: Memisahkan subtotal dengan total di ringkasan pesanan

---

### 6. **Navigation Widgets**

#### **BottomNavigationBar** (home_page.dart:60)
- **Fungsi**: Navigation bar di bagian bawah untuk berpindah halaman
- **Penggunaan**: Navigasi utama dengan 4 menu: Home, Wishlist, Keranjang, Profile

#### **BottomNavigationBarItem** (home_page.dart:76)
- **Fungsi**: Item menu di BottomNavigationBar
- **Penggunaan**: Mendefinisikan ikon dan label untuk setiap menu

#### **Navigator.push** (product_card.dart:23, home_page.dart:420)
- **Fungsi**: Navigasi ke halaman baru dengan menambahkannya ke stack
- **Penggunaan**: Pindah ke halaman detail produk atau daftar produk

#### **Navigator.pop** (detail_product_page.dart:39)
- **Fungsi**: Kembali ke halaman sebelumnya
- **Penggunaan**: Tombol back di halaman detail produk

---

### 7. **State Management Widgets**

#### **MultiProvider** (main.dart:16)
- **Fungsi**: Menyediakan multiple provider sekaligus ke widget tree
- **Penggunaan**: Register CartProvider dan WishlistProvider untuk seluruh aplikasi

#### **ChangeNotifierProvider** (main.dart:18)
- **Fungsi**: Provider yang mendengarkan perubahan dari ChangeNotifier
- **Penggunaan**: Menyediakan instance CartProvider dan WishlistProvider

#### **Consumer** (home_page.dart:86, cart_page.dart:22)
- **Fungsi**: Widget yang listen perubahan dari provider dan rebuild saat ada perubahan
- **Penggunaan**: Update badge count di navigation bar dan tampilan keranjang

#### **StatefulWidget** (home_page.dart:13, banner_carousel.dart:4)
- **Fungsi**: Widget yang memiliki mutable state dan bisa rebuild saat state berubah
- **Penggunaan**: HomePage untuk selected index, BannerCarousel untuk current page

#### **StatelessWidget** (product_card.dart:7, cart_item_card.dart:4)
- **Fungsi**: Widget yang tidak memiliki mutable state
- **Penggunaan**: Widget presentational yang hanya menampilkan data yang diterima

---

### 8. **Styling & Decoration Widgets**

#### **BoxDecoration** (home_page.dart:339, product_card.dart:86)
- **Fungsi**: Styling untuk Container (color, gradient, border, shadow, radius)
- **Penggunaan**: Memberikan background color, border radius, dan shadow pada container

#### **BorderRadius** (home_page.dart:341, product_card.dart:33)
- **Fungsi**: Membuat sudut melengkung pada container
- **Penggunaan**: Rounded corner pada card, button, dan container

#### **BoxShadow** (home_page.dart:342, cart_page.dart:64)
- **Fungsi**: Memberikan efek shadow pada container
- **Penggunaan**: Elevasi pada card, bottom sheet, dan header

#### **ClipRRect** (home_page.dart:231, product_card.dart:52)
- **Fungsi**: Clip child widget dengan rounded corner
- **Penggunaan**: Membuat gambar memiliki rounded corner

#### **ClipOval** (home_page.dart:231)
- **Fungsi**: Clip child widget menjadi bentuk oval/lingkaran
- **Penggunaan**: Membuat foto profil berbentuk lingkaran

---

### 9. **Responsive & Layout Helper Widgets**

#### **LayoutBuilder** (home_page.dart:441, detail_product_page.dart:94)
- **Fungsi**: Build child berdasarkan constraint parent
- **Penggunaan**: Membuat responsive layout yang berubah sesuai ukuran layar

#### **MediaQuery** (home_page.dart:191, banner_carousel.dart:50)
- **Fungsi**: Mendapatkan informasi tentang ukuran dan orientasi layar
- **Penggunaan**: Menentukan jumlah kolom grid dan ukuran banner berdasarkan lebar layar

#### **SliverGridDelegateWithFixedCrossAxisCount** (home_page.dart:450)
- **Fungsi**: Delegate untuk GridView dengan jumlah kolom tetap
- **Penggunaan**: Mengatur grid produk dengan 2-4 kolom tergantung ukuran layar

---

### 10. **Dialog & Overlay Widgets**

#### **AlertDialog** (cart_page.dart:95, detail_product_page.dart:332)
- **Fungsi**: Dialog popup untuk konfirmasi atau informasi
- **Penggunaan**: Konfirmasi hapus item, konfirmasi checkout

#### **SnackBar** (cart_page.dart:313, detail_product_page.dart:302)
- **Fungsi**: Notifikasi sementara di bagian bawah layar
- **Penggunaan**: Feedback saat menambah ke keranjang atau konfirmasi aksi

#### **showDialog** (cart_page.dart:93)
- **Fungsi**: Menampilkan dialog
- **Penggunaan**: Menampilkan AlertDialog untuk berbagai konfirmasi

---

### 11. **Animation Widgets**

#### **AnimatedContainer** (banner_carousel.dart:191)
- **Fungsi**: Container yang beranimasi saat propertinya berubah
- **Penggunaan**: Indikator carousel yang berubah ukuran dengan smooth animation

#### **Timer** (banner_carousel.dart:14)
- **Fungsi**: Menjalankan fungsi secara periodik
- **Penggunaan**: Auto-play carousel banner setiap 4 detik

#### **PageController** (banner_carousel.dart:13)
- **Fungsi**: Controller untuk PageView, mengatur halaman mana yang aktif
- **Penggunaan**: Mengontrol navigasi dan animasi antar banner

---

### 12. **Utility Widgets**

#### **FittedBox** (Tidak digunakan langsung, tapi BoxFit digunakan)
- **BoxFit.cover** (product_card.dart:59): Gambar memenuhi container dengan crop
- **BoxFit.contain** (detail_product_page.dart:105): Gambar masuk ke container tanpa crop

#### **Flexible** (Tidak digunakan, lebih sering pakai Expanded)
- Alternatif dari Expanded dengan flex lebih fleksibel

#### **Spacer** (cart_page.dart:89)
- **Fungsi**: Membuat space fleksibel yang mengisi ruang kosong
- **Penggunaan**: Mendorong widget ke kanan dalam Row

#### **Opacity** (Tidak digunakan langsung, tapi Colors.withOpacity digunakan)
- **withOpacity**: Membuat warna transparan untuk overlay dan shadow

---

### 13. **Custom Widgets (Buatan Sendiri)**

#### **BannerCarousel** (banner_carousel.dart:4)
- **Fungsi**: Widget custom untuk menampilkan banner carousel dengan auto-play
- **Fitur**: Auto-scroll setiap 4 detik, indikator halaman, responsive size

#### **ProductCard** (product_card.dart:7)
- **Fungsi**: Widget custom untuk menampilkan card produk
- **Fitur**: Gambar produk, nama, harga, tombol wishlist, navigasi ke detail

#### **CartItemCard** (cart_item_card.dart:4)
- **Fungsi**: Widget custom untuk item di keranjang
- **Fitur**: Checkbox, gambar, nama, harga, quantity control, tombol delete

---

### 14. **Form & Validation Widgets** (Potensi Pengembangan)

Belum diimplementasikan dalam project ini, tetapi bisa ditambahkan:
- **Form**: Wrapper untuk input fields dengan validation
- **TextFormField**: TextField dengan built-in validation
- **FormField**: Custom field dengan validation
- **Validator**: Fungsi validasi untuk email, password, dll

---

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2    # Ikon iOS style
  provider: ^6.0.5            # State management
```

---

## Instalasi

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code
- Emulator atau Physical Device

### Langkah Instalasi

1. Clone repository
```bash
git clone <repository-url>
cd myshopp_app
```

2. Install dependencies
```bash
flutter pub get
```

3. Jalankan aplikasi
```bash
flutter run
```

---

## Cara Menggunakan Aplikasi

1. **Beranda**: Lihat banner promosi dan daftar produk pilihan
2. **Filter Kategori**: Tap kategori (Makanan, Minuman, Elektronik) untuk filter produk
3. **Detail Produk**: Tap card produk untuk melihat detail lengkap
4. **Tambah ke Wishlist**: Tap ikon love di card atau detail produk
5. **Tambah ke Keranjang**: Di detail produk, atur quantity lalu tap ikon keranjang atau "Beli Sekarang"
6. **Kelola Keranjang**: Di halaman keranjang, select item, ubah quantity, atau hapus item
7. **Checkout**: Select item yang ingin dibeli, lalu tap "Lanjut ke Pembayaran"

---

## Struktur State Management

Aplikasi ini menggunakan **Provider** pattern untuk state management:

### CartProvider
- `addItem(Product)`: Tambah produk ke keranjang
- `removeItem(int index)`: Hapus item dari keranjang
- `increaseQuantity(int index)`: Tambah quantity item
- `decreaseQuantity(int index)`: Kurangi quantity item
- `toggleSelection(int index)`: Toggle checkbox item
- `selectAll(bool value)`: Select/unselect semua item
- `totalAmount`: Hitung total harga item yang dipilih
- `itemCount`: Jumlah item di keranjang
- `selectedItemCount`: Jumlah item yang dipilih

### WishlistProvider
- `toggleWishlist(Product)`: Tambah/hapus produk dari wishlist
- `isInWishlist(String id)`: Cek apakah produk ada di wishlist
- `itemCount`: Jumlah item di wishlist

---

## Responsive Design

Aplikasi ini mendukung berbagai ukuran layar:

- **Mobile (< 800px)**: Grid 2 kolom, banner 90% lebar
- **Tablet (800-1200px)**: Grid 3 kolom, banner 80% lebar
- **Desktop (> 1200px)**: Grid 4 kolom, banner 60% lebar

---

## Color Scheme

- **Primary Color (Charcoal)**: `#1F2937` - Header, button, navigation bar
- **Secondary Color (Gold Accent)**: `#D4AF37` - Harga, accent, highlight
- **Background**: `#FFFFFF` (Pure White)
- **Surface**: `#F9FAFB` (Light Gray)

---

## Fitur yang Bisa Dikembangkan

- [ ] Authentication (Login/Register)
- [ ] Payment Gateway Integration
- [ ] Order History
- [ ] Product Search dengan Filter Advanced
- [ ] Product Review & Rating System
- [ ] Push Notification
- [ ] Dark Mode
- [ ] Multi-language Support
- [ ] API Integration dengan Backend
- [ ] Image Caching & Optimization

---

## Kontribusi

Silakan buat Pull Request atau Issue jika menemukan bug atau ingin menambah fitur baru.

---

## License

Project ini dibuat untuk keperluan pembelajaran dan demonstrasi.

---

## Kontak

Untuk pertanyaan atau saran, silakan hubungi developer.

---

**Dibuat dengan Flutter - MyShop Mini**
