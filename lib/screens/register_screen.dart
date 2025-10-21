import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool loading = false;
  String? error;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    onSaved: (v) => email = v!.trim(),
                    validator: (v) => v == null || v.isEmpty ? 'Digite o email' : null,
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Senha'),
                    obscureText: true,
                    onSaved: (v) => password = v!.trim(),
                    validator: (v) => v == null || v.length < 6 ? 'Senha mínima 6 caracteres' : null,
                  ),
                  const SizedBox(height: 12),
                  if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: loading ? null : () async {
                      if (!_formKey.currentState!.validate()) return;
                      _formKey.currentState!.save();
                      setState(() { loading = true; error = null; });
                      final res = await auth.registerWithEmail(email, password);
                      setState(() { loading = false; });
                      if (res != null) {
                        setState(() { error = res; });
                      } else {
                        // sucesso: fecha e volta pro login (ou o StreamBuilder logará automaticamente)
                        if (mounted) Navigator.of(context).pop();
                      }
                    },
                    child: loading ? const CircularProgressIndicator(strokeWidth: 2) : const Text('Registrar'),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
