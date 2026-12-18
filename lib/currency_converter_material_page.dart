import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  @override
  void initState() {
    super.initState();
  }

  double amount = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(
        color: Color.fromARGB(255, 11, 65, 63),
        width: 2.0,
      ),
      borderRadius: BorderRadius.all(Radius.circular(50.0)),
    );
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 66, 153, 146),
      appBar: AppBar(
        title: Center(child: const Text('Currency Converter')),
        backgroundColor: Color.fromARGB(255, 11, 65, 63),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '₹ $amount',
              style: TextStyle(
                fontSize: 40.0,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 11, 65, 63),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: textEditingController,
                style: const TextStyle(color: Color.fromARGB(255, 11, 65, 63)),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter amount in USD',
                  hintStyle: const TextStyle(
                    color: Color.fromARGB(255, 11, 65, 63),
                  ),
                  filled: true,
                  fillColor: const Color.fromARGB(255, 255, 255, 255),
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 2.0),
                    child: Icon(
                      Icons.monetization_on,
                      color: Color.fromARGB(255, 11, 65, 63),
                    ),
                  ),
                  focusedBorder: border,
                  enabledBorder: border,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  amount = double.parse(textEditingController.text) * 92;
                });
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 11, 65, 63),
                fixedSize: const Size(120, 60),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
              child: const Text('Convert'),
            ),
          ],
        ),
      ),
    );
  }
}
