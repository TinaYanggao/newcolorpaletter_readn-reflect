import 'package:flutter/material.dart';

class WritingJournalScreen extends StatefulWidget {
  final String? initialContent;

  const WritingJournalScreen({Key? key, this.initialContent}) : super(key: key);

  @override
  State<WritingJournalScreen> createState() => _WritingJournalScreenState();
}

class _WritingJournalScreenState extends State<WritingJournalScreen> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialContent ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<bool> _onWillPop() async {
    final shouldSave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFF5F7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Save Journal?',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF660F24),
          ),
        ),
        content: const Text(
          'Would you like to save your journal?',
          style: TextStyle(color: Color(0xFF660F24)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFFF24455)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE5203A),
            ),
            child: const Text(
              'Save',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    if (shouldSave == true) {
      Navigator.pop(context, _controller.text.trim());
      return false;
    } else {
      Navigator.pop(context);
      return false;
    }
  }

  void _deleteNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFF5F7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Delete Journal?",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF660F24),
          ),
        ),
        content: const Text(
          "Are you sure you want to delete this journal entry?",
          style: TextStyle(color: Color(0xFF660F24)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Color(0xFFF24455)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, "DELETE");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE5203A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Delete",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Gradient appGradient = const LinearGradient(
      colors: [
        Color(0xFFFF94B2),
        Color(0xFFF24455),
        Color(0xFFE5203A),
        Color(0xFF660F24),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🔹 Back + Delete buttons
              Padding(
                padding: const EdgeInsets.only(left: 4, top: 8, bottom: 4, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF660F24)),
                      onPressed: () => _onWillPop(),
                    ),
                    if (widget.initialContent != null)
                      ElevatedButton(
                        onPressed: _deleteNote,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE5203A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        child: const Text(
                          "Delete",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // 🔹 Divider line
              Container(height: 2, color: const Color(0xFF660F24)),
              const SizedBox(height: 10),

              // 🔹 Journal writing area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: _controller,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      hintText: 'Write your journal here...',
                      hintStyle: const TextStyle(color: Color(0xFF660F24)),
                      filled: true,
                      fillColor: const Color(0xFFFFF5F7),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFF24455), width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE5203A), width: 2),
                      ),
                    ),
                    style: const TextStyle(
                      color: Color(0xFF660F24),
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
