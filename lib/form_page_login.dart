import 'package:flutter/material.dart';
import 'form_page_register.dart';


// ==========================================================
// HALAMAN LOGIN
// ==========================================================

// StatefulWidget karena ada Checkbox dan password yang berubah
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

// State dari halaman Login
class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil input TextField
  final TextEditingController usernameController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  // State Checkbox
  bool ingatSaya = false;

  // State untuk melihat password
  bool lihatPassword = false;

  @override
  Widget build(BuildContext context) {
    // Scaffold sebagai kerangka halaman
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
      ),

      // Agar halaman bisa di scroll
      body: SingleChildScrollView(
        // Memberi jarak dari pinggir layar
        child: Padding(
          padding: const EdgeInsets.all(24),

          // Column untuk menyusun widget ke bawah
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),

              // Icon Login
              const Icon(
                Icons.lock_outline,
                size: 80,
                color: Colors.green,
              ),

              const SizedBox(height: 15),

              // Text Judul
              const Text(
                'Selamat Datang',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Silakan login untuk melanjutkan',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 35),

              // TextField Username
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // TextField Password
              TextField(
                controller: passwordController,

                // Password disembunyikan
                obscureText: !lihatPassword,

                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),

                  // IconButton untuk melihat password
                  suffixIcon: IconButton(
                    icon: Icon(
                      lihatPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        lihatPassword = !lihatPassword;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Row untuk Checkbox
              Row(
                children: [
                  Checkbox(
                    value: ingatSaya,
                    onChanged: (value) {
                      setState(() {
                        ingatSaya = value!;
                      });
                    },
                  ),

                  const Text('Ingat saya'),
                ],
              ),

              const SizedBox(height: 15),

              // Tombol Login
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Validasi input
                    if (usernameController.text.isEmpty ||
                        passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Username dan Password harus diisi!',
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Selamat datang ${usernameController.text}',
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'LOGIN',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Row untuk pindah ke Register
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Belum punya akun?'),

                  // TextButton
                  TextButton(
                    onPressed: () {
                      // Pindah ke halaman Register
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text('Daftar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
