import 'package:flutter/material.dart';

class MateriaCard extends StatelessWidget{

  final String titulo;
  final String topico;

  const MateriaCard({super.key, required this.titulo, required this.topico});

  @override
  Widget build(BuildContext context) {

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(titulo + ":"),
            Text(topico,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Ultimo estudo: "),
                Text("Há 1 dia"),
                SizedBox(width: 5,),
                SizedBox(width: 5,),
                SizedBox(width: 5,),
                SizedBox(width: 5,),
                SizedBox(width: 5,),
              ],

            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Retenção atual: "),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Próxima revisão:"),
                Text("Amanhã ás 08:00 (R1) "),
                SizedBox(width: 5,),
                SizedBox(width: 5,),

                SizedBox(width: 5,),
                SizedBox(width: 5,),

              ],
            ),

            SizedBox(height: 10,),


            Padding(
              padding: const EdgeInsets.all(3.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: ElevatedButton(
                        onPressed: (){},
                        child: Text("Revisar agora", style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(9, 38, 170, 1.0)
                    ),
                    ),
                  ),
                ],
              ),
            )




          ]


        ),
      ),
    );

  }



}