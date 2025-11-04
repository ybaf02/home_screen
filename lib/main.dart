import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); // Cambié MiApp a MyApp para que coincida con el test
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tienda de Flores',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: const PantallaInicio(),
    );
  }
}

// 🌸 Pantalla de Inicio con animación avanzada
class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio>
    with TickerProviderStateMixin {
  late AnimationController _textoController;
  late AnimationController _botonController;

  late Animation<double> _fadeTexto;
  late Animation<Offset> _slideTexto;

  late Animation<double> _fadeBoton;
  late Animation<Offset> _slideBoton;

  @override
  void initState() {
    super.initState();

    // Animación del texto
    _textoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeTexto = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _textoController, curve: Curves.easeIn),
    );

    _slideTexto = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
      CurvedAnimation(parent: _textoController, curve: Curves.easeOut),
    );

    // Animación del botón
    _botonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeBoton = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _botonController, curve: Curves.easeIn),
    );

    _slideBoton = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(
      CurvedAnimation(parent: _botonController, curve: Curves.easeOut),
    );

    // Iniciar animación del texto, luego el botón
    _textoController.forward().whenComplete(() {
      _botonController.forward();
    });
  }

  @override
  void dispose() {
    _textoController.dispose();
    _botonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[100]?.withAlpha(230), // Reemplazo de withOpacity
        elevation: 0,
        title: const Text(
          'FLORERÍA Ybaf',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Imagen de fondo
          Image.asset(
            'assets/fondo_flores.jpg',
            fit: BoxFit.cover,
            filterQuality: FilterQuality.low,
          ),
          // Capa semitransparente
          Container(color: Colors.white.withAlpha(77)), // 0.3 * 255 ≈ 77

          // Contenido centrado
          Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(191), // 0.75 * 255 ≈ 191
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Texto animado
                    FadeTransition(
                      opacity: _fadeTexto,
                      child: SlideTransition(
                        position: _slideTexto,
                        child: Column(
                          children: const [
                            Text(
                              '🌸 ¡Bienvenida a la App de la Florería! 🌸',
                              style: TextStyle(
                                color: Colors.pinkAccent,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    color: Colors.white,
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Tu tienda de flores favorita 💐',
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 20,
                                fontStyle: FontStyle.italic,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Botón animado
                    FadeTransition(
                      opacity: _fadeBoton,
                      child: SlideTransition(
                        position: _slideBoton,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pinkAccent,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 40, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            // Eliminé print() para evitar advertencias
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                  const PantallaCatalogo()),
                            );
                          },
                          child: const Text(
                            'Entrar',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🌹 Pantalla del Catálogo
class PantallaCatalogo extends StatelessWidget {
  const PantallaCatalogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Flores'),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.pink[50],
        child: const Center(
          child: Text(
            'Aquí aparecerá tu catálogo 🌷',
            style: TextStyle(
              fontSize: 22,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
