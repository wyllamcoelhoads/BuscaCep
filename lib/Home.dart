import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Importação para usar HTTP
import 'dart:convert';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _cepController = TextEditingController();
  String _resultado = "O endereço aparecerá aqui";

  // Função para buscar as informações na api
  Future<void> _recuperaCep() async {
    String cep = _cepController.text;
    String url = "https://viacep.com.br/ws/$cep/json/";

    try {
      // Fazendo a requisição
      http.Response response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        Map<String, dynamic> dados = json.decode(response.body);

        setState(() {
          _resultado = "${dados["logradouro"]}, ${dados["bairro"]} - ${dados["localidade"]}";
        });
      } else {
        setState(() {
          _resultado = "CEP não encontrado.";
        });
      }
    } catch (e) {
      setState(() {
        _resultado = "Erro na conexão.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffAD46FF),
        title: const Text("Consumo de serviço Web"),
      ),

      body: Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _cepController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Digite o cep (ex: 01001000)",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              maxLength: 8,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _recuperaCep,
              child: const Text("Buscar Endereço"),
            ),
            const SizedBox(height: 20),
            Text(_resultado, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}