import '../view_models/usuario_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CadastroView extends StatelessWidget {
  const CadastroView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nomeController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController senhaController = TextEditingController();

    return AlertDialog(
      title: Text('Cadastro'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            decoration: InputDecoration(labelText: 'Nome'),
            controller: nomeController,
          ),
          TextField(
            controller: emailController,
            decoration: InputDecoration(labelText: 'Email'),
          ),
          TextField(
            controller: senhaController,
            decoration: InputDecoration(labelText: 'Password'),
            obscureText: true,
          ),
          SizedBox(height: 20),

          Consumer<UsuarioViewModel>(
            builder: (context, viewModel, child) {
              return ElevatedButton(
                onPressed: () async {
                  final usuario = await viewModel.cadastrarUsuario(
                    nomeController.text.trim(),
                    emailController.text.trim(),
                    senhaController.text.trim(),
                  );

                 
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(viewModel.msgTelaLogin ?? ''),
                    ),
                  );

                  
                  if (usuario == true) {
                    Navigator.of(context).pop();
                  }
                },
                child: Text('Salvar'),
              );
            },
          ),
        ],
      ),
    );
  }
}
