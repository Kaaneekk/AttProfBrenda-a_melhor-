import 'package:api_alunos/services/validator_service.dart';
import 'package:flutter/material.dart';

class ValidatorPage extends StatefulWidget {
  const ValidatorPage({super.key});

  @override
  State<ValidatorPage> createState() => _ValidatorPageState();
}

class _ValidatorPageState extends State<ValidatorPage> {
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController cepController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String resultCPF = "";
  String resultCEP = "";
  String resultEmail = "";

  Future<void> validateCPF() async {
    final value = cpfController.text;
    final isValid = await ValidatorService.validateCPF(value);
    setState(() {
      resultCPF = isValid ? "CPF Válido" : "CPF Inválido";
    });
  }

  Future<void> validateCEP() async {
    final value = cepController.text;
    final isValid = await ValidatorService.validateCEP(value);
    setState(() {
      resultCEP = isValid ? "CEP Válido" : "CEP Inválido";
    });
  }

  Future<void> validateEmail() async {
    final value = emailController.text;
    final isValid = await ValidatorService.validateEmail(value);
    setState(() {
      resultEmail = isValid ? "Email Válido" : "Email Inválido";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent[100],
      appBar: AppBar(
        backgroundColor: Colors.black54,
        title: Text(
          "Validador",
          style: TextStyle(color: Colors.grey[100]),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // CPF
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.verified, size: 60, color: Colors.pinkAccent),
                  TextField(
                    controller: cpfController,
                    decoration: InputDecoration(
                      labelText: "Digite o CPF",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: validateCPF,
                    label: Text("Validar"),
                    icon: Icon(Icons.check),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: Colors.pinkAccent,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(resultCPF, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            // CEP
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.location_on, size: 60, color: Colors.pinkAccent),
                  TextField(
                    controller: cepController,
                    decoration: InputDecoration(
                      labelText: "Digite o CEP",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: validateCEP,
                    label: Text("Validar"),
                    icon: Icon(Icons.check),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: Colors.pinkAccent,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(resultCEP, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            // Email
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.email, size: 60, color: Colors.pinkAccent),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: "Digite o Email",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: validateEmail,
                    label: Text("Validar"),
                    icon: Icon(Icons.check),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: Colors.pinkAccent,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(resultEmail, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}