import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'BookDetailScreen.dart';

class StackScreen extends StatefulWidget {
  const StackScreen({super.key});

  @override
  State<StackScreen> createState() => _StackScreenState();
}

class _StackScreenState extends State<StackScreen> {
  List<Map<String, String>> books = [
    {'title': 'I Love You Since 1892', 'image': 'assets/Read/ilys1892.png'},
    {'title': 'Dosage of Serotonin', 'image': 'assets/Read/dos.png'},
    {'title': 'Mistakes We Can\'t Laugh About', 'image': 'assets/Read/mwcla.png'},
    {'title': 'Six of Crows', 'image': 'assets/Read/soc.png'},
    {'title': 'Crooked Kingdom', 'image': 'assets/Read/ck.png'},
    {'title': 'Babel', 'image': 'assets/Read/babel.png'},
    {'title': 'Dead Poets Society', 'image': 'assets/Read/dps.png'},
    {'title': 'When the Elephant Dances', 'image': 'assets/Read/elephant.png'},
    {'title': 'The Red Palace', 'image': 'assets/Read/redpalace.png'},
  ];

  Future<void> _openBookDetail(BuildContext context, int index) async {
    final book = books[index];
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookDetailScreen(
          title: book['title']!,
          author: getAuthorForBook(book['title']!),
          image: book['image']!,
          pages: getPagesForBook(book['title']!),
          language: "English",
          description: getDescriptionForBook(book['title']!),
          onBack: () => Navigator.pop(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🌈 Gradient background (same as palette)
    final Gradient gradient = const LinearGradient(
      colors: [
        Color(0xFFFF94B2),
        Color(0xFFF24455),
        Color(0xFFE5203A),
        Color(0xFF660F24),
        Color(0xFF2B0013),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              // ✅ LOGO — same as in BookHomeScreen (BooksPageContent)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "ReadN'Reflect",
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              Container(height: 2, width: double.infinity, color: Colors.white),
              const SizedBox(height: 6),

              // 📖 Section Title
              const Text(
                'READ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 6),
              Container(height: 2, width: double.infinity, color: Colors.white),
              const SizedBox(height: 10),

              // 📚 Grid of Books
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.builder(
                    itemCount: books.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                      childAspectRatio: 0.6,
                    ),
                    itemBuilder: (context, index) {
                      final book = books[index];
                      return GestureDetector(
                        onTap: () => _openBookDetail(context, index),
                        child: Column(
                          children: [
                            // 🌸 White rounded note card for book
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFF94B2).withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: const Offset(2, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  book['image']!,
                                  height: 175,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: 100,
                              child: Text(
                                book['title']!,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔎 Helper functions (same backend logic)
String getAuthorForBook(String title) {
  switch (title) {
    case 'I Love You Since 1892':
      return 'Binibining Mia';
    case 'Dosage of Serotonin':
      return 'Inksteady';
    case 'Mistakes We Can\'t Laugh About':
      return 'Inksteady';
    case 'Six of Crows':
      return 'Leigh Bardugo';
    case 'Crooked Kingdom':
      return 'Leigh Bardugo';
    case 'Babel':
      return 'R.F. Kuang';
    case 'Dead Poets Society':
      return 'N.H. Kleinbaum';
    case 'When the Elephant Dances':
      return 'Tess Uriza Holthe';
    case 'The Red Palace':
      return 'June Hur';
    default:
      return 'Unknown Author';
  }
}

int getPagesForBook(String title) {
  switch (title) {
    case 'I Love You Since 1892':
      return 480;
    case 'Dosage of Serotonin':
      return 600;
    case 'Mistakes We Can\'t Laugh About':
      return 800;
    case 'Six of Crows':
      return 480;
    case 'Crooked Kingdom':
      return 576;
    case 'Babel':
      return 560;
    case 'Dead Poets Society':
      return 176;
    case 'When the Elephant Dances':
      return 384;
    case 'The Red Palace':
      return 352;
    default:
      return 300;
  }
}

String getDescriptionForBook(String title) {
  switch (title) {
    case 'I Love You Since 1892':
      return "Tells the story of Carmela Isabella, a modern-day woman who travels back in time to 1892 Spanish colonial Philippines...";
    case 'Dosage of Serotonin':
      return "A contemporary romance novel that explores mental health, healing, and love...";
    case 'Mistakes We Can\'t Laugh About':
      return "A heartfelt story about regret, forgiveness, and growth in love...";
    case 'Six of Crows':
      return "A dark, thrilling fantasy about six outcasts attempting an impossible heist...";
    case 'Crooked Kingdom':
      return "Kaz Brekker and his crew face betrayal, revenge, and high-stakes survival...";
    case 'Babel':
      return "A historical fantasy blending language, magic, and colonialism in 19th-century England...";
    case 'Dead Poets Society':
      return "A story of students inspired by their teacher to seize the day at Welton Academy...";
    case 'When the Elephant Dances':
      return "A wartime tale of survival, family, and resilience in WWII Philippines...";
    case 'The Red Palace':
      return "A mystery set in 18th-century Korea, following a court lady investigating a royal crime...";
    default:
      return "No description available.";
  }
}
