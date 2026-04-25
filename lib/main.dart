import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
      ),
      home: const ProfileFormPage(),
    );
  }
}

class ProfileFormPage extends StatefulWidget {
  const ProfileFormPage({super.key});

  @override
  State<ProfileFormPage> createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  Map<String, String> userData = {};

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        userData = {
          "name": _nameController.text,
          "email": _emailController.text,
          "password": _passwordController.text,
        };
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Datos guardados ✔")),
      );
    }
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required Icon icon,
    bool obscure = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return SizedBox(
      height: 65,
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          prefixIcon: icon,
          suffixIcon: suffixIcon,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 12,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Usuario"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: 320, 
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    child: Icon(Icons.person, size: 40),
                  ),

                  const SizedBox(height: 20),

                  _buildInput(
                    controller: _nameController,
                    label: "Nombre",
                    icon: const Icon(Icons.person),
                    validator: (value) =>
                        value == null || value.isEmpty
                            ? "Ingrese su nombre"
                            : null,
                  ),

                  const SizedBox(height: 10),

                  _buildInput(
                    controller: _emailController,
                    label: "Correo",
                    icon: const Icon(Icons.email),
                    validator: (value) =>
                        value == null || value.isEmpty
                            ? "Ingrese su correo"
                            : null,
                  ),

                  const SizedBox(height: 10),

                  _buildInput(
                    controller: _passwordController,
                    label: "Contraseña",
                    icon: const Icon(Icons.lock),
                    obscure: _obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    validator: (value) =>
                        value == null || value.isEmpty
                            ? "Ingrese su contraseña"
                            : null,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _saveData,
                    child: const Text("Guardar"),
                  ),

                  const SizedBox(height: 20),

                  if (userData.isNotEmpty)
                    Card(
                      elevation: 4,
                      child: ListTile(
                        leading: const Icon(Icons.info),
                        title: Text(userData["name"] ?? ""),
                        subtitle: Text(userData["email"] ?? ""),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}