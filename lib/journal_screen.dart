import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'WritingJournal_screen.dart';

class Note {
  String content;
  DateTime date;

  Note({required this.content, required this.date});
}

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  List<Note> notes = [
    Note(
      content:
      "Grabe. When the Elephants Dance? Hindi ako ready sa punch sa puso. Akala ko historical lang siya, pero BOOM — trauma, myth, and truth all in one. Like hello, bakit parang lahat ng tao dito ay either napighinalo, nawawala, o may dala-dalang bigat sa dibdib? Pero at the same time, parang may magic? May kwento sa kwento. A story within a story...",
      date: DateTime(2025, 7, 9),
    ),
    Note(
      content:
      "Dosage of Serotonin by Inksteady? BES SOBRANG FEELS 😭 Parang ako yung may trust issues tas tinuruan akong magmahal ulit ng slow burn na may halong poetry charot~ 🫶 Gusto ko nang ng konting kilig pero ayan, sinapak ako ng emotions. 😢😢 Literal na serotonin overload, tapos lyuk–then–smile combo HAHAHUHU.",
      date: DateTime(2024, 12, 31),
    ),
    Note(
      content: "Third note here, testing grid view.",
      date: DateTime(2025, 1, 15),
    ),
    Note(
      content: "Fourth note here, small and nice.",
      date: DateTime(2025, 2, 20),
    ),
  ];

  void _sortNotes() {
    notes.sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  void initState() {
    super.initState();
    _sortNotes();
  }

  void _openWritingJournalScreen() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const WritingJournalScreen()),
    );

    if (result != null && result.trim().isNotEmpty) {
      setState(() {
        notes.add(Note(content: result.trim(), date: DateTime.now()));
        _sortNotes();
      });
    }
  }

  void _openNoteDetail(Note note, int index) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            WritingJournalScreen(initialContent: note.content),
      ),
    );

    if (result == "DELETE") {
      setState(() {
        notes.removeAt(index);
        _sortNotes();
      });
    } else if (result != null && result.trim().isNotEmpty) {
      setState(() {
        notes[index] = Note(content: result.trim(), date: DateTime.now());
        _sortNotes();
      });
    }
  }

  String _formatDateSimple(DateTime date) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final day = date.day;
    final month = months[date.month];
    final year = date.year;
    return '$day $month $year';
  }

  @override
  Widget build(BuildContext context) {
    final double horizontalPadding = 16 * 2;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double spacing = 12;
    final double itemWidth = (screenWidth - horizontalPadding - spacing) / 2;
    final double itemHeight = itemWidth;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF94B2),
              Color(0xFFF24455),
              Color(0xFFE5203A),
              Color(0xFF660F24),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 🌟 Updated Header (matches BookHomeScreen)
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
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
                            color: Colors.black.withOpacity(0.2),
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
              Container(height: 2, width: double.infinity, color: Colors.white),
              const SizedBox(height: 8),
              const Text(
                'Journal',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Container(height: 2, width: double.infinity, color: Colors.white),
              const SizedBox(height: 12),

              // 📝 Notes Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    itemCount: notes.length,
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: spacing,
                      mainAxisSpacing: spacing,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      final note = notes[index];
                      return GestureDetector(
                        onTap: () => _openNoteDetail(note, index),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  note.content.length > 80
                                      ? "${note.content.substring(0, 80)}..."
                                      : note.content,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
                                    height: 1.3,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _formatDateSimple(note.date),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFE5203A),
                                ),
                              ),
                            ],
                          ),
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

      // 🩷 Floating Add Button (matches palette)
      floatingActionButton: GestureDetector(
        onTap: _openWritingJournalScreen,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFFE5203A),
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(18),
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
