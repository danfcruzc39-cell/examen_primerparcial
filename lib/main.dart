import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegistroVehiculos(),
    );
  }
}

class RegistroVehiculos extends StatefulWidget {
  const RegistroVehiculos({super.key});

  @override
  State<RegistroVehiculos> createState() => _RegistroVehiculosState();
}

class _RegistroVehiculosState extends State<RegistroVehiculos> {
  final txtPlaca = TextEditingController();
  final txtMarca = TextEditingController();
  final txtModelo = TextEditingController();
  final txtAnio = TextEditingController();

  List<Map<String, String>> vehiculos = [];

  void mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  void registrarVehiculo() {
    String placa = txtPlaca.text.trim();
    String marca = txtMarca.text.trim();
    String modelo = txtModelo.text.trim();
    String anio = txtAnio.text.trim();

    if (placa.isEmpty || marca.isEmpty || modelo.isEmpty || anio.isEmpty) {
      mostrarMensaje("Todos los campos son obligatorios");
      return;
    }

    if (int.tryParse(anio) == null) {
      mostrarMensaje("El año debe contener solo números");
      return;
    }

    bool placaExiste = vehiculos.any((vehiculo) => vehiculo["placa"] == placa);

    if (placaExiste) {
      mostrarMensaje("La placa ya está registrada");
      return;
    }

    setState(() {
      vehiculos.add({
        "placa": placa,
        "marca": marca,
        "modelo": modelo,
        "anio": anio,
      });

      txtPlaca.clear();
      txtMarca.clear();
      txtModelo.clear();
      txtAnio.clear();
    });

    mostrarMensaje("Vehículo registrado correctamente");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro de Vehículos")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: txtPlaca,
              decoration: const InputDecoration(labelText: "Placa"),
            ),
            TextField(
              controller: txtMarca,
              decoration: const InputDecoration(labelText: "Marca"),
            ),
            TextField(
              controller: txtModelo,
              decoration: const InputDecoration(labelText: "Modelo"),
            ),
            TextField(
              controller: txtAnio,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Año"),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: registrarVehiculo,
              child: const Text("Registrar Vehículo"),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text("Placa")),
                    DataColumn(label: Text("Marca")),
                    DataColumn(label: Text("Modelo")),
                    DataColumn(label: Text("Año")),
                  ],
                  rows: vehiculos.map((vehiculo) {
                    return DataRow(
                      cells: [
                        DataCell(Text(vehiculo["placa"]!)),
                        DataCell(Text(vehiculo["marca"]!)),
                        DataCell(Text(vehiculo["modelo"]!)),
                        DataCell(Text(vehiculo["anio"]!)),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
