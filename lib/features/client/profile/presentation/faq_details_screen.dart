import 'package:flutter/material.dart';

class FaqDetailSheetScreen extends StatelessWidget {
  const FaqDetailSheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: true,
      initialChildSize: 1.0,
      maxChildSize: 1.0,
      minChildSize: 0.25,
      builder: (context, scrollController) {
        return Column(
          children: [
            // Default drag indicator (optional visual)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Can we do surgeries through the application',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Surgeries cannot be performed through the app itself. However, after an online consultation, if the doctor determines that a surgical procedure is necessary, they may refer you to an in-person facility or, in some cases, arrange for a home visit depending on the type of procedure and medical feasibility.',
                      style: TextStyle(fontSize: 16),
                    ),
                    // Add more widgets as needed
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
