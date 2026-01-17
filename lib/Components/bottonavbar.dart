import 'package:flutter/material.dart';

class DiagonalClipper1 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, 0);
    path.lineTo(size.width * .2, size.height * .3);
    path.lineTo(size.width * .5, size.height * .3);
    path.lineTo(size.width * .5, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class DiagonalClipper2 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width, 0);
    path.lineTo(size.width * .8, size.height * .3);
    path.lineTo(size.width * .5, size.height * .3);
    path.lineTo(size.width * .5, size.height);
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// Painter para dibujar la sombra de toda la forma combinada
class CombinedShadowPainter extends CustomPainter {
  final Color shadowColor;
  final double elevation;

  CombinedShadowPainter({
    this.shadowColor = Colors.black26,
    this.elevation = 8.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    
    // Dibuja la forma completa (combinación de ambos clippers)
    path.moveTo(0, 0);
    path.lineTo(size.width * .2, size.height * .3);
    path.lineTo(size.width * .5, size.height * .3);
    path.lineTo(size.width * .8, size.height * .3);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    
    canvas.drawShadow(path, shadowColor, elevation, false);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CurvedBottomNavBar2 extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onTabTapped;
  const CurvedBottomNavBar2({super.key, required this.selectedIndex, required this.onTabTapped});

  @override
  State<CurvedBottomNavBar2> createState() => _CurvedBottomNavBar2State();
}

class _CurvedBottomNavBar2State extends State<CurvedBottomNavBar2> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Stack(
        alignment: const Alignment(0, 0),
        children: [
          // ---- SOMBRA ÚNICA PARA TODA LA FORMA ----
          Align(
            alignment: const Alignment(0, 1),
            child: CustomPaint(
              size: Size(MediaQuery.of(context).size.width, 100),
              painter: CombinedShadowPainter(
                shadowColor:  const Color.fromARGB(255, 0, 0, 0),
                elevation: 5,
              ),
            ),
          ),

          // ---- CLIP IZQUIERDO ----
          Align(
            alignment: const Alignment(0, 1),
            child: ClipPath(
              clipper: DiagonalClipper1(),
              child: Container(
                height: 70,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomLeft,
                    colors: [
                      Color(0xFFD6AA44),
                      Color(0xFFF07C2E),
                    ],
                    stops: [.4, .9],
                  ),
                ),
              ),
            ),
          ),

          // // ---- CLIP DERECHO ----
          Align(
            alignment: const Alignment(0, 1),
            child: ClipPath(
              clipper: DiagonalClipper2(),
              child: Container(
                height: 70,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFD6AA44),
                      Color(0xFFF07C2E),
                    ],
                    stops: [.4, .9],
                  ),
                ),
              ),
            ),
          ),

          // ---- NAV BAR ----
          Align(
            alignment: const Alignment(0, 1),
            child: CustomButtonNavBar(selectedIndex: widget.selectedIndex, onTabTapped: widget.onTabTapped)
          
          ),
        ],
      ),
    );
  }
}



class CustomButtonNavBar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onTabTapped;

  const CustomButtonNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabTapped,
  });

  @override
  State<CustomButtonNavBar> createState() => _CustomButtonNavBarState();
}

class _CustomButtonNavBarState extends State<CustomButtonNavBar> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavButton(
            index: 0,
            icon: Icons.home_rounded,
            label: 'Inicio',
          ),
          _buildNavButton(
            index: 1,
            icon: Icons.directions_car_rounded,
            label: 'Perfil',
          ),
          _buildNavButton(
            index: 2,
            icon: Icons.inventory_2,
            label: 'Acción',
          ),
          _buildNavButton(
            index: 3,
            icon: Icons.groups_2,
            label: 'Configuración',
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = widget.selectedIndex == index;

    return GestureDetector(
      onTap: () => widget.onTabTapped(index),
     
      child: Container(
         width: MediaQuery.of(context).size.width/4 -10,
         decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(15)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: isSelected ? 30 : 20,
              color: isSelected ? Colors.black54 : Colors.grey[350],
            ),
            
          ],
        ),
      ),
    );
  }
}
