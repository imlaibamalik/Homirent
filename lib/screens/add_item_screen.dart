import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart'; // ✅ for kIsWeb
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart'; // ✅ for web
import '../services/firestore_service.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final title = TextEditingController();
  final description = TextEditingController();
  final price = TextEditingController();

  final FirestoreService service = FirestoreService();

  bool isLoading = false;

  String selectedCategory = "Houses";
  String rentType = "Daily";
  bool isForRent = true;
  bool isForSale = false;

  // 📸 IMAGE VARIABLES
  File? mobileImage;
  Uint8List? webImage;

  final picker = ImagePicker();

  final List<String> categories = [
    "Houses",
    "Cars",
    "Electronics",
    "Furniture",
  ];

  final List<String> rentTypes = ["Daily", "Weekly", "Monthly"];

  // 📸 PICK IMAGE (WEB + MOBILE)
  Future<void> pickImage() async {
    if (kIsWeb) {
      FilePickerResult? result =
          await FilePicker.platform.pickFiles(type: FileType.image);

      if (result != null) {
        setState(() {
          webImage = result.files.first.bytes;
        });
      }
    } else {
      final picked = await picker.pickImage(source: ImageSource.gallery);

      if (picked != null) {
        setState(() {
          mobileImage = File(picked.path);
        });
      }
    }
  }

  // 🚀 SAVE ITEM
  Future<void> saveItem() async {
    if (title.text.isEmpty || description.text.isEmpty || price.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    int? parsedPrice = int.tryParse(price.text);

    if (parsedPrice == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter valid price")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await service.addItem({
        "title": title.text.trim(),
        "description": description.text.trim(),
        "price": parsedPrice,
        "category": selectedCategory,
        "rentType": rentType,
        "isForRent": isForRent,
        "isForSale": isForSale,

        // ⚠️ TEMP IMAGE SAVE (mobile only)
        "image": kIsWeb ? "" : mobileImage?.path ?? "",

        "location": "Pakistan",
        "createdAt": DateTime.now(),
      });

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  // 🎨 INPUT STYLE
  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.black),
      hintStyle: const TextStyle(color: Colors.black54),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.amber, width: 2),
      ),
    );
  }

  TextStyle get blackText => const TextStyle(color: Colors.black);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F5),
      appBar: AppBar(
        title: const Text("Add Listing"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // 📸 IMAGE PICKER
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),

                // ✅ FIXED IMAGE PREVIEW (WEB + MOBILE)
                child: kIsWeb
                    ? (webImage != null
                        ? Image.memory(webImage!, fit: BoxFit.cover)
                        : const Center(
                            child: Icon(Icons.add_a_photo,
                                size: 40, color: Colors.black),
                          ))
                    : (mobileImage != null
                        ? Image.file(mobileImage!, fit: BoxFit.cover)
                        : const Center(
                            child: Icon(Icons.add_a_photo,
                                size: 40, color: Colors.black),
                          )),
              ),
            ),

            const SizedBox(height: 15),

            // TITLE
            TextField(
              controller: title,
              style: blackText,
              cursorColor: Colors.black,
              decoration: inputDecoration("Title"),
            ),

            const SizedBox(height: 15),

            // DESCRIPTION
            TextField(
              controller: description,
              style: blackText,
              maxLines: 3,
              cursorColor: Colors.black,
              decoration: inputDecoration("Description"),
            ),

            const SizedBox(height: 15),

            // PRICE
            TextField(
              controller: price,
              style: blackText,
              keyboardType: TextInputType.number,
              cursorColor: Colors.black,
              decoration: inputDecoration("Price"),
            ),

            const SizedBox(height: 15),

            // CATEGORY
            DropdownButtonFormField(
              value: selectedCategory,
              dropdownColor: Colors.white,
              style: blackText,
              items: categories
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e, style: blackText),
                      ))
                  .toList(),
              onChanged: (val) =>
                  setState(() => selectedCategory = val.toString()),
              decoration: inputDecoration("Category"),
            ),

            const SizedBox(height: 15),

            // RENT TYPE
            DropdownButtonFormField(
              value: rentType,
              dropdownColor: Colors.white,
              style: blackText,
              items: rentTypes
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e, style: blackText),
                      ))
                  .toList(),
              onChanged: (val) => setState(() => rentType = val.toString()),
              decoration: inputDecoration("Rent Type"),
            ),

            const SizedBox(height: 15),

            // SWITCHES
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("For Rent", style: TextStyle(color: Colors.black)),
                Switch(
                  value: isForRent,
                  onChanged: (v) => setState(() => isForRent = v),
                ),
                const Text("For Sale", style: TextStyle(color: Colors.black)),
                Switch(
                  value: isForSale,
                  onChanged: (v) => setState(() => isForSale = v),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                ),
                onPressed: isLoading ? null : saveItem,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.black)
                    : const Text(
                        "Post Listing",
                        style: TextStyle(color: Colors.black),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
