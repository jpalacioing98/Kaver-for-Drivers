import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/elevated_text.dart';
import 'package:kave_for_drivers/pages/parcel/solicitud_card.dart';

import 'package:kave_for_drivers/providers/package_provider.dart';

import 'package:provider/provider.dart';

class SeccionSolicitudes extends StatefulWidget {

  const SeccionSolicitudes({super.key, });

  @override
  State<SeccionSolicitudes> createState() => _SeccionSolicitudesState();
}

class _SeccionSolicitudesState extends State<SeccionSolicitudes> {
  final PageController _pageController = PageController(viewportFraction: 1);
  int _currentPage = 0;
  
  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;
      if (page != _currentPage) {
        setState(() => _currentPage = page);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final packageProvider = Provider.of<PackageProvider>(context);
    print( "paquetes disponibles: ${packageProvider.availablePackages.length}");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Título + contador
        packageProvider.availablePackages.isEmpty
            ? ElevatedText(text: 'Solicitudes')
            : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedText(text: 'Solicitudes'),
                Text(
                  '${_currentPage + 1}/${ packageProvider.availablePackages.length}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
        const SizedBox(height: 12),

        // 🔹 Carrusel horizontal (scroll por item)
         packageProvider.availablePackages.isEmpty
            ? SizedBox(
              height: 150,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Text(
                    'No hay solisitudes disponibles hasta ahora',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
              ),
            )
            : SizedBox(
              height: 290,
              child: PageView.builder(
                controller: _pageController,
                scrollDirection: Axis.horizontal,
                itemCount:  packageProvider.availablePackages.length,
                itemBuilder: (context, index) {
                  final s =  packageProvider.availablePackages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: SolicitudCard(
                      package: s,
                    ),
                  );
                },
              ),
            ),
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
