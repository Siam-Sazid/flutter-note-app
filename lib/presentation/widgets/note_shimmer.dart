import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class NoteShimmer extends StatelessWidget {
  const NoteShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: 6, // Show 6 skeleton cards
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Container(
                width: double.infinity,
                height: 16,
                color: Colors.white,
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Container(
                  width: 200,
                  height: 12,
                  color: Colors.white,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
