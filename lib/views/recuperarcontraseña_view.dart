import 'dart:async';
import 'package:flutter/material.dart';
import 'home_view.dart'; // Redirige aquí después de ingresar el código correcto

class RecuperarContraView extends StatefulWidget {
  const RecuperarContraView({super.key});

  @override
  State<RecuperarContraView> createState() => _RecuperarContraViewState();
}

class _RecuperarContraViewState extends State<RecuperarContraView> {
  final TextEditingController _phoneController = TextEditingController();
  final List<TextEditingController> _codeControllers = List.generate(
    5,
    (_) => TextEditingController(),
  );

  bool _codeSent = false;
  bool _isTimerActive = false;
  bool _codeExpired = false;

  int _secondsRemaining = 120; // 2 minutos
  Timer? _timer;
  final String _correctCode = "12345"; // Código de prueba temporal

  // Enviar código
  void _sendCode() {
    if (_phoneController.text.isEmpty || _phoneController.text.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, ingresa un número válido.')),
      );
      return;
    }

    setState(() {
      _codeSent = true;
      _isTimerActive = true;
      _codeExpired = false;
      _secondsRemaining = 120;
    });

    _startTimer();
  }

  // Temporizador de 2 minutos
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
        setState(() {
          _isTimerActive = false;
          _codeExpired = true;
        });
      }
    });
  }

  // Verificar código ingresado
  void _verifyCode() {
    final enteredCode = _codeControllers.map((c) => c.text).join();

    if (enteredCode == _correctCode) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('✅ Código correcto')));

      // Redirige al Home
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeView()),
        );
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('❌ Código incorrecto')));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F4FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Image.asset('assets/images/logo.png', height: 50),
                    const SizedBox(height: 10),
                    const Text(
                      'Recuperar\ncontraseña',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Campo del teléfono
              if (!_codeSent) ...[
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Número telefónico',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _sendCode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A5EA8),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Enviar código',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],

              // Campo de código recibido
              if (_codeSent) ...[
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6ECFA),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Enviamos un código de 5 dígitos a tu número telefónico.\nIngresa el código a continuación:',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 15, color: Colors.black87),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(5, (index) {
                          return SizedBox(
                            width: 50,
                            child: TextField(
                              controller: _codeControllers[index],
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                counterText: '',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 15),
                      if (_isTimerActive)
                        Text(
                          'Código expira en: ${_secondsRemaining}s',
                          style: const TextStyle(color: Colors.red),
                        ),
                      if (_codeExpired)
                        const Text(
                          'El código ha expirado',
                          style: TextStyle(color: Colors.red),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // Botones dinámicos
                if (!_codeExpired)
                  ElevatedButton(
                    onPressed: _verifyCode,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF004E89),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Continuar',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                else
                  ElevatedButton(
                    onPressed: _sendCode,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange[700],
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Reenviar código',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
