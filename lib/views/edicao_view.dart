import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/edicao_view_model.dart';

class EdicaoView extends StatelessWidget {
  final String edicaoId;
  final String edicaoNome;

  const EdicaoView({
    super.key,
    required this.edicaoId,
    required this.edicaoNome,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EdicaoViewModel()..fetchCartas(edicaoId),
      child: Scaffold(
        backgroundColor: const Color(0xFF240046),

        appBar: AppBar(
          backgroundColor: const Color(0xFF7209B7),
          title: Text(
            edicaoNome,
            style: const TextStyle(color: Colors.yellowAccent),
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

        body: Consumer<EdicaoViewModel>(
          builder: (context, vm, child) {
            if (vm.cartas.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Colors.yellowAccent,
                ),
              );
            }

            
            vm.cartas.sort((a, b) {
              final precoA = (a['precoNM'] as num).toDouble();
              final precoB = (b['precoNM'] as num).toDouble();
              return precoB.compareTo(precoA);
            });

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: vm.cartas.length,
              itemBuilder: (context, index) {
                final carta = vm.cartas[index];

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white, 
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
                        child: Image.asset(
                          carta['imagem'],
                          fit: BoxFit.cover,
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Text(
                              carta['nome'],
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black, 
                              ),
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 6),

                            Text(
                              'NM: R\$ ${carta['precoNM']}',
                              style: const TextStyle(color: Colors.black),
                            ),
                            Text(
                              'SP: R\$ ${carta['precoSP']}',
                              style: const TextStyle(color: Colors.black),
                            ),
                            Text(
                              'D: R\$ ${carta['precoD']}',
                              style: const TextStyle(color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ],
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
