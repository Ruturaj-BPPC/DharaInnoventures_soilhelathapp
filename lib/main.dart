import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const DharaInnoventuresApp());
}

class DharaInnoventuresApp extends StatelessWidget {
  const DharaInnoventuresApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DharaInnoventures',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _soilTypeController = TextEditingController();
  final TextEditingController _landAreaController = TextEditingController();
  final TextEditingController _cropController = TextEditingController();

  String soilType = '';
  String landArea = '';
  String cropGrown = '';

  static const _keySoilType = 'soilType';
  static const _keyLandArea = 'landArea';
  static const _keyCropGrown = 'cropGrown';

  @override
  void initState() {
    super.initState();
    _loadFieldDetails();
  }

  @override
  void dispose() {
    _soilTypeController.dispose();
    _landAreaController.dispose();
    _cropController.dispose();
    super.dispose();
  }

  Future<void> _loadFieldDetails() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      soilType = prefs.getString(_keySoilType) ?? '';
      landArea = prefs.getString(_keyLandArea) ?? '';
      cropGrown = prefs.getString(_keyCropGrown) ?? '';
    });

    if (soilType.isEmpty || landArea.isEmpty || cropGrown.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _askForFieldDetails();
      });
    }
  }

  Future<void> _saveFieldDetails() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keySoilType, soilType);
    await prefs.setString(_keyLandArea, landArea);
    await prefs.setString(_keyCropGrown, cropGrown);
  }

  void _askForFieldDetails() {
    _soilTypeController.text = soilType;
    _landAreaController.text = landArea;
    _cropController.text = cropGrown;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Field Details'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _soilTypeController,
                decoration: const InputDecoration(
                  labelText: 'Soil type',
                  hintText: 'Red, black, alluvial, sandy…',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _landAreaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Land area',
                  hintText: 'e.g. 2 acres / 1.5 ha',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _cropController,
                decoration: const InputDecoration(
                  labelText: 'Crop grown',
                  hintText: 'e.g. Cotton, paddy, maize',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                soilType = _soilTypeController.text.trim();
                landArea = _landAreaController.text.trim();
                cropGrown = _cropController.text.trim();
              });
              _saveFieldDetails();
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showAboutUs() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About DharaInnoventures'),
        content: const Text(
          'DharaInnoventures builds affordable soil health solutions for '
              'farmers, combining in‑field sensing with agronomy knowledge to '
              'give clear, actionable recommendations.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showGeneralInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('General Info'),
        content: Text(
          'Soil type: ${soilType.isEmpty ? 'Not provided' : soilType}\n'
              'Land area: ${landArea.isEmpty ? 'Not provided' : landArea}\n'
              'Crop grown: ${cropGrown.isEmpty ? 'Not provided' : cropGrown}\n\n'
              'These details are used along with sensor readings to customise '
              'fertilizer and irrigation suggestions for your field.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _askForFieldDetails();
            },
            child: const Text('Edit details'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/plant_soil_interactions.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('DharaInnoventures'),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About us',
            onPressed: _showAboutUs,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              const SizedBox(height: 32),
              CircleAvatar(
                radius: 48,
                backgroundColor: Colors.transparent,
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/logo.jpeg',
                    fit: BoxFit.cover,
                    width: 96,
                    height: 96,
                  ),
                ),
              ),

              const SizedBox(height: 16),
              const Text(
                'Welcome to DharaInnoventures',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter your field details once, and see them reflected in the '
                    'soil health insights.',
                textAlign: TextAlign.center,
              ),

// push buttons a bit further down
              const SizedBox(height: 120),

// General Info button (now white like Soil Health)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                  ),
                  onPressed: _showGeneralInfo,
                  child: const Text('General Info (Field Details)'),
                ),
              ),
              const SizedBox(height: 80),

// Check Soil Health button (unchanged style)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.science),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SoilHealthScreen(
                          soilType: soilType,
                          landArea: landArea,
                          cropGrown: cropGrown,
                        ),
                      ),
                    );
                  },
                  label: const Text('Check Soil Health'),
                ),
              ),

              const Spacer(),

            ],
          ),
        ),
      ),
    );
  }
}

class SoilHealthScreen extends StatelessWidget {
  final String soilType;
  final String landArea;
  final String cropGrown;

  const SoilHealthScreen({
    super.key,
    required this.soilType,
    required this.landArea,
    required this.cropGrown,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Soil Health Parameters'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'Field Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Soil type: ${soilType.isEmpty ? 'Not provided' : soilType}'),
            const SizedBox(height: 4),
            Text('Land area: ${landArea.isEmpty ? 'Not provided' : landArea}'),
            const SizedBox(height: 4),
            Text('Crop grown: ${cropGrown.isEmpty ? 'Not provided' : cropGrown}'),
            const SizedBox(height: 24),
            const Text(
              'Current Sample',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text('pH: 6.8 (Optimal for most crops)'),
            const SizedBox(height: 8),
            const Text('Soil Moisture: 23 %'),
            const SizedBox(height: 8),
            const Text('Organic Carbon: 0.9 %'),
            const SizedBox(height: 8),
            const Text('Nitrogen (N): 110 kg/ha'),
            const SizedBox(height: 8),
            const Text('Phosphorus (P): 24 kg/ha'),
            const SizedBox(height: 8),
            const Text('Potassium (K): 180 kg/ha'),
            const SizedBox(height: 24),
            const Text(
              'Note: Values above are placeholders. '
                  'Later, they will be filled from your device readings.',
            ),
          ],
        ),
      ),
    );
  }
}
