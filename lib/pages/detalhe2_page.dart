import 'package:flutter/material.dart';

class Detalhe2Page extends StatelessWidget {
  const Detalhe2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalhe 2')),
      body: Center(
        child: TextButton(
          onPressed: () {
            //Navigator.of(context).pop('Parametro retornando pela tela Detalhe2page');
            Navigator.of(context).pop();
          },
          child: Text('Voltar'),
        ),
      ),
    );
  }
}
