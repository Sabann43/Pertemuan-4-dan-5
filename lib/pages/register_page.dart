import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF00F5FF).withOpacity(0.2), width: 2),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.terminal,
                  size: 60,
                  color: Color(0xFF00F5FF),
                ),
                const SizedBox(height: 30),
                Text(
                  'SYSTEM INITIALIZATION',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.orbitron(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF00F5FF),
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'ESTABLISHING SECURE CONNECTION...',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.shareTechMono(
                    fontSize: 12,
                    color: Colors.white30,
                  ),
                ),
                const SizedBox(height: 50),
                _buildCyberField(
                  controller: _namaController,
                  label: 'USER_ID',
                  icon: Icons.account_circle,
                ),
                const SizedBox(height: 20),
                _buildCyberField(
                  controller: _levelController,
                  label: 'CORE_LEVEL',
                  icon: Icons.memory,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                _buildCyberField(
                  controller: _rankController,
                  label: 'ACCESS_RANK',
                  icon: Icons.security,
                ),
                const SizedBox(height: 20),
                _buildCyberField(
                  controller: _jobController,
                  label: 'CLASS_TYPE',
                  icon: Icons.settings_input_component,
                ),
                const SizedBox(height: 20),
                _buildCyberField(
                  controller: _passwordController,
                  label: 'ENCRYPTION_KEY',
                  icon: Icons.vpn_key,
                  obscureText: true,
                ),
                const SizedBox(height: 40),
                InkWell(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushReplacementNamed(context, '/', arguments: {
                        'name': _namaController.text.trim(),
                        'level': int.tryParse(_levelController.text.trim()) ?? 0,
                        'rank': _rankController.text.trim(),
                        'role': _jobController.text.trim(),
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00F5FF).withOpacity(0.1),
                      border: Border.all(color: const Color(0xFF00F5FF)),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00F5FF).withOpacity(0.2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Text(
                      'INITIALIZE_SESSION',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.orbitron(
                        color: const Color(0xFF00F5FF),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCyberField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.shareTechMono(
            color: const Color(0xFF00F5FF).withOpacity(0.5),
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: GoogleFonts.shareTechMono(color: Colors.white, fontSize: 16),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFF00F5FF), size: 18),
            filled: true,
            fillColor: const Color(0xFF151921),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF00F5FF)),
            ),
            errorStyle: const TextStyle(color: Color(0xFFFF007F)),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'ERR: REQ_FIELD_NULL';
            }
            return null;
          },
        ),
      ],
    );
  }
}


