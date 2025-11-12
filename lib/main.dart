import 'package:flutter/material.dart';
import 'package:saludsync/views/login_view.dart';
import 'package:saludsync/views/registro_view.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _showLogo = false;
  bool _showText = false;
  bool _showBoton = false;

  @override
  void initState() {
    super.initState();
    _startAnimations();
  }

  void _startAnimations() {
    // Mostrar logo después de 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _showLogo = true;
        });

        // Mostrar texto después de 800ms más
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) {
            setState(() {
              _showText = true;
            });

            // Navegar después de 1700ms más (total 3 segundos)
            Future.delayed(const Duration(milliseconds: 1700), () {
              if (mounted) {
                setState(() {
                  _showBoton = true;
                });
              }
            });
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 254, 254, 254),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo con círculo
            AnimatedOpacity(
              opacity: _showLogo ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 2000),
              child: AnimatedScale(
                scale: _showLogo ? 1.0 : 0.5,
                duration: const Duration(milliseconds: 900),
                child: Container(
                  width: 230,
                  height: 230,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE7F4FD),
                    borderRadius: BorderRadius.circular(150),
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: 200,
                      height: 200,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.medical_services,
                          color: Color(0xFF003366),
                          size: 60,
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Textos
            AnimatedOpacity(
              opacity: _showText ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 4000),
              child: AnimatedSlide(
                offset: _showText ? Offset.zero : const Offset(0, 0.5),
                duration: const Duration(milliseconds: 1200),
                child: Column(
                  children: [
                    const Text(
                      "SaludSync",
                      style: TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF003366),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Tu salud en sincronía",
                      style: TextStyle(fontSize: 21, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 100),

            AnimatedOpacity(
              opacity: _showBoton ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 5000),
              child: AnimatedSlide(
                offset: _showText ? Offset.zero : const Offset(0, 0.5),
                duration: const Duration(milliseconds: 1800),
                child: Column(
                  children: [
                    // Botón de Inicio de Sesión
                    SizedBox(
                      width: 350,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginView(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4BA3E3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "Iniciar Sesión",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    // Botón de Registro
                    SizedBox(
                      width: 350,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegistroView(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF003366),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "Registrarse",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
