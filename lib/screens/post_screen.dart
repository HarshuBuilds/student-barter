import 'package:flutter/material.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  final _formKey = GlobalKey<FormState>();
  
  final _titleController = TextEditingController();
  final _exchangeTargetController = TextEditingController();
  final _contactDetailsController = TextEditingController();
  
  String? _selectedEducationLevel;
  String? _selectedCondition;
  
  final List<String> educationLevels = ['Primary', 'High School', 'University', 'Other'];
  final List<String> conditions = ['New', 'Like New', 'Good', 'Fair', 'Poor'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleController.dispose();
    _exchangeTargetController.dispose();
    _contactDetailsController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please provide contact details';
    }
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    final phoneRegex = RegExp(r'^\d{10}$|^\+\d{1,3}\d{9,}$');
    
    if (!emailRegex.hasMatch(value) && !phoneRegex.hasMatch(value)) {
      return 'Please provide a valid email address or phone number';
    }
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Book listing posted successfully!')),
      );
      _formKey.currentState!.reset();
      _selectedEducationLevel = null;
      _selectedCondition = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post a Book'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFFFC107),
          tabs: const [
            Tab(text: 'Book Details'),
            Tab(text: 'Contact Info'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDetailsTab(),
          _buildContactTab(),
        ],
      ),
    );
  }

  Widget _buildDetailsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Book Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF3F51B5))),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Book Title',
                hintText: 'Enter the book title',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.book),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a book title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedEducationLevel,
              decoration: InputDecoration(
                labelText: 'Education Level',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.school),
              ),
              items: educationLevels.map((level) {
                return DropdownMenuItem(value: level, child: Text(level));
              }).toList(),
              onChanged: (value) {
                setState(() => _selectedEducationLevel = value);
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select an education level';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedCondition,
              decoration: InputDecoration(
                labelText: 'Book Condition',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.check_circle),
              ),
              items: conditions.map((condition) {
                return DropdownMenuItem(value: condition, child: Text(condition));
              }).toList(),
              onChanged: (value) {
                setState(() => _selectedCondition = value);
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select the book\'s condition';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _exchangeTargetController,
              decoration: InputDecoration(
                labelText: 'Exchange Target',
                hintText: 'What book/item do you want in return?',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.swap_horiz),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please specify what you want to exchange this book for';
                }
                return null;
              },
              maxLines: 2,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3F51B5),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () => _tabController.animateTo(1),
                child: const Text('Next', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Contact Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF3F51B5))),
          const SizedBox(height: 16),
          TextFormField(
            controller: _contactDetailsController,
            decoration: InputDecoration(
              labelText: 'Email or Phone',
              hintText: 'email@example.com or 1234567890',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              prefixIcon: const Icon(Icons.contact_mail),
            ),
            validator: _validateEmail,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Color(0xFF3F51B5)),
                  ),
                  onPressed: () => _tabController.animateTo(0),
                  child: const Text('Back', style: TextStyle(color: Color(0xFF3F51B5))),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3F51B5),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: _submitForm,
                  child: const Text('Post Listing', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
