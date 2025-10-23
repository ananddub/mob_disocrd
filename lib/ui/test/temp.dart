import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

class CounterWidgetTest extends StatelessWidget {
  final searchSubject = BehaviorSubject<String>.seeded('');
  final items = [
    'Apple',
    'Banana',
    'Orange',
    'Mango',
    'Grapes',
    'Pineapple',
    'Watermelon',
    'Strawberry',
    'Cherry',
    'Peach',
  ];

  CounterWidgetTest({super.key});

  @override
  Widget build(BuildContext context) {
    final filteredItemsStream = searchSubject.stream.distinct().map(
      (query) => items
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList(),
    );

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            TextField(
              decoration: InputDecoration(
                labelText: 'Search',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => searchSubject.add(value),
            ),
            SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<List<String>>(
                stream: filteredItemsStream,
                builder: (context, snapshot) {
                  final filteredItems = snapshot.data ?? items;
                  if (filteredItems.isEmpty) {
                    return Center(child: Text('No results found.'));
                  }
                  return ListView.builder(
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      return ListTile(title: Text(filteredItems[index]));
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
