import 'package:flutter/material.dart';
import 'package:flutter_maonamassa_navegacao/detalhe_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Page')),
      body: Center(
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).pushNamed('/detalhe', arguments: 'Parametro X');
                // ignore: avoid_print
                print('Foi para a tela Detalhepage');
              },
              child: Text('Ir para Detalhe'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    settings: RouteSettings(
                      name: '/detalhe',
                      // arguments: 'Parametro pelo page route'
                    ),
                    builder: (_) =>
                        DetalhePage(parametro: 'Parametro pelo page Router'),
                  ),
                );
              },
              child: Text('Ir para Detalhe Pageroute'),
            ),
            TextButton(
              onPressed: () async {
                var message = await Navigator.of(
                  context,
                ).pushNamed('/detalhe2');
                // ignore: avoid_print
                print('Mensagem recebida da pagina: $message');
              },
              child: Text('Ir para Detalhe2 e aguardar'),
            ),
          ],
        ),
      ),
    );
  }
}
