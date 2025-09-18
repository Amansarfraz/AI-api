import 'package:flutter/material.dart';

class PollinationsImageScreen extends StatefulWidget {
  const PollinationsImageScreen({super.key});

  @override
  State<PollinationsImageScreen> createState() =>
      _PollinationsImageScreenState();
}

class _PollinationsImageScreenState extends State<PollinationsImageScreen> {
  final TextEditingController _controller = TextEditingController();
  String? imageUrl;

  void _generateImage() {
    final prompt = _controller.text.trim();
    if (prompt.isNotEmpty) {
      setState(() {
        // Prompt ko URL encoding ke liye convert karna
        imageUrl =
            "https://image.pollinations.ai/prompt/${Uri.encodeComponent(prompt)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Image Generator"),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Prompt Input Box
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Enter your prompt",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _controller.clear(),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Generate Button
            ElevatedButton(
              onPressed: _generateImage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 24,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Generate Image",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Show Generated Image
            if (imageUrl != null)
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    imageUrl!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Text("⚠️ Error loading image"),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
