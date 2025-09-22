import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CreateChannel extends StatelessWidget {
  const CreateChannel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Channel')),
      body: Center(
        child: Text(
          'Create Channel Screen',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
