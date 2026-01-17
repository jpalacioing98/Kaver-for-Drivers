import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kave_for_drivers/Components/primary_button.dart';
import 'package:kave_for_drivers/models/custom_trip.dart';
import 'package:kave_for_drivers/models/enums.dart';
import 'package:kave_for_drivers/models/trip_address.dart';


// Vista principal
class CustomTripDetailView extends StatefulWidget {
  final CustomTrip trip;

  const CustomTripDetailView({super.key, required this.trip});

  @override
  State<CustomTripDetailView> createState() => _CustomTripDetailViewState();
}

class _CustomTripDetailViewState extends State<CustomTripDetailView> {
   



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              _getTripTypeColor(widget.trip.customTripType).withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                _buildStatusBanner(),
                _buildMainInfo(),
                if (widget.trip.notes != null && widget.trip.notes!.isNotEmpty)
                  _buildNotesSection(),
                _buildAddressesSection(),
                _buildSpecificDetails(),
                _buildPriceSection(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 75,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: PrimaryButton(text: "Iniciar viaje", onPressed: () {}),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, size: 30),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              padding: const EdgeInsets.all(6),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getTripTypeTitle(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Viaje #${widget.trip.id}',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getTripTypeColor(widget.trip.customTripType).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getTripTypeIcon(),
              color: _getTripTypeColor(widget.trip.customTripType),
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _getStatusColor(widget.trip.status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getStatusColor(widget.trip.status).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(_getStatusIcon(), color: _getStatusColor(widget.trip.status), size: 20),
          const SizedBox(width: 12),
          Text(
            _getStatusText(),
            style: TextStyle(
              color: _getStatusColor(widget.trip.status),
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainInfo() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildInfoCard(
            icon: Icons.people,
            title: 'Pasajeros',
            value:
                '${widget.trip.passengerCount} ${widget.trip.passengerCount == 1 ? 'persona' : 'personas'}',
            color: Colors.blue,
          ),
          if (widget.trip.departureTime != null) ...[
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: Icons.schedule,
              title: 'Salida programada',
              value: _formatDateTime(widget.trip.departureTime!),
              color: Colors.orange,
            ),
          ],
          if (widget.trip.arrivalTime != null) ...[
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: Icons.flag,
              title: 'Llegada estimada',
              value: _formatDateTime(widget.trip.arrivalTime!),
              color: Colors.green,
            ),
          ],
          if (widget.trip.driverId != null) ...[
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: Icons.person_pin,
              title: 'Conductor asignado',
              value: 'ID: ${widget.trip.driverId}',
              color: Colors.purple,
            ),
          ],
          if (widget.trip.vehicleId != null) ...[
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: Icons.directions_car,
              title: 'Vehículo asignado',
              value: 'ID: ${widget.trip.vehicleId}',
              color: Colors.indigo,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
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
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ruta del viaje',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...widget.trip.addresses.asMap().entries.map((entry) {
            final index = entry.key;
            final address = entry.value;
            final isLast = index == widget.trip.addresses.length - 1;

            return _buildAddressItem(address, index, isLast);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildAddressItem(TripAddress address, int index, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _getAddressTypeColor(address.type),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  _getAddressTypeIcon(address.type),
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
            if (!isLast)
              Container(width: 2, height: 40, color: Colors.grey[300]),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getAddressTypeLabel(address.type),
                  style: TextStyle(
                    fontSize: 12,
                    color: _getAddressTypeColor(address.type),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  address.addressText,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (address.latitude != null && address.longitude != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    '${address.latitude!.toStringAsFixed(6)}, ${address.longitude!.toStringAsFixed(6)}',
                    style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpecificDetails() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detalles específicos',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (widget.trip.customTripType == CustomTripType.oneWay)
              ..._buildOneWayDetails(),
            if (widget.trip.customTripType == CustomTripType.round)
              ..._buildRoundDetails(),
            if (widget.trip.customTripType == CustomTripType.tour)
              ..._buildTourDetails(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOneWayDetails() {
    return [
      _buildDetailRow(
        icon: Icons.group_add,
        label: 'Compartir viaje',
        value: widget.trip.allowSharedRide == true ? 'Permitido' : 'No permitido',
        valueColor: widget.trip.allowSharedRide == true ? Colors.green : Colors.orange,
      ),
      const Divider(height: 24),
      _buildDetailRow(
        icon: Icons.lock,
        label: 'Tipo de reserva',
        value: widget.trip.isReserved == true ? 'Reservado (exclusivo)' : 'Disponible',
        valueColor: widget.trip.isReserved == true ? Colors.blue : Colors.grey,
      ),
    ];
  }

  List<Widget> _buildRoundDetails() {
    return [
      _buildDetailRow(
        icon: Icons.access_time,
        label: 'Requiere espera',
        value: widget.trip.requiresWait == true ? 'Sí' : 'No',
        valueColor: widget.trip.requiresWait == true ? Colors.orange : Colors.grey,
      ),
      if (widget.trip.requiresWait == true && widget.trip.waitTimeMinutes != null) ...[
        const Divider(height: 24),
        _buildDetailRow(
          icon: Icons.schedule,
          label: 'Tiempo de espera',
          value: '${widget.trip.waitTimeMinutes} minutos',
          valueColor: Colors.blue,
        ),
      ],
    ];
  }

  List<Widget> _buildTourDetails() {
    return [
      _buildDetailRow(
        icon: Icons.restaurant,
        label: 'Viáticos del conductor',
        value:
            widget.trip.includesDriverExpenses == true ? 'Incluidos' : 'No incluidos',
        valueColor:
            widget.trip.includesDriverExpenses == true ? Colors.green : Colors.grey,
      ),
      const Divider(height: 24),
      _buildDetailRow(
        icon: Icons.calendar_today,
        label: 'Duración del tour',
        value:
            '${widget.trip.rentalDays ?? 1} ${(widget.trip.rentalDays ?? 1) == 1 ? 'día' : 'días'}',
        valueColor: Colors.blue,
      ),
      if (widget.trip.dailyRate != null) ...[
        const Divider(height: 24),
        _buildDetailRow(
          icon: Icons.attach_money,
          label: 'Tarifa por día',
          value: '\$${_formatPrice(widget.trip.dailyRate!)}',
          valueColor: Colors.green,
        ),
      ],
    ];
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildNotesSection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.amber[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.amber[200]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.note, color: Colors.amber[700], size: 20),
                const SizedBox(width: 8),
                Text(
                  'Notas adicionales',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.amber[900],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.trip.notes!,
              style: TextStyle(fontSize: 14, color: Colors.grey[800]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceSection() {
    final totalPrice = widget.trip.totalPrice;
    if (totalPrice == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              _getTripTypeColor(widget.trip.customTripType),
              _getTripTypeColor(widget.trip.customTripType).withOpacity(0.8),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: _getTripTypeColor(widget.trip.customTripType).withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Precio total',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '\$${_formatPrice(totalPrice)}',
                  style: const TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            if (widget.trip.customTripType == CustomTripType.tour &&
                widget.trip.dailyRate != null &&
                widget.trip.rentalDays != null) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '\$${_formatPrice(widget.trip.dailyRate!)} × ${widget.trip.rentalDays} ${widget.trip.rentalDays == 1 ? 'día' : 'días'}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Helpers
  String _getTripTypeTitle() {
    switch (widget.trip.customTripType) {
      case CustomTripType.oneWay:
        return 'Viaje de ida';
      case CustomTripType.round:
        return 'Viaje redondo';
      case CustomTripType.tour:
        return 'Tour';
    }
  }

  IconData _getTripTypeIcon() {
    switch (widget.trip.customTripType) {
      case CustomTripType.oneWay:
        return Icons.arrow_forward;
      case CustomTripType.round:
        return Icons.swap_horiz;
      case CustomTripType.tour:
        return Icons.explore;
    }
  }

  Color _getTripTypeColor(CustomTripType type) {
    switch (type) {
      case CustomTripType.oneWay:
        return Colors.blue;
      case CustomTripType.round:
        return Colors.purple;
      case CustomTripType.tour:
        return Colors.teal;
    }
  }

  String _getStatusText() {
    switch (widget.trip.status) {
      case TripStatus.pending:
        return 'Pendiente';
      case TripStatus.available:
        return 'Disponible';
      case TripStatus.inProgress:
        return 'En progreso';
      case TripStatus.finished:
        return 'Finalizado';
      case TripStatus.cancelled:
        return 'Cancelado';
    }
  }

  IconData _getStatusIcon() {
    switch (widget.trip.status) {
      case TripStatus.pending:
        return Icons.schedule;
      case TripStatus.available:
        return Icons.check_circle;
      case TripStatus.inProgress:
        return Icons.directions_car;
      case TripStatus.finished:
        return Icons.done_all;
      case TripStatus.cancelled:
        return Icons.cancel;
    }
  }

  Color _getStatusColor(TripStatus status) {
    switch (status) {
      case TripStatus.pending:
        return Colors.orange;
      case TripStatus.available:
        return Colors.blue;
      case TripStatus.inProgress:
        return Colors.green;
      case TripStatus.finished:
        return Colors.teal;
      case TripStatus.cancelled:
        return Colors.red;
    }
  }

  Color _getAddressTypeColor(AddressType type) {
    switch (type) {
      case AddressType.pickup:
        return Colors.green;
      case AddressType.delivery:
        return Colors.red;
      case AddressType.waypoint:
        return Colors.blue;
    }
  }

  IconData _getAddressTypeIcon(AddressType type) {
    switch (type) {
      case AddressType.pickup:
        return Icons.location_on;
      case AddressType.delivery:
        return Icons.flag;
      case AddressType.waypoint:
        return Icons.place;
    }
  }

  String _getAddressTypeLabel(AddressType type) {
    switch (type) {
      case AddressType.pickup:
        return 'Punto de recogida';
      case AddressType.delivery:
        return 'Punto de entrega';
      case AddressType.waypoint:
        return 'Punto intermedio';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a', 'es').format(dateTime);
  }

  String _formatPrice(double price) {
    return NumberFormat('#,###', 'es').format(price);
  }
}
