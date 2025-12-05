import 'package:flutter/material.dart';
import '../views/drawer_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF240046), 
      appBar: AppBar(
        backgroundColor: const Color(0xFF7209B7), 
        title: const Text(
          'Cardllector',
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
      drawerEdgeDragWidth: 20,     

      body: SafeArea(              
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

             
              const Text(
                'Bem-vindo ao Cardllector',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.yellowAccent,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              
              _buildCard(
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'O Cardllector é um aplicativo criado para ajudar colecionadores '
                      'a gerenciar suas coleções de cartas de forma prática e organizada.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Com ele você pode:',
                      style: TextStyle(
                        color: Colors.yellowAccent,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '• Criar fichários virtuais para organizar sua coleção.\n'
                      '• Adicionar cartas das edições cadastradas aos fichários e definir sua integridade.\n'
                      '• Acompanhar o valor total dos fichários.\n'
                      '• Consultar edições cadastradas.\n'
                      '• Visualizar e consultar preços de cartas.\n',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Gerencie sua coleção de um jeito simples, rápido e eficiente!',
                      style: TextStyle(
                        color: Colors.yellowAccent,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              
              _buildCard(
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Novas edições e novas cartas serão adicionadas futuramente!',
                      style: TextStyle(
                        color: Colors.yellowAccent,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Estarei trabalhando constantemente para manter o aplicativo '
                      'atualizado e expandir as coleções disponíveis.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Fique atento às próximas atualizações!',
                      style: TextStyle(
                        color: Colors.yellowAccent,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  
  Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: child,
    );
  }
}
