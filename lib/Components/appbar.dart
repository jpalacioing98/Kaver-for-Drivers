import 'package:flutter/material.dart';
import 'package:kave_for_drivers/pages/profile/profile_screen.dart';
import 'package:kave_for_drivers/providers/user_provider.dart';
import 'package:provider/provider.dart';

class DiagonalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);
    path.lineTo(size.width * .12, size.height - 5);
    path.lineTo(size.width, size.height - 70);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// Painter para la sombra del AppBar
class AppBarShadowPainter extends CustomPainter {
  final Color shadowColor;
  final double elevation;

  AppBarShadowPainter({
    this.shadowColor = Colors.black26,
    this.elevation = 8.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);
    path.lineTo(size.width * .12, size.height - 5);
    path.lineTo(size.width, size.height - 70);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawShadow(path, shadowColor, elevation, true);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ClipPathAppBar1 extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final String title;
  final VoidCallback onNotificationPressed;
  const ClipPathAppBar1({
    super.key,
    this.height = 180,
    this.title = 'Inicio',
    required this.onNotificationPressed,
  });

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
  final user = userProvider.user;
    return Container(
      color: Colors.transparent,
      height: height,
      child: Stack(
        children: [
          // ---- SOMBRA DEL APPBAR ----
          CustomPaint(
            size: Size(MediaQuery.of(context).size.width, height),
            painter: AppBarShadowPainter(
              shadowColor: Colors.black54,
              elevation: 5,
            ),
          ),

          // ---- CLIP DEL APPBAR ----
          ClipPath(
            clipper: DiagonalClipper(),
            child: Container(
              height: height,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFD6AA44), Color(0xFFF07C2E)],
                ),
              ),
            ),
          ),

          Positioned(
            left: 16,
            top: 40,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProfileScreen()),
                    );
                  },
                  child: const CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage('https://picsum.photos/200'),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user!.fullName,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    Text(
                       user.status.toUpperCase(),
                      style: const TextStyle(color: Colors.black54, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            left: 20,
            bottom: 25,
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Positioned(
            right: 8,
            top: 36,
            child: IconButton(
              onPressed: onNotificationPressed,
              icon: const Icon(Icons.notifications_none, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
