// main.dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lottie Color Editor',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: LottieColorEditor(),
    );
  }
}

// Clase para los temas de colores
class CarTheme {
  final String name;
  final String emoji;
  final Color carroceria;
  final Color detalleVerde;
  final Color parteDelantera;
  final Color ventanas;
  final Color detallesNegros;
  final Color ruedas;
  final Color ruedasGris;
  final Color lineaSuelo;

  CarTheme({
    required this.name,
    required this.emoji,
    required this.carroceria,
    required this.detalleVerde,
    required this.parteDelantera,
    required this.ventanas,
    required this.detallesNegros,
    required this.ruedas,
    required this.ruedasGris,
    required this.lineaSuelo,
  });
}

class LottieColorEditor extends StatefulWidget {
  const LottieColorEditor({super.key});

  @override
  _LottieColorEditorState createState() => _LottieColorEditorState();
}

class _LottieColorEditorState extends State<LottieColorEditor> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Colores personalizables
  Color carroceriaColor = Color(0xFF136C49);
  Color detalleVerdeColor = Color(0xFF17CB82);
  Color parteDelanteraColor = Color(0xFFDF496B);
  Color ventanasColor = Color(0xFFFAFAFA);
  Color detallesNegrosColor = Color(0xFF0D0D0D);
  Color ruedasColor = Color(0xFF9CD3ED);
  Color ruedasGrisColor = Color(0xFF373938);
  Color lineaSueloColor = Color(0xFF1B1D1C);

  Map<String, dynamic>? _modifiedLottie;
  bool _isLoading = true;

  // Temas predefinidos
  final List<CarTheme> themes = [
    CarTheme(
      name: 'Clásico Negro',
      emoji: '⚫',
      carroceria: Color(0xFF1a1a1a),
      detalleVerde: Color(0xFF2d2d2d),
      parteDelantera: Color(0xFF0a0a0a),
      ventanas: Color(0xFF333333),
      detallesNegros: Color(0xFF000000),
      ruedas: Color(0xFF4a4a4a),
      ruedasGris: Color(0xFF1a1a1a),
      lineaSuelo: Color(0xFF0d0d0d),
    ),
    CarTheme(
      name: 'Blanco Elegante',
      emoji: '⚪',
      carroceria: Color(0xFFf5f5f5),
      detalleVerde: Color(0xFFe0e0e0),
      parteDelantera: Color(0xFFcccccc),
      ventanas: Color(0xFF87CEEB),
      detallesNegros: Color(0xFF333333),
      ruedas: Color(0xFFbdbdbd),
      ruedasGris: Color(0xFF616161),
      lineaSuelo: Color(0xFF9e9e9e),
    ),
    CarTheme(
      name: 'Azul Océano',
      emoji: '🔵',
      carroceria: Color(0xFF1565C0),
      detalleVerde: Color(0xFF42A5F5),
      parteDelantera: Color(0xFF0D47A1),
      ventanas: Color(0xFFB3E5FC),
      detallesNegros: Color(0xFF01579B),
      ruedas: Color(0xFF64B5F6),
      ruedasGris: Color(0xFF1976D2),
      lineaSuelo: Color(0xFF0D47A1),
    ),
    CarTheme(
      name: 'Rojo Deportivo',
      emoji: '🔴',
      carroceria: Color(0xFFD32F2F),
      detalleVerde: Color(0xFFFF5252),
      parteDelantera: Color(0xFFB71C1C),
      ventanas: Color(0xFF263238),
      detallesNegros: Color(0xFF000000),
      ruedas: Color(0xFF212121),
      ruedasGris: Color(0xFF424242),
      lineaSuelo: Color(0xFF1a1a1a),
    ),
    CarTheme(
      name: 'Amarillo Taxi',
      emoji: '🟡',
      carroceria: Color(0xFFFFD600),
      detalleVerde: Color(0xFFFFEA00),
      parteDelantera: Color(0xFFFFC107),
      ventanas: Color(0xFF37474F),
      detallesNegros: Color(0xFF000000),
      ruedas: Color(0xFF616161),
      ruedasGris: Color(0xFF212121),
      lineaSuelo: Color(0xFF424242),
    ),
    CarTheme(
      name: 'Verde Esmeralda',
      emoji: '🟢',
      carroceria: Color(0xFF00796B),
      detalleVerde: Color(0xFF26A69A),
      parteDelantera: Color(0xFF004D40),
      ventanas: Color(0xFFB2DFDB),
      detallesNegros: Color(0xFF1a1a1a),
      ruedas: Color(0xFF4DB6AC),
      ruedasGris: Color(0xFF00695C),
      lineaSuelo: Color(0xFF004D40),
    ),
    CarTheme(
      name: 'Púrpura Real',
      emoji: '🟣',
      carroceria: Color(0xFF6A1B9A),
      detalleVerde: Color(0xFF9C27B0),
      parteDelantera: Color(0xFF4A148C),
      ventanas: Color(0xFFE1BEE7),
      detallesNegros: Color(0xFF1a1a1a),
      ruedas: Color(0xFFBA68C8),
      ruedasGris: Color(0xFF7B1FA2),
      lineaSuelo: Color(0xFF4A148C),
    ),
    CarTheme(
      name: 'Naranja Fuego',
      emoji: '🟠',
      carroceria: Color(0xFFE64A19),
      detalleVerde: Color(0xFFFF7043),
      parteDelantera: Color(0xFFBF360C),
      ventanas: Color(0xFF263238),
      detallesNegros: Color(0xFF000000),
      ruedas: Color(0xFF424242),
      ruedasGris: Color(0xFF212121),
      lineaSuelo: Color(0xFF1a1a1a),
    ),
    CarTheme(
      name: 'Gris Titanio',
      emoji: '⚪',
      carroceria: Color(0xFF607D8B),
      detalleVerde: Color(0xFF78909C),
      parteDelantera: Color(0xFF455A64),
      ventanas: Color(0xFFCFD8DC),
      detallesNegros: Color(0xFF263238),
      ruedas: Color(0xFF90A4AE),
      ruedasGris: Color(0xFF546E7A),
      lineaSuelo: Color(0xFF37474F),
    ),
    CarTheme(
      name: 'Rosa Chicle',
      emoji: '🌸',
      carroceria: Color(0xFFEC407A),
      detalleVerde: Color(0xFFF48FB1),
      parteDelantera: Color(0xFFC2185B),
      ventanas: Color(0xFFFCE4EC),
      detallesNegros: Color(0xFF880E4F),
      ruedas: Color(0xFFF06292),
      ruedasGris: Color(0xFFAD1457),
      lineaSuelo: Color(0xFF880E4F),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadAndModifyLottie();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _applyTheme(CarTheme theme) {
    setState(() {
      carroceriaColor = theme.carroceria;
      detalleVerdeColor = theme.detalleVerde;
      parteDelanteraColor = theme.parteDelantera;
      ventanasColor = theme.ventanas;
      detallesNegrosColor = theme.detallesNegros;
      ruedasColor = theme.ruedas;
      ruedasGrisColor = theme.ruedasGris;
      lineaSueloColor = theme.lineaSuelo;
    });
    _loadAndModifyLottie();
  }

  Future<void> _loadAndModifyLottie() async {
    setState(() => _isLoading = true);
    
    try {
      String jsonString = await rootBundle.loadString('assets/lottie/car.json');
      Map<String, dynamic> lottieJson = json.decode(jsonString);
      
      _modifyColors(lottieJson);
      
      setState(() {
        _modifiedLottie = lottieJson;
        _isLoading = false;
      });
    } catch (e) {
      print('Error al cargar Lottie: $e');
      setState(() => _isLoading = false);
    }
  }

  bool _colorsMatch(List<double> c1, List<double> c2) {
    const tolerance = 0.01;
    if (c1.length < 3 || c2.length < 3) return false;
    return (c1[0] - c2[0]).abs() < tolerance &&
           (c1[1] - c2[1]).abs() < tolerance &&
           (c1[2] - c2[2]).abs() < tolerance;
  }

  List<double> colorToArray(Color color) {
    return [
      color.red / 255.0,
      color.green / 255.0,
      color.blue / 255.0
    ];
  }

  void _processShapeGroup(Map<String, dynamic> shape) {
    if (shape['it'] != null) {
      for (var item in shape['it']) {
        if (item['ty'] == 'fl' || item['ty'] == 'st') {
          if (item['c'] != null && item['c']['k'] != null) {
            List<double> currentColor = List<double>.from(item['c']['k']);
            
            if (_colorsMatch(currentColor, [0.0745, 0.4235, 0.2863])) {
              item['c']['k'] = colorToArray(carroceriaColor);
            }
            else if (_colorsMatch(currentColor, [0.0902, 0.7961, 0.5098])) {
              item['c']['k'] = colorToArray(detalleVerdeColor);
            }
            else if (_colorsMatch(currentColor, [0.8745, 0.2863, 0.4196])) {
              item['c']['k'] = colorToArray(parteDelanteraColor);
            }
            else if (_colorsMatch(currentColor, [0.9804, 0.9804, 0.9804])) {
              item['c']['k'] = colorToArray(ventanasColor);
            }
            else if (_colorsMatch(currentColor, [0.051, 0.051, 0.051])) {
              item['c']['k'] = colorToArray(detallesNegrosColor);
            }
            else if (_colorsMatch(currentColor, [0.6118, 0.8275, 0.9294])) {
              item['c']['k'] = colorToArray(ruedasColor);
            }
            else if (_colorsMatch(currentColor, [0.2157, 0.2235, 0.2196])) {
              item['c']['k'] = colorToArray(ruedasGrisColor);
            }
            else if (_colorsMatch(currentColor, [0.3569, 0.3412, 0.3451])) {
              item['c']['k'] = colorToArray(ruedasGrisColor);
            }
            else if (_colorsMatch(currentColor, [0.1059, 0.1137, 0.1098])) {
              item['c']['k'] = colorToArray(lineaSueloColor);
            }
          }
        }
        
        if (item['it'] != null) {
          _processShapeGroup(item);
        }
      }
    }
  }

  void _processLayers(List<dynamic> layers, Map<String, dynamic> lottieJson) {
    for (var layer in layers) {
      if (layer['shapes'] != null) {
        for (var shape in layer['shapes']) {
          _processShapeGroup(shape);
        }
      }
      
      if (layer['refId'] != null && lottieJson['assets'] != null) {
        for (var asset in lottieJson['assets']) {
          if (asset['id'] == layer['refId'] && asset['layers'] != null) {
            _processLayers(asset['layers'], lottieJson);
          }
        }
      }
    }
  }

  void _modifyColors(Map<String, dynamic> lottieJson) {
    if (lottieJson['layers'] != null) {
      _processLayers(lottieJson['layers'], lottieJson);
    }
  }

  void _showColorPicker(String title, Color currentColor, Function(Color) onColorChanged) {
    Color pickerColor = currentColor;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: pickerColor,
              onColorChanged: (Color color) {
                pickerColor = color;
              },
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancelar'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: Text('Aplicar'),
              onPressed: () {
                onColorChanged(pickerColor);
                Navigator.of(context).pop();
                _loadAndModifyLottie();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Editor de Colores Lottie'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.palette), text: 'Temas'),
            Tab(icon: Icon(Icons.tune), text: 'Personalizar'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Área de animación
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade400, Colors.cyan.shade300],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: _isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : _modifiedLottie != null
                    ? Lottie.memory(
                        Uint8List.fromList(
                          utf8.encode(json.encode(_modifiedLottie)),
                        ),
                        repeat: true,
                        fit: BoxFit.contain,
                      )
                    : Center(
                        child: Text(
                          'Error al cargar animación',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
          ),
          
          // Contenido de las pestañas
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildThemesTab(),
                _buildCustomizeTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemesTab() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          '🎨 Selecciona un Tema',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.teal.shade700,
          ),
        ),
        SizedBox(height: 16),
        ...themes.map((theme) => _buildThemeCard(theme)).toList(),
      ],
    );
  }

  Widget _buildThemeCard(CarTheme theme) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () => _applyTheme(theme),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    theme.emoji,
                    style: TextStyle(fontSize: 32),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      theme.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                ],
              ),
              SizedBox(height: 12),
              // Paleta de colores del tema
              Row(
                children: [
                  _buildColorCircle(theme.carroceria),
                  _buildColorCircle(theme.detalleVerde),
                  _buildColorCircle(theme.parteDelantera),
                  _buildColorCircle(theme.ventanas),
                  _buildColorCircle(theme.ruedas),
                  _buildColorCircle(theme.ruedasGris),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorCircle(Color color) {
    return Container(
      width: 32,
      height: 32,
      margin: EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade300, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomizeTab() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          '🎨 Personaliza los Colores',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.teal.shade700,
          ),
        ),
        SizedBox(height: 16),
        
        _buildColorCard(
          '🚗 Carrocería',
          'Verde oscuro del cuerpo del carro',
          carroceriaColor,
          (c) => setState(() => carroceriaColor = c),
        ),
        
        _buildColorCard(
          '✨ Detalle Verde',
          'Verde brillante decorativo',
          detalleVerdeColor,
          (c) => setState(() => detalleVerdeColor = c),
        ),
        
        _buildColorCard(
          '🎨 Parte Delantera',
          'Color rojo/rosa del frente',
          parteDelanteraColor,
          (c) => setState(() => parteDelanteraColor = c),
        ),
        
        _buildColorCard(
          '🪟 Ventanas',
          'Color de las ventanas',
          ventanasColor,
          (c) => setState(() => ventanasColor = c),
        ),
        
        _buildColorCard(
          '⚫ Detalles Oscuros',
          'Detalles negros del carro',
          detallesNegrosColor,
          (c) => setState(() => detallesNegrosColor = c),
        ),
        
        _buildColorCard(
          '🔵 Ruedas',
          'Color azul de las ruedas',
          ruedasColor,
          (c) => setState(() => ruedasColor = c),
        ),
        
        _buildColorCard(
          '⚙️ Centro de Ruedas',
          'Color gris del centro',
          ruedasGrisColor,
          (c) => setState(() => ruedasGrisColor = c),
        ),
        
        _buildColorCard(
          '➖ Línea del Suelo',
          'Color de la línea de la carretera',
          lineaSueloColor,
          (c) => setState(() => lineaSueloColor = c),
        ),
        
        SizedBox(height: 16),
        
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              carroceriaColor = Color(0xFF136C49);
              detalleVerdeColor = Color(0xFF17CB82);
              parteDelanteraColor = Color(0xFFDF496B);
              ventanasColor = Color(0xFFFAFAFA);
              detallesNegrosColor = Color(0xFF0D0D0D);
              ruedasColor = Color(0xFF9CD3ED);
              ruedasGrisColor = Color(0xFF373938);
              lineaSueloColor = Color(0xFF1B1D1C);
            });
            _loadAndModifyLottie();
          },
          icon: Icon(Icons.refresh),
          label: Text('Restablecer Colores'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            padding: EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildColorCard(
    String title,
    String subtitle,
    Color color,
    Function(Color) onColorChanged,
  ) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _showColorPicker(title, color, onColorChanged),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '#${color.value.toRadixString(16).substring(2).toUpperCase()}',
                      style: TextStyle(
                        fontSize: 11,
                        fontFamily: 'monospace',
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              
              Icon(
                Icons.palette,
                color: Colors.teal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}