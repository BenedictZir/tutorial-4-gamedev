# TUTORIAL 4

Untuk level baru (level_2.tscn), prosesnya mirip seperti pembuatan level 1
Menggunakan tileset yang sama dan tilemap untuk membuat environment dan memakai collision area yang sudah dibuat di level 1 untuk kondisi menang dan kalah. 
Untuk tambahan di level 2 saya membuat obstacle baru yaitu tikus dengan ridigbody(karena lucu ketika tikusnya bisa jatuh dari atas) yang akan bergerak ke satu arah yang dapat membunuh player yang menyentuhnya.
Untuk spawnernya saya membuat spawner baru khusus untuk tikus, mekanisme spawnnya sama dengan spawner ikan, hanya saja posisinya cuma di satu point.

# TUTORIAL 6
Pada tutorial ini saya membuat scene main_menu.tscn yang berisi judul game, gambar karakter serta dua buah tombol.
scene main menu dibuat dengan menggunakan node-node container agar rapi. tombol pertama jika ditekan akan membuat player berpindah scene ke level 1, sedangkan tombol kedua akan memindahkan player ke scene level select.

Scene level select (level_select.tscn) berisi label bertuliskan "LEVEL SELECT" dan dua tombol yang akan memindahkan player ke level yang dipilih.

Lalu pada tutorial ini saya menambahkan UI di setiap level dengan CanvasLayer (agar selalu muncul di screen dan di paling depan) yang berisi label life counter yang menampilkan jumlah nyawa saat ini dari global variable dari Autoload global.gd.
Saya juga menambahkan sebuah Label bernama LevelLabel yang menunjukkan level saat ini

Saya juga merubah logika mouse.gd dan falling_fish.gd untuk mengikuti area trigger, yaitu tidak langsung membuat player kalah ketika bersentuhan, tetapi mengurangi darah sampai 0 baru pindah ke scene Game Over.

Scene game_over.tscn saya buat dengan Colorrect untuk background, sebuah label bertuliskan "GAME OVER!" dan sebuah tombol untuk kembali ke main_menu.tscn

Yang terakhir, saya menambahkan sebuah scene Autoload bernama SceneManager untuk transisi simple yang smooth.
Saya membuatnya dengan colorrect dan memberi animasi simple dengan memainkan modulate colorrectnya. 
Saya mengganti semua get_tree.change_scene_to_file() di semua script menjadi SceneManager.change_scene() agar semua perpindahan scene menjadi smooth.

# TUTORIAL 8
Q: Bagaimana menurut kamu? Apakah updated movement system beserta partikel lari meningkatkan kualitas game? Tulis opinimu di dalam berkas README.md di root repositori pengerjaan tutorial 8.
A: Menurut saya adanya particle ketika lari membuat gamenya terasa lebih polished, player juga sekarang tau kapan mereka sudah berada di max speednya. Kemudian untuk movement yang sekarang ada acceleration dan deceleration memang bagus karna movemnet jadi terasak tidak kaku, namun terkadang bisa jadi buruk karna acceleration/deceleration bisa menyebabkan movement jadi terasa licin. 

Untuk balancing, karna spawner ini merupakan spawner yang saya buat sendiri (saya melanjutkan tutorial 4 dan 6, bukan dari template tutorial 8), spawnernya saya sudah buat bisa dilewati tidak seperti yang di template sehingga saya tidak merubah spawn intervalnya.
Lalu untuk balancing selanjutnya, saya merasa falling fish terlalu cepat dan membuat levelnya susah karena spawn position nya juga random. sehingga saya menurunkan gravity scale dari falling fish menjadi 0.5 agar speed dia jatuh itu lebih lamban.

Kemudian agar lebih polish lagi, saya menambahkan particle pada ikan yang menjadi seperti trail ketika dia jatuh.
