import 'package:flutter/material.dart';

class OngoingTripPage extends StatefulWidget {
  const OngoingTripPage({super.key});

  @override
  State<OngoingTripPage> createState() => _OngoingTripPageState();
}

class _OngoingTripPageState extends State<OngoingTripPage> {
  int _fase = 1; // 1 = recogida de pasajeros y paquetes, 2 = recorrido final
  int _pasajerosRecogidos = 0;

  // Lista de pasajeros
  final List<Map<String, dynamic>> pasajeros = [
    {
      "nombre": "Sofía Ramírez",
      "origen": "Calle 10 # 20–30",
      "destino": "Carrera 5 # 15–20",
      "telefono": "+57 300 123 4567",
      "foto": "https://i.pravatar.cc/150?img=47"
    },
    {
      "nombre": "Carlos Mendoza",
      "origen": "Avenida 15 # 10–10",
      "destino": "Calle 20 # 5–5",
      "telefono": "+57 310 987 6543",
      "foto": "https://i.pravatar.cc/150?img=58"
    },
    {
      "nombre": "Isabella Torres",
      "origen": "Carrera 30 # 1–1",
      "destino": "Avenida 1 # 30–30",
      "telefono": "+57 320 456 7890",
      "foto": "https://i.pravatar.cc/150?img=32"
    },
  ];

  // Lista de paquetes
  final List<Map<String, dynamic>> paquetes = [
    {
      "descripcion": "Caja de repuestos",
      "tipo": "Mediano",
      "destino": "Av. 10 #45 - 20",
    },
    {
      "descripcion": "Documentos urgentes",
      "tipo": "Sobre",
      "destino": "Calle 22 # 5 - 14",
    },
  ];

  void recogerPasajero() {
    if (_pasajerosRecogidos < pasajeros.length) {
      setState(() {
        _pasajerosRecogidos++;
      });
      if (_pasajerosRecogidos == pasajeros.length) {
        // Cambiar a fase de recorrido final
        setState(() => _fase = 2);
      }
    }
  }

  void finalizarViaje() {
    // Aquí iría la lógica para actualizar estado y volver al Home
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_fase == 1 ? 'Viaje Actual' : 'Recorrido Final'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // --- MAPA (simulado) ---
          Container(
            color: Colors.teal.shade50,
            width: double.infinity,
            height: double.infinity,
            child: const Center(
              child: Text(
                "MAPA DE RECORRIDO",
                style: TextStyle(fontSize: 18, color: Colors.black45),
              ),
            ),
          ),

          // --- FASE 1: RECOGIDA DE PASAJEROS Y PAQUETES ---
          if (_fase == 1)
            DraggableScrollableSheet(
              initialChildSize: 0.25,
              minChildSize: 0.1,
              maxChildSize: 0.65,
              builder: (context, scrollController) => Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, -3),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const Text(
                      "Pasajeros Asignados",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ...pasajeros.map((p) => Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          color: const Color(0xFFFFF7E9),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(p["foto"]),
                              radius: 25,
                            ),
                            title: Text(p["nombre"],
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Origen: ${p["origen"]}"),
                                Text("Destino: ${p["destino"]}"),
                                Text("Tel: ${p["telefono"]}"),
                              ],
                            ),
                            trailing: const Icon(Icons.lock_outline_rounded,
                                color: Colors.amber),
                          ),
                        )),

                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 12),

                    // --- Sección Paquetes ---
                    const Text(
                      "Paquetes Asignados",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ...paquetes.map((p) => Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blueGrey.shade50,
                            borderRadius: BorderRadius.circular(15),
                            border:
                                Border.all(color: Colors.grey.shade300, width: 1),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.inventory_2_outlined,
                                  color: Colors.blueAccent, size: 30),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(p["descripcion"],
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    Text("Tipo: ${p["tipo"]}"),
                                    Text("Destino: ${p["destino"]}"),
                                  ],
                                ),
                              ),
                              const Icon(Icons.local_shipping_outlined,
                                  color: Colors.blueAccent),
                            ],
                          ),
                        )),

                    const SizedBox(height: 10),

                    // --- Botones de acción ---
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: recogerPasajero,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber.shade700,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text("Pasajero Recogido",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: finalizarViaje,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber.shade800,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text("Finalizado",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: Text(
                        "Recogidos: $_pasajerosRecogidos / ${pasajeros.length}",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // --- FASE 2: SOLO MAPA Y BOTÓN FINALIZAR ---
          if (_fase == 2)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                color: Colors.white.withOpacity(0.9),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Recorrido de Destinos",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: finalizarViaje,
                        icon: const Icon(Icons.flag),
                        label: const Text("Finalizar Viaje"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber.shade800,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
