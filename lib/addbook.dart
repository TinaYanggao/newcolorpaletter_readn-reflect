import 'dart:io' show File;
import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'home_screen.dart'; // ✅ Import para redirect

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  String title = "Book Title";
  String author = "Unknown Author";
  int pages = 0;
  String language = "English";
  String description = "Book description goes here.";
  int rating = 0;
  String review = "";

  String? _pickedImagePath;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _pagesController = TextEditingController();
  final TextEditingController _languageController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _titleController.text = title;
    _authorController.text = author;
    _pagesController.text = pages.toString();
    _languageController.text = language;
    _descriptionController.text = description;
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _pickedImagePath = pickedFile.path;
      });
    }
  }

  Future<void> _showEditDialog() async {
    _titleController.text = title;
    _authorController.text = author;
    _pagesController.text = pages.toString();
    _languageController.text = language;
    _descriptionController.text = description;

    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Color(0xFFFFDBE8),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: ListView(
                controller: scrollController,
                children: [
                  const Text(
                    "Edit Book Details",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Color(0xFF660F24)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                      controller: _titleController,
                      decoration:
                      const InputDecoration(labelText: "Book Title")),
                  const SizedBox(height: 8),
                  TextField(
                      controller: _authorController,
                      decoration: const InputDecoration(labelText: "Author")),
                  const SizedBox(height: 8),
                  TextField(
                      controller: _pagesController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: "Pages")),
                  const SizedBox(height: 8),
                  TextField(
                      controller: _languageController,
                      decoration: const InputDecoration(labelText: "Language")),
                  const SizedBox(height: 8),
                  TextField(
                      controller: _descriptionController,
                      maxLines: 4,
                      decoration:
                      const InputDecoration(labelText: "Description")),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel",
                            style: TextStyle(color: Color(0xFFF24455))),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            title = _titleController.text;
                            author = _authorController.text;
                            pages = int.tryParse(_pagesController.text) ?? 0;
                            language = _languageController.text;
                            description = _descriptionController.text;
                          });

                          // ✅ Instead of pushing new screen, send data back
                          Navigator.pop(context);

                          // ✅ Pop AddBookScreen with book data
                          Navigator.pop(context, {
                            'title': title,
                            'author': author,
                            'pages': pages,
                            'language': language,
                            'description': description,
                            'rating': rating,
                            'review': review,
                            'imagePath': _pickedImagePath,
                          });
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF660F24)),
                        child: const Text("Save",
                            style:
                            TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showReviewDialog() async {
    int tempRating = rating;
    TextEditingController reviewController =
    TextEditingController(text: review);
    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Color(0xFFFFDBE8),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: ListView(
                controller: scrollController,
                children: [
                  const Text(
                    "Write a Review",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Color(0xFF660F24)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < tempRating
                              ? Icons.star
                              : Icons.star_border_outlined,
                          color: const Color(0xFF660F24),
                        ),
                        onPressed: () =>
                            setState(() => tempRating = index + 1),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: reviewController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Enter your review...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel",
                            style: TextStyle(color: Colors.red)),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            rating = tempRating;
                            review = reviewController.text;
                          });
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF660F24)),
                        child: const Text("Submit",
                            style:
                            TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _decorativeLine({double width = double.infinity, double height = 2}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Container(height: height, width: width, color: Colors.white),
    );
  }

  Widget _buildPictureFrame(double width, double height) {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: _pickedImagePath == null
            ? const Center(
          child: Icon(Icons.add, size: 40, color: Colors.white),
        )
            : Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: kIsWeb
                  ? Image.network(_pickedImagePath!,
                  width: width, height: height, fit: BoxFit.cover)
                  : Image.file(File(_pickedImagePath!),
                  width: width, height: height, fit: BoxFit.cover),
            ),
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(Icons.add,
                      color: Colors.white, size: 24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFDBE8),
              Color(0xFFFF94B2),
              Color(0xFFF24455),
              Color(0xFF660F24),
              Color(0xFF2B0013),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 🔙 Back + Search Bar
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search all books...',
                            hintStyle:
                            const TextStyle(color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.2),
                            prefixIcon:
                            const Icon(Icons.search, color: Colors.white),
                            contentPadding:
                            const EdgeInsets.symmetric(vertical: 0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),

                _decorativeLine(),

                // 📕 Book Image + Title + Author
                Center(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: ImageFiltered(
                              imageFilter:
                              ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                width: 550,
                                height: 260,
                                color: Colors.white.withOpacity(0.1),
                              ),
                            ),
                          ),
                          _buildPictureFrame(150, 220),
                        ],
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: _showEditDialog,
                        child: Text(title,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                            textAlign: TextAlign.center),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: _showEditDialog,
                        child: Text(author,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.white70)),
                      ),
                    ],
                  ),
                ),

                _decorativeLine(),

                // 📚 Book Info
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Icon(Icons.menu_book_rounded,
                              color: Colors.white),
                          const SizedBox(height: 4),
                          Text('$pages',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          const Text("Pages",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                      Column(
                        children: [
                          Row(
                            children: List.generate(5, (index) {
                              return Icon(
                                index < rating
                                    ? Icons.star
                                    : Icons.star_border,
                                size: 18,
                                color: Colors.white,
                              );
                            }),
                          ),
                          const SizedBox(height: 4),
                          const Text("My Rating",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                      Column(
                        children: [
                          const Icon(Icons.language, color: Colors.white),
                          const SizedBox(height: 4),
                          Text(language,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          const Text("Language",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ],
                  ),
                ),

                _decorativeLine(),

                // 📝 Review Button
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF660F24),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                    ),
                    onPressed: _showReviewDialog,
                    child: Text(
                      rating > 0 ? "Review ($rating★)" : "Write a Review",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                _decorativeLine(),

                const Center(
                  child: Text("Book Description",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),

                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      Container(height: 4, width: 180, color: Colors.white),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),

                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(description,
                        style: const TextStyle(
                            fontSize: 14, color: Colors.white, height: 1.5)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
