import 'package:flutter/material.dart';
import 'package:curve/telas/perfil_page.dart';
import 'package:curve/telas/progress_page.dart';
import 'package:curve/telas/calendario_page.dart';
import 'package:curve/telas/dashboard_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override

  int _currentIndex = 0;

  final List<Widget> _telas = [
    DashBoardPage(),
    CalendarioPage(),
    ProgressPage(),
    PerfilPage()
  ];

  @override
  Widget build(BuildContext context) {



    return Scaffold(

      body: _telas[_currentIndex],



      bottomNavigationBar: BottomNavigationBar(

          backgroundColor: Colors.white,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,

          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [

            BottomNavigationBarItem(
                icon: Icon(Icons.dashboard_customize_rounded),
                label: 'Dashboard'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.calendar_month),
                label: 'Calendario'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.trending_up),
                label: 'Progresso'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_2_outlined),
                label: 'Perfil'
            ),
          ]
      ),
    );
  }
}
