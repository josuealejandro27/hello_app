import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static final String name = "snackbar";

  const SnackbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbar y Dialogos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  applicationIcon: FlutterLogo(),
                  applicationVersion: '1.0',
                  applicationName: 'Flutter App',
                  children: [
                    Text('Reprehenderit nulla ut dolor fugiat tempor nulla Lorem labore eiusmod cupidatat nulla adipisicing duis est. Consequat cupidatat fugiat culpa cillum tempor enim officia aliqua enim nostrud incididunt officia qui. Enim non dolor ea officia esse sit minim Lorem occaecat eiusmod. Ullamco consectetur voluptate laborum cillum cupidatat do tempor. Irure ut deserunt deserunt in duis. Excepteur reprehenderit proident ipsum ullamco Lorem eiusmod amet laboris.')
                  ]
                );
              },
              child: Text('Licencias usadas')
            ),

            SizedBox(height: 10,),

            FilledButton.tonal(
              onPressed: () => openDialog(context),
              child: Text('Mostrar Diálogo')
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showCustomSnackbar(context),
        label: Text('Mostrar Snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),
      ),
    );
  }

  void openDialog( BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('data'),
        content: Text('Exercitation nostrud sint dolor est excepteur incididunt consequat. Et laborum do enim reprehenderit Lorem nisi ut anim est magna incididunt sunt veniam. Cillum deserunt incididunt qui exercitation aliquip Lorem anim id.'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: Text('Cancelar')),
          FilledButton(onPressed: () => context.pop(), child: Text('Aceptar'))
        ],
      ),
    );
  }

  void showCustomSnackbar( BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
    final snackbar = SnackBar(
      content: Text('Hola Mundo'),
      action: SnackBarAction(label: 'Ok', onPressed: () {}),
      duration: Duration(seconds: 2),
    );
    
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }
}