import 'package:flutter/material.dart';

class TechMeLogo extends StatelessWidget {
  final bool showImage; // Added a flag so you can choose to show just the pills or both
  const TechMeLogo({super.key, this.showImage = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // The Red Pill Logo
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _pill(40),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: _pill(40),
            ),
          ],
        ),
        
        // If showImage is true, show the gray-bordered circular image
        if (showImage) ...[
          const SizedBox(height: 30),
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFF2F2F2), // The Gray color from your design
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  spreadRadius: 2,
                )
              ],
            ),
            child: ClipOval(
              child: Image.network(
                'https://www.google.com/imgres?q=entertainment%20logo&imgurl=https%3A%2F%2F99designs-blog.imgix.net%2Fblog%2Fwp-content%2Fuploads%2F2019%2F04%2Fattachment_63887257-e1553844575635.png%3Fauto%3Dformat%26q%3D60%26fit%3Dmax%26w%3D930&imgrefurl=https%3A%2F%2F99designs.com%2Fblog%2Fcreative-inspiration%2Fentertainment-logos%2F&docid=psuyd8EfiIVcJM&tbnid=Kr8IvQODgHKg8M&vet=12ahUKEwihuKqj-v6SAxX1zAIHHZH4LDQQnPAOegQINBAB..i&w=754&h=754&hcb=2&ved=2ahUKEwihuKqj-v6SAxX1zAIHHZH4LDQQnPAOegQINBAB',
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.image, size: 50, color: Colors.grey),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _pill(double height) {
    return Container(
      width: 15,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFFF5252),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}