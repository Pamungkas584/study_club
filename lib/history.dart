import 'package:flutter/material.dart';

class history
    extends
        StatelessWidget {
  const history({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Judul Halaman",
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Halo, ini halaman baru!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            ElevatedButton(
              onPressed: () {
                // Aksi tombol
                Navigator.pop(
                  context,
                ); // Kembali ke halaman sebelumnya
              },
              child: const Text(
                "Kembali",
              ),
            ),
          ],
        ),
      ),

      //navigasi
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
