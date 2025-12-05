import 'package:flutter/material.dart';
import '../models/Carta.dart';
import '../models/CartaNoFichario.dart';
import '../view_models/fichario_detalhe_view_model.dart';

class FicharioDetalheView extends StatefulWidget {
  final String ficharioId;
  final String ficharioNome;

  const FicharioDetalheView({
    super.key,
    required this.ficharioId,
    required this.ficharioNome,
  });

  @override
  State<FicharioDetalheView> createState() => _FicharioDetalheViewState();
}

class _FicharioDetalheViewState extends State<FicharioDetalheView> {
  late FicharioDetalheViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = FicharioDetalheViewModel(widget.ficharioId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0033), 

      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.yellowAccent),
        title: Text(
          widget.ficharioNome,
          style: const TextStyle(color: Colors.yellowAccent),
        ),
        backgroundColor: const Color(0xFF7209B7),
      ),

      body: StreamBuilder<List<CartaNoFichario>>(
        stream: viewModel.getCartasDoFichario(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final cartas = snapshot.data!;

          if (cartas.isEmpty) {
            return const Center(
              child: Text(
                "Nenhuma carta neste fichário ainda.",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

         
          final double precoTotal = cartas.fold(
            0,
            (sum, c) => sum + (c.preco * c.quantidade),
          );

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: Colors.black12,
                child: Text(
                  "Total: R\$ ${precoTotal.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: Colors.yellowAccent,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: .68,
                  ),
                  itemCount: cartas.length,
                  itemBuilder: (_, i) {
                    final c = cartas[i];
                    final cartaDocId = c.id;

                    return Card(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12)),
                              child: Image.asset(
                                c.imagem,
                                fit: BoxFit.contain, 
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 6),
                            child: Column(
                              children: [
                                Text(
                                  c.nome,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 0, 0, 0),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Estado: ${c.estado.name.toUpperCase()}",
                                  style: const TextStyle(color: Colors.black87),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Preço un.: R\$ ${c.preco.toStringAsFixed(2)}",
                                  style: const TextStyle(color: Colors.black),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Qtd: ${c.quantidade}",
                                  style: const TextStyle(
                                      color: Colors.black, fontSize: 16),
                                ),
                                const SizedBox(height: 6),
                                TextButton.icon(
                                  onPressed: () => viewModel.removerQuantidade(
                                      cartaDocId, c.quantidade),
                                  icon: const Icon(Icons.remove_circle,
                                      color: Colors.redAccent),
                                  label: const Text(
                                    "Remover 1",
                                    style:
                                        TextStyle(color: Colors.redAccent),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _abrirSeletorCartas,
        backgroundColor: Colors.yellowAccent,
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

 

  void _abrirSeletorCartas() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A0033),
      builder: (_) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.85,
          child: StreamBuilder<List<Carta>>(
            stream: viewModel.getCartasGlobais(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final cartas = snapshot.data!;

              return GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: .62,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                ),
                itemCount: cartas.length,
                itemBuilder: (_, i) {
                  final c = cartas[i];

                  return GestureDetector(
                    onTap: () => _selecionarEstado(c),
                    child: Card(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.asset(
                                c.imagem,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(6),
                            child: Column(
                              children: [
                                Text(
                                  c.nome,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text("NM: R\$ ${c.precoNM.toStringAsFixed(2)}"),
                                Text("SP: R\$ ${c.precoSP.toStringAsFixed(2)}"),
                                Text("D: R\$ ${c.precoD.toStringAsFixed(2)}"),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  

  void _selecionarEstado(Carta carta) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Selecione o estado da carta\n${carta.nome}"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: EstadoCarta.values.map((estado) {
              final preco = estado == EstadoCarta.NM
                  ? carta.precoNM
                  : estado == EstadoCarta.SP
                      ? carta.precoSP
                      : carta.precoD;
              return ListTile(
                title: Text(
                    "${estado.name.toUpperCase()} - R\$ ${preco.toStringAsFixed(2)}"),
                onTap: () async {
                  await viewModel.addCartaAoFichario(carta, estado);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
