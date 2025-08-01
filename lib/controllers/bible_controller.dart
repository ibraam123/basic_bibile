import 'package:get/get.dart';
import '../models/bibile_model.dart';
import '../services/api_service.dart';

class BibleController extends GetxController {
  final BibleApiService _bibleApiService;
  BibleController(this._bibleApiService);

  final List<String> bibleBooks = [
    // Old Testament (39)
    'Genesis',
    'Exodus',
    'Leviticus',
    'Numbers',
    'Deuteronomy',
    'Joshua',
    'Judges',
    'Ruth',
    '1 Samuel',
    '2 Samuel',
    '1 Kings',
    '2 Kings',
    '1 Chronicles',
    '2 Chronicles',
    'Ezra',
    'Nehemiah',
    'Esther',
    'Job',
    'Psalms',
    'Proverbs',
    'Ecclesiastes',
    'Song of Solomon',
    'Isaiah',
    'Jeremiah',
    'Lamentations',
    'Ezekiel',
    'Daniel',
    'Hosea',
    'Joel',
    'Amos',
    'Obadiah',
    'Jonah',
    'Micah',
    'Nahum',
    'Habakkuk',
    'Zephaniah',
    'Haggai',
    'Zechariah',
    'Malachi',

    // New Testament (27)
    'Matthew',
    'Mark',
    'Luke',
    'John',
    'Acts',
    'Romans',
    '1 Corinthians',
    '2 Corinthians',
    'Galatians',
    'Ephesians',
    'Philippians',
    'Colossians',
    '1 Thessalonians',
    '2 Thessalonians',
    '1 Timothy',
    '2 Timothy',
    'Titus',
    'Philemon',
    'Hebrews',
    'James',
    '1 Peter',
    '2 Peter',
    '1 John',
    '2 John',
    '3 John',
    'Jude',
    'Revelation',
  ];

  final List<int> bibleChapterCounts = [
    // Old Testament (39 books)
    50, // Genesis
    40, // Exodus
    27, // Leviticus
    36, // Numbers
    34, // Deuteronomy
    24, // Joshua
    21, // Judges
    4,  // Ruth
    31, // 1 Samuel
    24, // 2 Samuel
    22, // 1 Kings
    25, // 2 Kings
    29, // 1 Chronicles
    36, // 2 Chronicles
    10, // Ezra
    13, // Nehemiah
    10, // Esther
    42, // Job
    150,// Psalms
    31, // Proverbs
    12, // Ecclesiastes
    8,  // Song of Solomon
    66, // Isaiah
    52, // Jeremiah
    5,  // Lamentations
    48, // Ezekiel
    12, // Daniel
    14, // Hosea
    3,  // Joel
    9,  // Amos
    1,  // Obadiah
    4,  // Jonah
    7,  // Micah
    3,  // Nahum
    3,  // Habakkuk
    3,  // Zephaniah
    2,  // Haggai
    14, // Zechariah
    4,  // Malachi

    // New Testament (27 books)
    28, // Matthew
    16, // Mark
    24, // Luke
    21, // John
    28, // Acts
    16, // Romans
    16, // 1 Corinthians
    13, // 2 Corinthians
    6,  // Galatians
    6,  // Ephesians
    4,  // Philippians
    4,  // Colossians
    5,  // 1 Thessalonians
    3,  // 2 Thessalonians
    6,  // 1 Timothy
    4,  // 2 Timothy
    3,  // Titus
    1,  // Philemon
    13, // Hebrews
    5,  // James
    5,  // 1 Peter
    3,  // 2 Peter
    5,  // 1 John
    1,  // 2 John
    1,  // 3 John
    1,  // Jude
    22, // Revelation
  ];

  final RxList<Verse> verses = <Verse>[].obs;
  final Rx<BibleResponse?> currentResponse = Rx<BibleResponse?>(null);
  final isLoading = false.obs; // Changed initial value to false
  final error = ''.obs;
  final currentReference = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Don't fetch data on init to avoid unnecessary API calls
  }

  String _formatReference(String book, int chapter) {
    // Handle books with numbers and spaces properly
    String formattedBook = book.trim();

    // For books like "1 Samuel", "2 Kings", etc., ensure proper formatting
    if (formattedBook.contains(' ')) {
      // Replace spaces with %20 for URL encoding or handle as needed by the API
      formattedBook = formattedBook.replaceAll(' ', '%20');
    }

    return '$formattedBook%20$chapter';
  }

  Future<BibleResponse?> fetchBibleData(String reference) async {
    try {
      // Use ever() to avoid direct assignment during build
      isLoading.value = true;
      error.value = '';
      currentReference.value = reference;

      print('Fetching Bible data for: $reference');

      // Add delay to prevent setState during build
      await Future.delayed(const Duration(milliseconds: 100));

      final response = await _bibleApiService.getChapter(reference);

      // Use update() method to batch updates
      update(['verses', 'response']);
      currentResponse.value = response;
      verses.clear();

      // Ensure verses is not null before adding
      if (response.verses.isNotEmpty) {
        verses.addAll(response.verses);
        print('Successfully fetched ${response.verses.length} verses');
      } else {
        error.value = 'No verses found for this reference';
        print('No verses found in response');
      }

      return response;
        } catch (e) {
      error.value = 'Failed to fetch Bible data: ${e.toString()}';
      print('Error fetching Bible data: $e');
      currentResponse.value = null;
      verses.clear();
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  Future<BibleResponse?> fetchBibleChapter(String book, int chapter) async {
    final reference = _formatReference(book, chapter);
    return await fetchBibleData(reference);
  }

  String formatVerse() {
    if (verses.isEmpty) {
      return "No verses available.";
    }

    return verses
        .where((verse) => verse.text.isNotEmpty) // Filter out empty verses
        .map((verse) => "${verse.verse}. ${verse.text.trim()}")
        .join('\n\n'); // Add extra spacing between verses
  }

  String getFormattedReference() {
    if (currentResponse.value != null && currentResponse.value!.reference.isNotEmpty) {
      return currentResponse.value!.reference;
    }
    return currentReference.value.isNotEmpty ? currentReference.value : "Unknown Reference";
  }

  // Helper method to get book name by index
  String getBookName(int index) {
    if (index >= 0 && index < bibleBooks.length) {
      return bibleBooks[index];
    }
    return '';
  }

  // Helper method to get chapter count by book index
  int getChapterCount(int bookIndex) {
    if (bookIndex >= 0 && bookIndex < bibleChapterCounts.length) {
      return bibleChapterCounts[bookIndex];
    }
    return 0;
  }

  // Method to validate book and chapter
  bool isValidBookChapter(String book, int chapter) {
    final bookIndex = bibleBooks.indexOf(book);
    if (bookIndex == -1) return false;

    final maxChapters = bibleChapterCounts[bookIndex];
    return chapter > 0 && chapter <= maxChapters;
  }

  // Clear current data
  void clearData() {
    verses.clear();
    currentResponse.value = null;
    error.value = '';
    currentReference.value = '';
  }
}