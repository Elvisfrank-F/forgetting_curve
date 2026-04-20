import 'package:curve/widgets/materia_card.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:curve/repositories/materias_repo.dart';
import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:google_fonts/google_fonts.dart';

class DashBoardPage extends StatefulWidget {
  const DashBoardPage({super.key});

  @override
  State<DashBoardPage> createState() => _DashBoardPageState();
}

class _DashBoardPageState extends State<DashBoardPage> {
  List<String> materias = [];
  List<Map<String, dynamic>> topics = [];

  String selected = "1";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  carregarMaterias();
  carregarTopics();
  print("hello ");

  }

  void carregarMaterias() async {

    List<String> data = await MateriasRepo.lerMaterias();

    setState(() {
      materias = data;
    });

  }

  void carregarTopics() async {

    List<Map<String, dynamic>> data = await MateriasRepo.lerTopics();

    setState(() {
      topics = data;
    });

  }

  @override
  Widget build(BuildContext context) {



    return Scaffold(

      floatingActionButton: SpeedDial(
        icon: Icons.add,
        activeIcon: Icons.close,

        children: [

          SpeedDialChild(
            child: Icon(Icons.delete),
            label: 'Deletar Matéria',
            onTap:() {
              showDialog(context: context, builder: (context){

                return AlertDialog(
                    title: Text("Deletar matéria"),
                    content: StatefulBuilder(
                      builder: (context, setState) {
                        return SizedBox(
                            width: double.maxFinite,
                            height: 200,
                            child: ListView.builder(
                                itemCount: materias.length,
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    title: Text(materias[index]),
                                    onTap: () {
                                      showDialog(context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              title: Text("Cuidado"),
                                              content: Text(
                                                  "Tem certeza que deseja deletar a matéria: ${materias[index]}?"),

                                              actions: [
                                                TextButton(onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                    child: Text("Cancelar",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .green))),

                                                TextButton(onPressed: () {
                                                  setState(() {
                                                    materias.removeAt(index);
                                                  });

                                                  Navigator.pop(context);
                                                },
                                                    child: Text("Deletar",
                                                      style: TextStyle(
                                                          color: Colors.red),))
                                              ],

                                            );
                                          });
                                    },
                                  );
                                }
                            ));
                      })

                    );
            }
                  );}),


          SpeedDialChild(
            child: Icon(Icons.touch_app),
            label: 'Criar matéria',
            onTap: (){

              final controller = TextEditingController();

              showDialog(context: context,
                  builder: (context){

                return AlertDialog(

                  title: Text("Criar matéria"),
                  content: TextField(
                    controller: controller,
                  decoration: InputDecoration(
                    labelText:'Materia',
                    border:OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color.fromRGBO(7, 57, 140, 1.0
                      ), width: 2)
                    )
                  )
                  ),
                  actions: [
                    TextButton(
                      child: Text("Cancelar"),
                      onPressed: (){
                        Navigator.pop(context);
                      },
                    ),
                    TextButton(
                      child: Text("Criar"),
                      onPressed: () {
                        setState(() {
                          materias.add(controller.text);

                        },


                        );

                        MateriasRepo.salvarMaterias(materias);



                        print("Materia criada: " + controller.text);

                        Navigator.pop(context);
                      },
                    )
                  ],

                );

              });

            }
          ),
          SpeedDialChild(
              child: Icon(Icons.pending_actions),
              label: 'Criar tópico',
            onTap: (){
                showModalBottomSheet(context: context,
                    builder: (context){

                  return Container(
                    padding: EdgeInsets.all(16),
                    height: 300,
                    child: Column(
                      children: [

                        Text("Selecione a matéria",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                        SizedBox(height: 10,),
                        Expanded(child:   ListView.builder(
                          // shrinkWrap: true,
                          itemCount: materias.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextButton(onPressed: (){
                                final _controller = TextEditingController();
                               showDialog(context: context, builder: (context){

                                 return AlertDialog(
                                   title: Text("Criar tópico"),
                                   content: TextField(
                                     controller: _controller,
                                     decoration: InputDecoration(
                                       label: Text("Topicos"),
                                       border: OutlineInputBorder(),
                                       enabledBorder: OutlineInputBorder(
                                         borderSide: BorderSide(color:Colors.grey),

                                       ),

                                         focusedBorder: OutlineInputBorder(
                                             borderSide: BorderSide(color: Color.fromRGBO(7, 57, 140, 1.0
                                             ), width: 2)
                                         )


                                     ),
                                   ),

                                   actions: [
                                     TextButton(onPressed: (){
                                       Navigator.pop(context);
                                     }, child: Text("Cancelar")),
                                     TextButton(onPressed: (){

                                       setState(() {
                                         topics.add(
                                             {
                                               "materia" : materias[index],
                                               "topico" : _controller.text
                                             }
                                         );

                                         MateriasRepo.salvarTopicos(topics);
                                       });


                                       Navigator.pop(context);
                                       Navigator.pop(context);
                                     }, child: Text("Criar"))
                                   ],
                                 );

                               });
                              }, child: Text(materias[index],
                                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600))),
                            );
                          },

                        ),)

                      ],
                    ),


                    );

                    });
            }
          ),
        ],
      ),

      body: SafeArea(
        child: Center(
          child: Container(

            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [
                      Color.fromRGBO(7, 57, 140, 1.0
                      ),
                      Color.fromRGBO(24, 174, 103, 1.0
                      )
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.topRight
        
                )
            ),
        
        
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset('assets/images/logo2.png',
                        width: 125,
                        height: 50,
        
                      //  fit: BoxFit.cover,
        
                         ),
        
                      Row(
                        children: [
                          Icon(Icons.notifications),
                          SizedBox(width: 20,),
                          CircleAvatar(radius: 25,
                          backgroundImage: AssetImage('assets/images/goku.jpg'),)
                        ],
                      )
        
                    ],
                  ),
        
                  Text("Olá, Elvis! :)", style: GoogleFonts.bitcountGridDouble(textStyle: TextStyle(fontSize: 30)), ),
                  Text("Vamos reter seu conhecimento.", style: GoogleFonts.ubuntu(textStyle: TextStyle(fontSize: 18))),

                  SizedBox(
                    width: double.infinity,
                    height: 100,

                    // child: Row(
                    //   children: [
                    //     Expanded(
                    //         child: TextField(
                    //          // controller: _controller,
                    //           decoration: InputDecoration(
                    //             //  label: Row(children: [ Icon(Icons.search) , Text("Buscar")],),
                    //               border: OutlineInputBorder(),
                    //               enabledBorder: OutlineInputBorder(
                    //                 borderSide: BorderSide(color:Colors.grey),
                    //
                    //               ),
                    //
                    //               focusedBorder: OutlineInputBorder(
                    //                   borderSide: BorderSide(color: Color.fromRGBO(7, 57, 140, 1.0
                    //                   ), width: 2)
                    //               )
                    //
                    //
                    //           ),
                    //         ),
                    //     ),
                    //
                    //     DropdownButton<String>(
                    //       value: selected,
                    //       items: [
                    //         DropdownMenuItem(value: "1", child: Text("Matemática"),
                    //
                    //         ),
                    //
                    //         DropdownMenuItem(value: "2", child: Text("Fisica")),
                    //       ],
                    //       onChanged: (value){
                    //         setState(() => selected = value!);
                    //       },
                    //     )
                    //
                    //   ],
                    // ),
                  ),
        
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Column(
                        children: [
                          Container(
        
                            width: 500,
                            height: 300,
        
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(15)
                            ),
        
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: LineChart(
                                LineChartData(
        
                                  minX:0,
                                  maxX: 50,
                                    minY:0,
                                    maxY:50,
        
                                    gridData: FlGridData(show:true,
                                    drawVerticalLine: true,
                                      drawHorizontalLine: true
                                    ),
                                    titlesData: FlTitlesData(
                                      topTitles: AxisTitles(
                                        sideTitles: SideTitles(showTitles: false),
                                      ),
                                      rightTitles: AxisTitles(
                                        sideTitles: SideTitles(showTitles: false),
                                      ),
        
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(showTitles: true),
                                      ),
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(showTitles: true),
                                      ),
                                    ),
        
        
        
                                    borderData: FlBorderData( show: true,
                                    border: Border.all(color:Colors.black)),
        
        
        
        
        
        
        
        
        
                                    lineBarsData: [
                                   LineChartBarData(
                                      spots: [
                                        FlSpot(0, 1),
                                        FlSpot(1,3),
                                        FlSpot(2,2),
                                        FlSpot(3,5),
        
                                        FlSpot(10,15),
        
                                        FlSpot(14,19)
        
                                        //FlSpot(3,5)
                                      ],
                                      isCurved: true
                                    )
                                  ]
                                )
                              ),
                            )
                          ),
                          SizedBox(height: 20,),
        
                          Expanded(
                            child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: topics.length,
                                itemBuilder: (context, index) {
        
                                  return MateriaCard(titulo: topics[index]["materia"], topico: topics[index]["topico"]);
                                } ),
                          )
                        ],
                      ),
                    ),
                  ),
        
        
        
                    ]
        
              ),
            ),
          ),
        ),
      ),
    );
  }
}
