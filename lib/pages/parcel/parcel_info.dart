import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/primary_button.dart';
import 'package:kave_for_drivers/Components/secundary_button.dart';
import 'package:kave_for_drivers/Components/utils.dart';

class PackageDetailView extends StatelessWidget {
  final Map<String, dynamic> packageData;

  const PackageDetailView({super.key, required this.packageData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F2F5),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header con estado
            _buildStatusHeader(context),

            const SizedBox(height: 16),

            // Información del paquete
            _buildInfoCard(),

            const SizedBox(height: 12),

            // Dirección de recogida
            _buildAddressCard(
              title: 'Recogida',
              icon: Icons.location_on_outlined,
              color: Color(0xFFFFC14D),
              address: packageData['pickup_address']['address_text'],
              time: packageData['departure_time'],
            ),

            const SizedBox(height: 12),

            // Dirección de entrega
            _buildAddressCard(
              title: 'Entrega',
              icon: Icons.flag_outlined,
              color: Color(0xFFF07C2E),
              address: packageData['delivery_address']['address_text'],
              time: packageData['arrival_time'],
            ),

            const SizedBox(height: 12),

            // Dimensiones y peso
            _buildSpecsCard(),

            const SizedBox(height: 12),

            // Notas
            if (packageData['notes'] != null && packageData['notes'].isNotEmpty)
              _buildNotesCard(),

            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: _buildBottomActions(context),
    );
  }

  Widget _buildStatusHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            lightenColor(Color(0xFFF0B52D), 0.25),
            Color(0xFFFAD586),
            lightenColor(Color(0xFFF57C00), 0.25),
          ],
        ),
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            color: Colors.transparent,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_rounded, size: 30),
                ),
              ],
            ),
          ),

          //const SizedBox(height: 12),
          Text(
            packageData['package_description'] ?? 'Sin descripción',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'ID: #${packageData['id']}',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _getStatusColor().withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _getStatusColor().withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(_getStatusIcon(), size: 18, color: _getStatusColor()),
                const SizedBox(width: 8),
                Text(
                  packageData['status'] ?? 'Desconocido',
                  style: TextStyle(
                    color: _getStatusColor(),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),

      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildInfoItem(
              icon: Icons.attach_money,
              label: 'Precio',
              value: '\$${_formatPrice(packageData['price'])}',
              color: Color(0xFFF07C2E),
            ),
            _buildDivider(),
            _buildInfoItem(
              icon: Icons.local_shipping_outlined,
              label: 'Tipo',
              value: _formatTripType(packageData['trip_type']),
              color: Color(0xFFF07C2E),
            ),
            _buildDivider(),
            _buildInfoItem(
              icon: Icons.calendar_today,
              label: 'Creado',
              value: _formatDate(packageData['created_at']),
              color: Color(0xFFF07C2E),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(height: 50, width: 1, color: Color(0xFFD6AA44));
  }

  Widget _buildAddressCard({
    required String title,
    required IconData icon,
    required Color color,
    required String address,
    required String time,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.grey[500],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _formatDateTime(time),
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.navigation, color: color),
              onPressed: () {
                // Abrir en mapa
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecsCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Especificaciones',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildSpecItem(
                    icon: Icons.straighten,
                    label: 'Dimensiones',
                    value: packageData['dimensions'] ?? 'N/A',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSpecItem(
                    icon: Icons.scale,
                    label: 'Peso',
                    value: '${packageData['weight']} kg',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFFFC14D).withAlpha(150),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFF07C2E).withAlpha(150)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Color(0xFFF07C2E)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11, color: Colors.black45),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: lightenColor(Color(0xFFFFC14D), .2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFF07C2E)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: Color(0xFFF07C2E), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Notas importantes',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF07C2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  packageData['notes'],
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            lightenColor(Color(0xFFF57C00), 0.25),
            Color(0xFFFAD586),
            lightenColor(Color(0xFFF0B52D), 0.25),
          ],
          stops: [.05,.7,.8]
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: PrimaryButton(
                text: 'Asignar a Viaje',
                onPressed: () {
                  _showAssignDialog(context);
                },
              ),
            ),
            // Es
            const SizedBox(width: 12),
            Expanded(
              child: SecundaryButton(text: 'Recoger', onPressed: () {
                  _showPickupConfirmation(context);
                },)
              
            ),
            
          ],
        ),
      ),
    );
  }

  void _showAssignDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text('Asignar a Viaje Actual'),
            content: const Text(
              '¿Deseas asignar este paquete al viaje actual?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancelar'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Lógica para asignar al viaje
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Paquete asignado al viaje actual'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Asignar'),
              ),
            ],
          ),
    );
  }

  void _showPickupConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text('Confirmar Recogida'),
            content: const Text('¿Confirmas que has recogido este paquete?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancelar'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Lógica para marcar como recogido
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Paquete marcado como recogido'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Confirmar'),
              ),
            ],
          ),
    );
  }

  Color _getStatusColor() {
    final status = packageData['status']?.toLowerCase() ?? '';
    if (status.contains('pendiente')) return Colors.black;
    if (status.contains('en progreso')) return Colors.blue;
    if (status.contains('completado')) return Colors.green;
    if (status.contains('cancelado')) return Colors.red;
    return Colors.grey;
  }

  IconData _getStatusIcon() {
    final status = packageData['status']?.toLowerCase() ?? '';
    if (status.contains('pendiente')) return Icons.schedule;
    if (status.contains('en progreso')) return Icons.local_shipping;
    if (status.contains('completado')) return Icons.check_circle;
    if (status.contains('cancelado')) return Icons.cancel;
    return Icons.help_outline;
  }

  String _formatPrice(dynamic price) {
    if (price == null) return '0';
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  String _formatTripType(String? type) {
    if (type == null) return 'N/A';
    return type[0].toUpperCase() + type.substring(1);
  }

  String _formatDate(String? date) {
    if (date == null) return 'N/A';
    final dateTime = DateTime.parse(date);
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

  String _formatDateTime(String? dateTime) {
    if (dateTime == null) return 'N/A';
    final dt = DateTime.parse(dateTime);
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '${dt.day}/${dt.month}/${dt.year} - $hour:$minute';
  }
}
