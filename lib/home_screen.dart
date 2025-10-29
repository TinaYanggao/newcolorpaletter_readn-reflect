import 'package:flutter/material.dart';
import 'dart:io'; // ✅ Added for File image handling
import 'stack_screen.dart';
import 'journal_screen.dart';
import 'weather_screen.dart';
import 'profile_screen.dart';
import 'BookDetailScreen.dart'; // import your detail screen
import 'addbook.dart'; // ✅ para magamit AddBookScreen

class BookHomeScreen extends StatefulWidget {
  const BookHomeScreen({super.key});

  @override
  State<BookHomeScreen> createState() => _BookHomeScreenState();
}

class _BookHomeScreenState extends State<BookHomeScreen> {
  int selectIndex = 0;

  Map<String, dynamic>? selectedBook;
  List<Map<String, dynamic>> addedBooks = [];

  final List<Widget> pages = [
    const BooksPageContent(),
    const StackScreen(),
    const JournalScreen(),
    const WeatherScreen(),
    const ProfileScreen(),
  ];

  void onBookTap(Map<String, dynamic> book) {
    setState(() {
      selectedBook = book;
    });
  }

  void onBackFromDetail() {
    setState(() {
      selectedBook = null;
    });
  }

  Future<void> _addBook() async {
    final newBook = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddBookScreen(),
        fullscreenDialog:
        true, // ✅ Ensures dialog adjusts automatically when keyboard opens
      ),
    );

    if (newBook != null) {
      setState(() {
        addedBooks.add(newBook);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🌈 Gradient background (same palette as other screens)
    final Gradient gradient = const LinearGradient(
      colors: [
        Color(0xFFFF94B2),
        Color(0xFFF24455),
        Color(0xFFE5203A),
        Color(0xFF660F24),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      resizeToAvoidBottomInset:
      true, // ✅ Prevents overflow when keyboard appears (fixes yellow warning)
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: selectedBook != null
            ? BookDetailScreen(
          title: selectedBook!['title']!,
          author: getAuthorForBook(selectedBook!['title']!),
          image: selectedBook!['image']!,
          pages: getPagesForBook(selectedBook!['title']!),
          language: "English",
          description:
          getDescriptionForBook(selectedBook!['title']!),
          onBack: onBackFromDetail,
        )
            : IndexedStack(
          index: selectIndex,
          children: pages.map((page) {
            if (page is BooksPageContent) {
              return BooksPageContent(
                onBookTap: onBookTap,
                extraBooks: addedBooks,
              );
            }
            return page;
          }).toList(),
        ),
      ),

      // ✅ Updated Bottom Nav Colors
      bottomNavigationBar: selectedBook == null
          ? BottomNavigationBar(
        currentIndex: selectIndex,
        backgroundColor: const Color(0xFFE5203A),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            selectIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage('assets/icons/books.png')),
              label: ''),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage('assets/icons/stack.png')),
              label: ''),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage('assets/icons/journal.png')),
              label: ''),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage('assets/icons/weather.png')),
              label: ''),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage('assets/icons/profile.png')),
              label: ''),
        ],
      )
          : null,

      // 🟢 Add Book Floating Button
      floatingActionButton: (selectedBook == null && selectIndex == 0)
          ? FloatingActionButton(
        onPressed: _addBook,
        backgroundColor: const Color(0xFFE5203A),
        child: const Icon(Icons.add, color: Colors.white),
      )
          : null,
    );
  }
}

// ✅ Updated BooksPageContent (new logo + gradient color alignment)
class BooksPageContent extends StatelessWidget {
  final Function(Map<String, dynamic>)? onBookTap;
  final List<Map<String, dynamic>> extraBooks;

  const BooksPageContent(
      {super.key, this.onBookTap, this.extraBooks = const []});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🌟 Updated Logo Section
            Row(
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

            const SizedBox(height: 12),
            Container(height: 2, width: double.infinity, color: Colors.white),
            const SizedBox(height: 16),

            // 🔍 Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search all books...',
                hintStyle: const TextStyle(color: Color(0xFF6B7280)),
                filled: true,
                fillColor: Colors.white,
                prefixIcon:
                const Icon(Icons.search, color: Color(0xFFE5203A)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(height: 2, width: double.infinity, color: Colors.white),
            const SizedBox(height: 8),

            // 📚 Book Sections
            Expanded(
              child: SingleChildScrollView(
                padding:
                const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildCategorySection('Romance', [
                      {
                        'image': 'assets/Books/LukovL.png',
                        'title': 'From Lukov With Love'
                      },
                      {
                        'image': 'assets/Books/eleanornpark.png',
                        'title': 'Eleanor & Park'
                      },
                      {
                        'image': 'assets/Books/prideandprejudice.png',
                        'title': 'Pride and Prejudice'
                      },
                    ]),
                    separatorLine(),
                    buildCategorySection('Fantasy', [
                      {
                        'image': 'assets/Books/gildedwolves.png',
                        'title': 'The Gilded Wolves'
                      },
                      {'image': 'assets/Books/jadecity.png', 'title': 'Jade City'},
                      {
                        'image': 'assets/Books/achilles.png',
                        'title': 'The Song of Achilles'
                      },
                    ]),
                    separatorLine(),
                    buildCategorySection('Mystery', [
                      {
                        'image': 'assets/Books/silentpatient.png',
                        'title': 'The Silent Patient'
                      },
                      {
                        'image': 'assets/Books/thursdaymurder.png',
                        'title': 'The Thursday Murder Club'
                      },
                      {
                        'image': 'assets/Books/openeyes.png',
                        'title': 'Don’t Open Your Eyes'
                      },
                    ]),
                    separatorLine(),

                    if (extraBooks.isNotEmpty) ...[
                      buildCategorySection('My Books', extraBooks),
                      const SizedBox(height: 16),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCategorySection(String title, List<Map<String, dynamic>> books) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
                decorationThickness: 3.5,
                height: 2.3,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              separatorBuilder: (_, __) => const SizedBox(width: 35),
              itemBuilder: (context, index) {
                final book = books[index];
                return InkWell(
                  onTap: () {
                    if (onBookTap != null) onBookTap!(book);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: _buildBookImage(book['image']!),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: 120,
                        child: Text(
                          book['title']!,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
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
        ],
      ),
    );
  }

  Widget _buildBookImage(String imagePath) {
    if (imagePath.startsWith('assets/')) {
      return Image.asset(imagePath,
          width: 120, height: 170, fit: BoxFit.cover);
    } else {
      return Image.file(File(imagePath),
          width: 120, height: 170, fit: BoxFit.cover);
    }
  }

  Widget separatorLine() {
    return Center(
      child: Column(
        children: [
          Container(height: 2, width: 300, color: Colors.white),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

// 🧠 Helper functions for book data
String getAuthorForBook(String title) {
  switch (title) {
    case 'Pride and Prejudice':
      return 'Jane Austen';
    case 'Eleanor & Park':
      return 'Rainbow Rowell';
    case 'From Lukov With Love':
      return 'Mariana Zapata';
    case 'The Gilded Wolves':
      return 'Roshani Chokshi';
    case 'Jade City':
      return 'Fonda Lee';
    case 'The Song of Achilles':
      return 'Madeline Miller';
    case 'The Silent Patient':
      return 'Alex Michaelides';
    case 'The Thursday Murder Club':
      return 'Richard Osman';
    case 'Don’t Open Your Eyes':
      return 'Avery Bishop';
    case 'New Book':
      return 'Unknown Author';
    default:
      return 'Unknown Author';
  }
}

int getPagesForBook(String title) {
  switch (title) {
    case 'Pride and Prejudice':
      return 488;
    case 'Eleanor & Park':
      return 325;
    case 'From Lukov With Love':
      return 540;
    case 'The Gilded Wolves':
      return 400;
    case 'Jade City':
      return 560;
    case 'The Song of Achilles':
      return 416;
    case 'The Silent Patient':
      return 336;
    case 'The Thursday Murder Club':
      return 368;
    case 'Don’t Open Your Eyes':
      return 350;
    case 'New Book':
      return 200;
    default:
      return 300;
  }
}

String getDescriptionForBook(String title) {
  switch (title) {
    case 'Pride and Prejudice':
      return "A timeless story of love, reputation, and class featuring Elizabeth Bennet and Mr. Darcy.";
    case 'Eleanor & Park':
      return "A coming-of-age romance between two misfit teenagers in 1986.";
    case 'From Lukov With Love':
      return "An intense figure skating romance between enemies turned partners.";
    case 'The Gilded Wolves':
      return "In 1889 Paris, a band of misfits hunt for an ancient artifact in a world of magic and secrets.";
    case 'Jade City':
      return "A gripping saga of honor, blood, and jade in an Asian-inspired fantasy city.";
    case 'The Song of Achilles':
      return "A tender retelling of the Iliad through the eyes of Patroclus, lover of the hero Achilles.";
    case 'The Silent Patient':
      return "A shocking psychological thriller about a woman who stops speaking after a brutal crime.";
    case 'The Thursday Murder Club':
      return "Four elderly sleuths investigate a murder at their retirement village—charming and clever.";
    case 'Don’t Open Your Eyes':
      return "A suspenseful thriller following a mother’s nightmare as secrets unfold about her daughter.";
    case 'New Book':
      return "This is a placeholder book you added.";
    default:
      return "No description available.";
  }
}
