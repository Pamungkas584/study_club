import 'package:flutter/material.dart';
import 'edit_profile.dart';
import 'global_var.dart';
import 'profile.dart';
import 'detail.dart';

class Home
    extends
        StatefulWidget {
  const Home({
    super.key,
  });

  @override
  State<
    Home
  >
  createState() => _MyHome();
}

class _MyHome
    extends
        State<
          Home
        > {
  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(
          context,
        ).colorScheme.inversePrimary,
        title: const Text(
          "Home",
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(
          25,
        ),
        children: [
          const Text(
            'Rekomendasi',
            style: TextStyle(
              fontFamily: 'Google Sans',
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.6,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children:
                <
                  Widget
                >[
                  ListItem(
                    context: context,
                    nama: "Sepatu Hitam",
                    harga: "Rp257.000",
                    Gambar: "https://th.bing.com/th/id/OIP.86AMSYxA1FPEaARCMjlAzAHaHa?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3",
                    detail: "Sepatu Hitam Kasual – Nyaman & Stylish untuk Segala Aktivitas Sepatu hitam ini dirancang untuk memberikan kenyamanan maksimal sekaligus tampilan yang elegan. Terbuat dari bahan berkualitas tinggi yang awet dan mudah dibersihkan, sepatu ini cocok digunakan untuk kegiatan sehari-hari, bekerja, hingga acara santai. Sol anti-slip memastikan langkah tetap aman di berbagai permukaan, sementara desain minimalis membuatnya mudah dipadukan dengan berbagai gaya busana.",
                  ),
                  ListItem(
                    context: context,
                    nama: "Sketch Book",
                    harga: "Rp45.000",
                    Gambar: "https://m.media-amazon.com/images/I/91KLyuUYubL.jpg",
                    detail: "Sketch book ini dirancang khusus untuk para seniman, ilustrator, dan siapa pun yang gemar menggambar atau mencatat ide. Menggunakan kertas tebal berkualitas yang tahan gores dan tidak tembus tinta, sketch book ini cocok untuk berbagai media seperti pensil, spidol, atau cat air ringan. Dengan jilid yang rapi dan sampul kokoh, sketch book ini mudah dibawa ke mana saja, menjadikannya pilihan ideal untuk menuangkan inspirasi kapan pun dan di mana pun.",
                  ),
                  ListItem(
                    context: context,
                    nama: "Penghapus",
                    harga: "Rp6.000",
                    Gambar: "https://down-id.img.susercontent.com/file/c7524281d39d205171948749891648cd",
                    detail: "Penghapus ini dibuat dari material berkualitas tinggi yang mampu menghapus coretan pensil dengan bersih tanpa meninggalkan noda atau merusak permukaan kertas. Ukurannya pas di genggaman, ringan, dan nyaman digunakan, membuatnya ideal untuk pelajar, mahasiswa, hingga profesional. Desainnya yang sederhana namun elegan menjadikannya perlengkapan tulis wajib di meja kerja atau kotak pensil Anda.",
                  ),
                  ListItem(
                    context: context,
                    nama: "Keyboard RGB",
                    harga: "Rp200.000",
                    Gambar: "https://tse2.mm.bing.net/th/id/OIP.UF0UltE47pg95dfgUO63BwHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
                    detail: "Keyboard ini dirancang untuk memberikan kenyamanan maksimal saat mengetik, baik untuk bekerja, bermain game, maupun belajar. Dengan tombol responsif dan tata letak ergonomis, Anda dapat mengetik lebih cepat dan akurat. Terbuat dari material berkualitas tinggi yang tahan lama, keyboard ini juga dilengkapi desain elegan yang cocok untuk segala jenis setup meja.",
                  ),
                  ListItem(
                    context: context,
                    nama: "Pensil 2B",
                    harga: "Rp2000",
                    Gambar: "https://cf.shopee.co.id/file/2b74f487a5e534c6b232b524d17300b0",
                    detail: "Pensil ini dibuat dari kayu berkualitas tinggi dengan isi grafit yang menghasilkan goresan halus dan konsisten. Cocok digunakan untuk menulis, menggambar, maupun membuat sketsa. Desainnya ringan dan nyaman digenggam, sehingga dapat digunakan dalam waktu lama tanpa membuat tangan cepat lelah. Ideal untuk pelajar, mahasiswa, hingga profesional kreat",
                  ),
                  ListItem(
                    context: context,
                    nama: "Mouse Gaming wired",
                    harga: "Rp200.000",
                    Gambar: "https://ae01.alicdn.com/kf/HTB1Sa3aa0jvK1RjSspiq6AEqXXaJ/Optical-4000DPI-Gaming-Mouse-Wired-RGB-LED-Backlit-Optical-Usb-Ergonomic-Mice-Gaming-Mouse-PC-Laptop.jpg",
                    detail: "Mouse gaming ini dirancang khusus untuk memberikan kecepatan, presisi, dan kenyamanan dalam bermain. Dilengkapi dengan sensor beresolusi tinggi yang responsif terhadap setiap gerakan, serta pencahayaan RGB yang dapat disesuaikan untuk menambah kesan keren di meja gaming Anda. Bentuk ergonomisnya memastikan kenyamanan meski digunakan dalam sesi permainan yang panjang.",
                  ),
                ],
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.history,
            ),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: 'Profile',
          ),
        ],
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.white,
        currentIndex: 0,
        onTap:
            (
              index,
            ) {
              if (index ==
                  0) {
                Navigator.popAndPushNamed(
                  context,
                  '/',
                );
                if (index ==
                    1) {
                  Navigator.popAndPushNamed(
                    context,
                    '/history',
                  );
                }
              }
              if (index ==
                  2) {
                Navigator.popAndPushNamed(
                  context,
                  '/profile',
                );
              }
            },
      ),
    );
  }
}

Widget
ListItem({
  required String nama,
  required String harga,
  required String Gambar,
  required String detail,
  required BuildContext context,
}) {
  return Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
        8,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(
                8,
              ),
            ),
            child: Image.network(
              Gambar,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(
            8.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                nama,
                style: const TextStyle(
                  fontSize: 15,
                ),
              ),
              Text(
                harga,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(
                    255,
                    2,
                    132,
                    146,
                  ),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (
                            _,
                          ) => detailProduk(
                            nama: nama,
                            harga: harga,
                            Gambar: Gambar,
                            detail: detail,
                          ),
                    ),
                  );
                },
                child: const Text(
                  "Detail",
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
