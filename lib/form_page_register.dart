import 'package:flutter/material.dart';
import 'form_page_login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

// State halaman Register
class _RegisterPageState extends State<RegisterPage> {
  // Controller TextField
    final TextEditingController namaController =
      TextEditingController();

    final TextEditingController emailController =
      TextEditingController();

    final TextEditingController passwordController =
      TextEditingController();

    final TextEditingController alamatController =
    TextEditingController();

  // State Dropdown
  String kelas = 'XII RPL 1';

  // State Radio
  String jenisKelamin = 'Laki-Laki';

  // State Checkbox
  bool setuju = false;

  // State Switch
  bool notifikasi = true;

  // State Slider
  double umur = 17;

  // State untuk melihat password
  bool lihatPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrasi'),
        centerTitle: true,
      ),

      // FloatingActionButton
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.login),
        onPressed: () {
          // Kembali ke halaman sebelumnya
          Navigator.pop(context);
        },
      ),

      // SingleChildScrollView
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          // Column untuk menyusun form
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bagian judul
              const Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.app_registration,
                      size: 70,
                      color: Colors.green,
                    ),

                    SizedBox(height: 10),

                    Text(
                      'Buat Akun Baru',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      'Lengkapi data di bawah ini',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // TextField Nama
              TextField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Lengkap',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 18),

              // TextField Email
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 18),

              // TextField Password
              TextField(
                controller: passwordController,
                obscureText: !lihatPassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),

                  // IconButton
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

              const SizedBox(height: 25),

              // Label Dropdown
              const Text(
                'Pilih Kelas',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // DropdownButtonFormField
              DropdownButtonFormField<String>(
                value: kelas,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'XII RPL 1',
                    child: Text('XII RPL 1'),
                  ),
                  DropdownMenuItem(
                    value: 'XII RPL 2',
                    child: Text('XII RPL 2'),
                  ),
                  DropdownMenuItem(
                    value: 'XII RPL 3',
                    child: Text('XII RPL 3'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    kelas = value!;
                  });
                },
              ),

              const SizedBox(height: 25),

              // Label Radio
              const Text(
                'Jenis Kelamin',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // RadioButton
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Laki-Laki'),
                      value: 'Laki-Laki',
                      groupValue: jenisKelamin,
                      onChanged: (value) {
                        setState(() {
                          jenisKelamin = value!;
                        });
                      },
                    ),
                  ),

                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Perempuan'),
                      value: 'Perempuan',
                      groupValue: jenisKelamin,
                      onChanged: (value) {
                        setState(() {
                          jenisKelamin = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Text nilai Slider
              Text(
                'Umur: ${umur.round()} Tahun',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Slider Umur
              Slider(
                min: 15,
                max: 25,
                divisions: 10,
                value: umur,
                label: umur.round().toString(),
                onChanged: (value) {
                  setState(() {
                    umur = value;
                  });
                },
              ),

              // Alamat

              const SizedBox(height: 18),

                // TextField Alamat
                TextField(
                controller: alamatController,
                maxLines: 4,
                keyboardType: TextInputType.multiline,
                decoration: const InputDecoration(
                    labelText: 'Alamat',
                    hintText: 'Masukkan alamat lengkap',
                    prefixIcon: Icon(Icons.location_on),
                    border: OutlineInputBorder(),

                    // Agar icon berada di atas
                    alignLabelWithHint: true,
                ),
                ),
              

              const SizedBox(height: 10),

              // Row untuk Switch
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Aktifkan Notifikasi',
                    style: TextStyle(fontSize: 16),
                  ),

                  // Switch
                  Switch(
                    value: notifikasi,
                    onChanged: (value) {
                      setState(() {
                        notifikasi = value;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Row untuk Checkbox
              Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: setuju,
                    onChanged: (value) {
                      setState(() {
                        setuju = value!;
                      });
                    },
                  ),

                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'Saya setuju dengan syarat dan ketentuan',
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Tombol Register
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.person_add),
                  label: const Text(
                    'DAFTAR SEKARANG',
                    style: TextStyle(fontSize: 16),
                  ),
                  onPressed: () {
                    // Validasi
                    if (namaController.text.isEmpty ||
                        emailController.text.isEmpty ||
                        passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Semua data harus diisi!',
                          ),
                        ),
                      );
                    } else if (!setuju) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Silakan setujui syarat dan ketentuan!',
                          ),
                        ),
                      );
                    } else {
                      // Menampilkan Dialog NOTIFIKASI
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text(
                              'Registrasi Berhasil',
                            ),
                            content: Text(
                              'Nama: ${namaController.text}\n'
                              'Email: ${emailController.text}\n'
                              'Kelas: $kelas\n'
                              'Jenis Kelamin: $jenisKelamin\n'
                              'Umur: ${umur.round()} Tahun\n'
                              'Alamat: ${alamatController.text}\n',

                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                },
                                child: const Text(
                                  'KEMBALI KE LOGIN',
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },
                ),
              ),

              const SizedBox(height: 20),

              // TextButton kembali Login
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Sudah punya akun?'),

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Login'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}