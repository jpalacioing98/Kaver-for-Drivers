import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';

class NotificationDrawer extends StatelessWidget {
  const NotificationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.85,
      elevation: 200,
     surfaceTintColor: Color(0xFFF0F2F5),
      shadowColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          bottomLeft: Radius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Encabezado
          Container(
            height: 100,
            decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFD6AA44), Color(0xFFF07C2E)],
            ),
          ),
            child: Padding(
              padding: const EdgeInsets.only(top: 50,left: 15,right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Notificaciones',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
      
          // Scroll general de las secciones
          Expanded(
            child: SingleChildScrollView(
              child: Padding(

                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    NotificationSection(
                      title: 'No Leídas',
                      notifications: [
                        NotificationItemData(
                          title: 'Nuevo viaje disponible',
                          subtitle: 'Ruta: Ciudad A - Ciudad B',
                          date: '12 de mayo, 10:30 AM',
                          icon: Icons.directions_car,
                          unread: true,
                        ),
                         NotificationItemData(
                          title: 'Nuevo viaje disponible',
                          subtitle: 'Ruta: Ciudad A - Ciudad B',
                          date: '12 de mayo, 10:30 AM',
                          icon: Icons.directions_car,
                          unread: true,
                        ),
                         NotificationItemData(
                          title: 'Nuevo viaje disponible',
                          subtitle: 'Ruta: Ciudad A - Ciudad B',
                          date: '12 de mayo, 10:30 AM',
                          icon: Icons.directions_car,
                          unread: true,
                        ),
                        NotificationItemData(
                          title: 'Encomienda asignada',
                          subtitle: 'Código: #EN5678',
                          date: '11 de mayo, 3:15 PM',
                          icon: Icons.local_shipping,
                          unread: true,
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    NotificationSection(
                      title: 'Anteriores',
                      notifications: [
                        NotificationItemData(
                          title: 'Viaje completado',
                          subtitle: '¡Buen trabajo!',
                          date: '10 de mayo, 8:00 AM',
                          icon: Icons.check_circle,
                        ),
                        NotificationItemData(
                          title: 'Cambio de estado en encomienda',
                          subtitle: 'Entregada',
                          date: '9 de mayo, 11:45 AM',
                          icon: Icons.inventory_2,
                        ),
                        NotificationItemData(
                          title: 'Nuevo viaje disponible',
                          subtitle: 'Ruta: Ciudad C - Ciudad D',
                          date: '8 de mayo, 2:00 PM',
                          icon: Icons.directions_car,
                        ),
                        NotificationItemData(
                          title: 'Encomienda asignada',
                          subtitle: 'Código: #EN1234',
                          date: '7 de mayo, 9:30 AM',
                          icon: Icons.local_shipping,
                        ),
                      ],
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

class NotificationSection extends StatelessWidget {
  final String title;
  final List<NotificationItemData> notifications;

  const NotificationSection({
    super.key,
    required this.title,
    required this.notifications,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        Column(
          children: notifications
              .map((n) => NotificationItem(
                    data: n,
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class NotificationItem extends StatelessWidget {
  final NotificationItemData data;

  const NotificationItem({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: data.unread
            ?  lightenColor(Color(0xFFF0B52D), 0.25)
            : lightenColor(Color(0xFFF0B52D), 0.35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: lightenColor(Color(0xFFF0B52D), 0.15)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(data.icon, color: Colors.grey[700], size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  data.subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (data.unread)
            const Padding(
              padding: EdgeInsets.only(top: 8.0),
              child: CircleAvatar(
                radius: 5,
                backgroundColor: Colors.amber,
              ),
            ),
        ],
      ),
    );
  }
}

class NotificationItemData {
  final String title;
  final String subtitle;
  final String date;
  final IconData icon;
  final bool unread;

  const NotificationItemData({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.icon,
    this.unread = false,
  });
}
