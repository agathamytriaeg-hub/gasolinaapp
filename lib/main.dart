//IMPORT - material
import 'package:flutter/material.dart';

//ETAPA1 - Esqueleto da tela 
//Objetivo: entender a estrutura de app Flutter

void main() => runApp(MaterialApp(
  home: GasolinaApp(),
));

class GasolinaApp extends StatelessWidget{

  String _resultado = "";
  void _calcular(){
    
  }
  @override
  Widget build(BuildContext context){
    //Esqueleto visual da tela - como a tag <html>
    return Scaffold( 
      //LOCAL ONDE FICARÃO A MAIORIA DOS NOSSOS ELEMENTOS

      //semelhante ao header 
      appBar: AppBar(
        title: Text("Calcular combustível está mais em conta"),
      ),

      body: Padding(
        padding: EdgeInsets.all(16.0),
        child:  Column(
          children: [
            //AQUI É ONDE ESTARÃO OS NOSSOS ELEMENTOS/WIDGETS
            Text(
              "Bem-viado à Calculadora de Combustível!⛽👋",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 36),
            
            Text(
              "Informe o preço de cada Combustível: ",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 24),
            
          //Mulheres
            TextField(
              decoration: InputDecoration(
                labelText: "Preço do Etanol:",
                border: OutlineInputBorder(),                
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            //Homens 
            TextField(
              decoration: InputDecoration(
                labelText: "Preço da Gasolina:",
                border: OutlineInputBorder(),                
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calcular,
              child: Text("Calcular"),
            ),
            SizedBox( height: 36),
            Text(
              _resultado,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),            
          ],
        ),
      )
    );
  }
}