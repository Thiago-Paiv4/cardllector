import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/edicao_view_model.dart';
import 'edicao_view.dart';
import '../views/drawer_view.dart';

class EdicoesView extends StatelessWidget {
  const EdicoesView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EdicaoViewModel()..fetchEdicoes(),
      child: Scaffold(
        backgroundColor: const Color(0xFF240046), 
        appBar: AppBar(
          backgroundColor: const Color(0xFF7209B7), 
          title: const Text(
            'Edições',
            style: TextStyle(color: Colors.yellowAccent),
          ),

          iconTheme: const IconThemeData(color: Colors.yellowAccent),

          
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Image.asset(
                'assets/logo.png', 
                height: 28,
                width: 28,
              ),
            ),
          ],
        ),

        drawer: const DrawerHome(),

        body: Consumer<EdicaoViewModel>(
          builder: (context, vm, child) {
            if (vm.edicoes.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Colors.yellowAccent,
                ),
              );
            }

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: vm.edicoes.length,
              itemBuilder: (context, index) {
                final edicao = vm.edicoes[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EdicaoView(
                          edicaoId: edicao['id'],
                          edicaoNome: edicao['nome'],
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF3A0CA3), 
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 6,
                          offset: const Offset(2, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                            child: Image.asset(
                              edicao['imagem'],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            edicao['nome'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.yellowAccent,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
