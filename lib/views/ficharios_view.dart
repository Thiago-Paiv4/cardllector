import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/fichario_view_model.dart';
import 'drawer_view.dart';
import 'fichario_detalhe_view.dart'; 

class FichariosView extends StatelessWidget {
  const FichariosView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FicharioViewModel()..fetchFicharios(),
      child: Scaffold(
        backgroundColor: const Color(0xFF240046),
        appBar: AppBar(
          title: const Text(
            'Meus Fichários',
            style: TextStyle(color: Colors.yellowAccent),
          ),
          backgroundColor: const Color(0xFF7209B7),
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
        body: Consumer<FicharioViewModel>(
          builder: (context, vm, child) {
            if (vm.loading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.yellowAccent),
              );
            }

            if (vm.ficharios.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Nenhum fichário registrado',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => _abrirDialogCriarFichario(context, vm),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellowAccent,
                      ),
                      child: const Text('Criar primeiro fichário'),
                    ),
                  ],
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
              itemCount: vm.ficharios.length,
              itemBuilder: (context, index) {
                final fichario = vm.ficharios[index];

                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FicharioDetalheView(
                              ficharioId: fichario.id,
                              ficharioNome: fichario.nome,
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
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(20)),
                              child: SizedBox(
                                height: 220,
                                width: double.infinity,
                                child: Image.asset(
                                  fichario.imagem,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                fichario.nome,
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
                    ),
                    Positioned(
                      top: 40,
                      right: 8,
                      child: InkWell(
                        onTap: () {
                          _abrirDialogEditarFichario(context, vm, fichario);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => vm.deletarFichario(fichario.id),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
        floatingActionButton: Consumer<FicharioViewModel>(
          builder: (context, vm, _) => FloatingActionButton(
            onPressed: () => _abrirDialogCriarFichario(context, vm),
            backgroundColor: Colors.yellowAccent,
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }

  void _abrirDialogCriarFichario(BuildContext context, FicharioViewModel vm) {
    final nomeController = TextEditingController();
    String? imagemSelecionada;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              backgroundColor: const Color(0xFF3A0CA3),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Criar Fichário',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellowAccent,
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: nomeController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Nome do fichário',
                        labelStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: const Color(0xFF4A0FBF),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Colors.yellowAccent),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Escolha um estilo:',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 14,
                      children: [
                        _botaoImagemFichario(
                          'assets/ficharios/fichario1.png',
                          imagemSelecionada,
                          (caminho) {
                            setState(() => imagemSelecionada = caminho);
                          },
                        ),
                        _botaoImagemFichario(
                          'assets/ficharios/fichario2.png',
                          imagemSelecionada,
                          (caminho) {
                            setState(() => imagemSelecionada = caminho);
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'Cancelar',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellowAccent,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            if (nomeController.text.isNotEmpty &&
                                imagemSelecionada != null) {
                              vm.criarFichario(
                                  nomeController.text, imagemSelecionada!);
                              Navigator.pop(context);
                            }
                          },
                          child: const Text(
                            'Criar',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _abrirDialogEditarFichario(
      BuildContext context, FicharioViewModel vm, dynamic fichario) {
    final nomeController = TextEditingController(text: fichario.nome);
    String? imagemSelecionada = fichario.imagem;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              backgroundColor: const Color(0xFF3A0CA3),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Editar Fichário',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellowAccent,
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: nomeController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Nome do fichário',
                        labelStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: const Color(0xFF4A0FBF),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Colors.yellowAccent),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Escolha um estilo:',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 14,
                      children: [
                        _botaoImagemFichario(
                          'assets/ficharios/fichario1.png',
                          imagemSelecionada,
                          (caminho) {
                            setState(() => imagemSelecionada = caminho);
                          },
                        ),
                        _botaoImagemFichario(
                          'assets/ficharios/fichario2.png',
                          imagemSelecionada,
                          (caminho) {
                            setState(() => imagemSelecionada = caminho);
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'Cancelar',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellowAccent,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            if (nomeController.text.isNotEmpty &&
                                imagemSelecionada != null) {
                              vm.alterarFichario(
                                fichario.id,
                                nomeController.text,
                                imagemSelecionada!,
                              );
                              Navigator.pop(context);
                            }
                          },
                          child: const Text(
                            'Salvar',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _botaoImagemFichario(
    String caminho,
    String? selecionado,
    Function(String) onSelect,
  ) {
    final bool ativo = selecionado == caminho;

    return GestureDetector(
      onTap: () => onSelect(caminho),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: ativo ? Colors.yellowAccent.withOpacity(0.15) : Colors.white10,
          border: Border.all(
            color: ativo ? Colors.yellowAccent : Colors.white24,
            width: ativo ? 3 : 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: ativo
              ? [
                  BoxShadow(
                    color: Colors.yellowAccent.withOpacity(0.6),
                    blurRadius: 10,
                    spreadRadius: 1,
                  )
                ]
              : [],
        ),
        child: Image.asset(
          caminho,
          width: 70,
          height: 70,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
