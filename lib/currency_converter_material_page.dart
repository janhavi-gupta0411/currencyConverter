import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatelessWidget {
  const CurrencyConverterMaterialPage({super.key});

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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              '0',
              style: TextStyle(
                fontSize: 40.0,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 11, 65, 63),
              ),
            ),
            TextField(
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
          ],
        ),
      ),
    );
  }
}
