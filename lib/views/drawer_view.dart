import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../views/home_view.dart';
import '../views/edicoes_view.dart';
import '../views/ficharios_view.dart';
import '../views/login_view.dart';

class DrawerHome extends StatefulWidget {
  const DrawerHome({super.key});

  @override
  State<DrawerHome> createState() => _DrawerHomeState();
}

class _DrawerHomeState extends State<DrawerHome> {
  String nomeUsuario = "Carregando...";
  String emailUsuario = "Carregando...";

  @override
  void initState() {
    super.initState();
    carregarDadosUsuario();
  }

  Future<void> carregarDadosUsuario() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    setState(() {
      emailUsuario = user.email ?? "sem email";
    });

    try {
      final doc = await FirebaseFirestore.instance
          .collection("usuarios")
          .doc(user.uid)
          .get();

      if (doc.exists && doc.data()!.containsKey("nome")) {
        setState(() {
          nomeUsuario = doc["nome"];
        });
      } else {
        setState(() {
          nomeUsuario = "Usuário";
        });
      }
    } catch (e) {
      setState(() {
        nomeUsuario = "Erro ao carregar";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF3A0CA3),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF7209B7),
              ),
              accountName: Text(
                nomeUsuario,
                style: const TextStyle(color: Colors.yellowAccent),
              ),
              accountEmail: Text(
                emailUsuario,
                style: const TextStyle(color: Colors.yellowAccent),
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.yellow,
                child: Icon(Icons.person, size: 40, color: Colors.black),
              ),
            ),

           
            _drawerItem(
              icon: Icons.home,
              text: "Home",
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeView()),
                );
              },
            ),

            
            _drawerItem(
              icon: Icons.collections,
              text: "Edições",
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const EdicoesView()),
                );
              },
            ),

           
            _drawerItem(
              icon: Icons.book,
              text: "Meus Fichários",
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const FichariosView()),
                 );
              },
            ),

            const Divider(color: Colors.white70),

          
            _drawerItem(
              icon: Icons.exit_to_app,
              text: "Sair",
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginView()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.yellowAccent),
      title: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
      onTap: onTap,
    );
  }
}
