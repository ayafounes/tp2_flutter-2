import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measures Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MeasuresConverter(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MeasuresConverter extends StatefulWidget {
  @override
  _MeasuresConverterState createState() => _MeasuresConverterState();
}

class _MeasuresConverterState extends State<MeasuresConverter> {
  TextEditingController _valueController = TextEditingController();
  String _fromUnit = 'kilometers';
  String _toUnit = 'miles';
  String _result = '';

  final List<String> measures = [
    'meters',
    'kilometers',
    'grams',
    'kilograms',
    'feet',
    'miles',
    'pounds (lbs)',
    'ounces'
  ];

  // Unit conversion factors organized by type
  final Map<String, Map<String, double>> _conversionFactors = {
    // Length units (base: meters)
    'length': {
      'meters': 1.0,
      'kilometers': 1000.0,
      'feet': 0.3048,
      'miles': 1609.344,
    },
    // Mass units (base: grams)
    'mass': {
      'grams': 1.0,
      'kilograms': 1000.0,
      'pounds (lbs)': 453.592,
      'ounces': 28.3495,
    },
  };

  // Unit type mapping
  final Map<String, String> _unitTypes = {
    'meters': 'length',
    'kilometers': 'length',
    'feet': 'length',
    'miles': 'length',
    'grams': 'mass',
    'kilograms': 'mass',
    'pounds (lbs)': 'mass',
    'ounces': 'mass',
  };

  @override
  void initState() {
    super.initState();
    _valueController.text = '1000';
  }

  void _convertUnits() {
    double inputValue = double.tryParse(_valueController.text) ?? 0;

    if (inputValue == 0) {
      setState(() {
        _result = '0 $_fromUnit = 0 $_toUnit';
      });
      return;
    }

    String fromType = _unitTypes[_fromUnit]!;
    String toType = _unitTypes[_toUnit]!;

    // Check if units are of the same type
    if (fromType != toType) {
      setState(() {
        _result = 'Cannot convert between different measurement types';
      });
      return;
    }

    // Convert using the appropriate conversion factors
    Map<String, double> factors = _conversionFactors[fromType]!;

    // Convert input to base unit first
    double baseValue = inputValue * factors[_fromUnit]!;

    // Convert from base unit to target unit
    double convertedValue = baseValue / factors[_toUnit]!;

    setState(() {
      _result = '${_valueController.text} $_fromUnit ${_getUnitVerb()} ${convertedValue.toStringAsFixed(3)} $_toUnit';
    });
  }

  String _getUnitVerb() {
    return 'are';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Measures Converter'),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Container(
        color: Colors.grey[100],
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),

              // Value Input Section
              Text(
                'Value',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12),

              TextField(
                controller: _valueController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 8),
                ),
                onChanged: (value) {
                  // Remove auto-conversion, only convert when button is pressed
                },
              ),

              SizedBox(height: 40),

              // From Unit Section
              Text(
                'From',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[400]!, width: 1),
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _fromUnit,
                    isExpanded: true,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.blue,
                      fontWeight: FontWeight.w400,
                    ),
                    items: measures.map((String unit) {
                      return DropdownMenuItem<String>(
                        value: unit,
                        child: Text(unit),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _fromUnit = newValue;
                        });
                        // Remove auto-conversion, only convert when button is pressed
                      }
                    },
                  ),
                ),
              ),

              SizedBox(height: 40),

              // To Unit Section
              Text(
                'To',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[400]!, width: 1),
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _toUnit,
                    isExpanded: true,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.blue,
                      fontWeight: FontWeight.w400,
                    ),
                    items: measures.map((String unit) {
                      return DropdownMenuItem<String>(
                        value: unit,
                        child: Text(unit),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _toUnit = newValue;
                        });
                        // Remove auto-conversion, only convert when button is pressed
                      }
                    },
                  ),
                ),
              ),

              SizedBox(height: 40),

              // Convert Button
              ElevatedButton(
                onPressed: _convertUnits,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  foregroundColor: Colors.black87,
                  elevation: 1,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Text(
                  'Convert',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              SizedBox(height: 30),

              // Result Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                child: Text(
                  _result,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }
}