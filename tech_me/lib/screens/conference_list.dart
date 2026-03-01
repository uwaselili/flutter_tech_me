import 'package:flutter/material.dart';
import '../widgets/logo.dart';
import 'conference_detail.dart';

class ConferenceListScreen extends StatelessWidget {
  const ConferenceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const TechMeLogo(),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "search...",
                suffixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
          ),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "All Conferences Available",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),

          // Conference List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _buildConferenceCard(
                  context,
                  "Cybersecurity",
                  "2050-06-24",
                  "Ernest Stiedemann",
                  "Kingsport",
                  "Community",
                  "data:image/jpeg;base64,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",
                ),
                _buildConferenceCard(
                  context,
                  "She Can Hark",
                  "1995-10-10",
                  "Rose Lind",
                  "Euless",
                  "Meetup",
                  "https://www.google.com/imgres?q=image%20for%20entertainment&imgurl=https%3A%2F%2Ft3.ftcdn.net%2Fjpg%2F03%2F02%2F18%2F42%2F360_F_302184246_zJGGhQkijqssWwBdyz1Ct4NnjR58Wm1L.jpg&imgrefurl=https%3A%2F%2Fstock.adobe.com%2Fsearch%3Fk%3Dentertainment&docid=HNkMCzxJUG199M&tbnid=9dJTvihUnMIT-M&vet=12ahUKEwj0iO-o-P6SAxVnRP4FHbJfO-0QnPAOegQIMhAB..i&w=642&h=360&hcb=2&ved=2ahUKEwj0iO-o-P6SAxVnRP4FHbJfO-0QnPAOegQIMhAB",
                ),
                _buildConferenceCard(
                  context,
                  "IT essential",
                  "2004-03-02",
                  "Simon Prosacco I",
                  "Santee",
                  "Community",
                  "data:image/jpeg;base64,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",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildConferenceCard(
    BuildContext context,
    String title,
    String date,
    String speaker,
    String venue,
    String type,
    String imageUrl,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ConferenceDetailScreen()),
      ),
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        clipBehavior: Clip.antiAlias, // Clips image to card corners
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fixed Image size
            SizedBox(
              width: 110,
              height: 110,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.broken_image, size: 50),
              ),
            ),
            
            // Expanded allows the text column to only take the remaining width
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      "Speakers: $speaker",
                      style: const TextStyle(color: Colors.blue, fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "Venue: $venue",
                      style: const TextStyle(fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      type,
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}