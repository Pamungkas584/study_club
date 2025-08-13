import 'package:flutter/material.dart';
import 'global_var.dart' as global;

void
main() {
  runApp(
    const MyApp(),
  );
}

class MyApp
    extends
        StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(
            255,
            63,
            198,
            239,
          ),
        ),
      ),
      home: const Profileedit(
        title: 'Edit Profile',
      ),
    );
  }
}

class Profileedit
    extends
        StatefulWidget {
  const Profileedit({
    super.key,
    required this.title,
  });
  final String title;

  @override
  State<
    Profileedit
  >
  createState() => _MyHomePageState();
}

class _MyHomePageState
    extends
        State<
          Profileedit
        > {
  final TextEditingController nameController = TextEditingController(
    text: global.name,
  );
  final TextEditingController phoneController = TextEditingController(
    text: global.phone,
  );

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  Future<
    void
  >
  saveSuccess() async {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      const SnackBar(
        content: Text(
          "Perubahan berhasil disimpan!",
        ),
        duration: Duration(
          seconds: 3,
        ),
      ),
    );
    global.name = nameController.text;
    global.phone = phoneController.text;
    Navigator.pop(
      context,
    );
    Navigator.pushNamed(
      context,
      '/profile',
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(
          context,
        ).colorScheme.inversePrimary,
        title: Text(
          widget.title,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          20,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const Text(
                    "Profile",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(
                      1,
                    ),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color.fromARGB(
                          255,
                          63,
                          198,
                          239,
                        ),
                        width: 3,
                      ),
                    ),
                    child: Stack(
                      children: [
                        const CircleAvatar(
                          backgroundImage: AssetImage(
                            "assets/image/image.png",
                          ),
                          radius: 70,
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(
                              6,
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                ],
              ),
            ),
            const Text(
              "Name",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            TextField(
              controller: nameController,
            ),
            const SizedBox(
              height: 30,
            ),
            const Text(
              "Phone",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            TextField(
              controller: phoneController,
            ),
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(
                    255,
                    63,
                    198,
                    239,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                ),
                onPressed: saveSuccess,
                child: const Text(
                  'Save',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
