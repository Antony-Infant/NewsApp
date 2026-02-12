import 'package:flutter/material.dart';

class MyDes extends StatelessWidget {
  final String? des;
  final String? title;
  final String? imageUrl;
  final String? author;
  final String? publishedAt;

  const MyDes({
    super.key,
    this.des,
    this.title,
    this.imageUrl,
    this.author,
    this.publishedAt,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("News Detail"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Image
            imageUrl != null
                ? Image.network(
              imageUrl!,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            )
                : const SizedBox(),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Title
                  Text(
                    title ?? "No Title",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Author & Date
                  Row(
                    children: [
                      Text(
                        author ?? "Unknown Author",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        publishedAt ?? "",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Description
                  Text(
                    des ?? "No Description Available",
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
