import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/usuario_view_model.dart';
import 'reset_senha_view.dart';
import 'home_view.dart';
import 'cadastro_view.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

 

  @override
  Widget build(BuildContext context) {

    TextEditingController emailController = TextEditingController();
    TextEditingController senhaController = TextEditingController();

    return ChangeNotifierProvider(
      create: (_) => UsuarioViewModel(),
      child: Scaffold(
        backgroundColor: const Color(0xFF6A0DAD),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
            child: Consumer<UsuarioViewModel>(
              builder: (context, vm, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    
                    Image.asset(
                      'assets/logo.png',
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 60),

                    
                    TextField(
                      controller: emailController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Email',
                        hintStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.white12,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    
                    TextField(
                      controller: senhaController,
                      obscureText: true,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Senha',
                        hintStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.white12,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFD700),
                        foregroundColor: const Color(0xFF6A0DAD),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () async {
                        final result = await vm.login(
                          emailController.text.trim(),
                          senhaController.text.trim(),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(vm.msgTelaLogin ?? '')),
                        );

                        if (result != false) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>  HomeView(),
                            ),
                          );
                        }
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),

                    const SizedBox(height: 16),

                    
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return CadastroView();
                          },
                        );
                      },
                      child: Text(
                        "Não tem conta? Cadastre-se",
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return ResetSenhaView();
                  },
                );
              },
              child: Text("Esqueci minha senha",
              style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                        textAlign: TextAlign.center,
              ),
            ),

                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
