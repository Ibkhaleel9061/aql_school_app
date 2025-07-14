import 'package:aql_school_app/constants/colors.dart';
import 'package:aql_school_app/constants/group_gridviewlist.dart';
import 'package:aql_school_app/screens/main_stream/widget/StreamBar.dart';
import 'package:aql_school_app/widgets/searchBar.dart';
import 'package:flutter/material.dart';

class Streams extends StatelessWidget {
  const Streams({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample data
    final List<Map<String, dynamic>> items = [
      {'image': upseusc, 'title': 'UPSC CSE', 'color': AppColors.cyan},
      {'image': neet, 'title': 'NEET', 'color': AppColors.pink},
      {'image': jee, 'title': 'JEE', 'color': AppColors.pink},
      {'image': cat, 'title': 'CAT', 'color': AppColors.cyan},
      {'image': gate, 'title': 'GATE', 'color': AppColors.cyan},
      {'image': jee, 'title': 'SSC', 'color': AppColors.cyan},
      {'image': cat, 'title': 'IIMA', 'color': AppColors.cyan},
      {'image': jee, 'title': 'JEE', 'color': AppColors.pink},
    ];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Main Stream bar
            Streambar(),

            // SearchBar - Modified to work in Column
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SearchBarx(onChanged: (value) {}),
            ),

            // GridView
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 165 / 145,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Card(
                    color: item['color'],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    elevation: 0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(item['image']!, height: 56),
                        const SizedBox(height: 8.0),
                        Text(
                          item['title']!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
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
