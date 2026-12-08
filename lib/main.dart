// Lab L3 · registration form.
//
// Event flow you will build (Steps 3–5):
//   onPressed → _register() → validate() → every validator
//     invalid: red messages under the fields
//     valid:   setState(_count++), SnackBar 'Registered: <name> (<id>)', clear

import 'package:flutter/material.dart';
import 'validators.dart';

void main() => runApp(const RegisterApp());

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Lab L3',
      home: RegisterPage(),
    );
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Form key
  final _formKey = GlobalKey<FormState>();

  // Text editing controllers
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();

  // Registration counter
  int _count = 0;

  // Register function
  void _register() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final name = _name.text.trim();
    final id = _id.text.trim();

    setState(() {
      _count++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Registered: $name ($id)'),
      ),
    );

    // Clear all fields
    _name.clear();
    _id.clear();
    _email.clear();
    _year.clear();
  }

  // Dispose controllers
  @override
  void dispose() {
    _name.dispose();
    _id.dispose();
    _email.dispose();
    _year.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L3 · 67116053'),
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Name
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              validator: validateName,
            ),

            const SizedBox(height: 16),

            // Student ID
            TextFormField(
              controller: _id,
              decoration: const InputDecoration(
                labelText: 'Student ID',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: validateStudentId,
            ),

            const SizedBox(height: 16),

            // Email
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: validateEmail,
            ),

            const SizedBox(height: 16),

            // Year
            TextFormField(
              controller: _year,
              decoration: const InputDecoration(
                labelText: 'Year',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: validateYear,
            ),

            const SizedBox(height: 16),

            // Register button
            FilledButton(
              onPressed: _register,
              child: const Text('Register'),
            ),

            const SizedBox(height: 16),

            // Registration count
            Text('Registered: $_count'),
          ],
        ),
      ),
    );
  }
}
