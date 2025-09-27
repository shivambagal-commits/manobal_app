import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mental/auth/login_form.dart';
import 'package:mental/models/student.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required Student student});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  final _collegeController = TextEditingController();
  final _phoneController = TextEditingController();
  final _bioController = TextEditingController();
  final _skillsController = TextEditingController();
  File? _selectedImage;
  bool _isDirty = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String? _userEmail;
  String? _userId;
  String? _imageUrl;

  @override
  void initState() {
    super.initState();
    final user = _auth.currentUser;
    if (user != null) {
      _userEmail = user.email;
      _userId = user.uid;
      _loadProfile();
    }
  }

  Future<void> _loadProfile() async {
    if (_userId == null) return;
    final doc = await _firestore.collection('users').doc(_userId).get();
    if (doc.exists) {
      final data = doc.data()!;
      _nameController.text = data['name'] ?? '';
      _collegeController.text = data['college'] ?? '';
      _phoneController.text = data['phone'] ?? '';
      _bioController.text = data['bio'] ?? '';
      _skillsController.text = data['skills'] ?? '';
      _imageUrl = data['imageUrl'];
      setState(() {});
    }
  }

  void _setDirty() {
    if (!_isDirty) {
      setState(() {
        _isDirty = true;
      });
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _isDirty = true;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (_userId == null) return;

    FocusScope.of(context).unfocus();

    String? imageUrlToSave = _imageUrl;
    if (_selectedImage != null) {
      // For now, store local path; can upload to Firebase Storage if needed
      imageUrlToSave = _selectedImage!.path;
    }

    await _firestore.collection('users').doc(_userId).set({
      'name': _nameController.text.trim(),
      'college': _collegeController.text.trim(),
      'phone': _phoneController.text.trim(),
      'bio': _bioController.text.trim(),
      'skills': _skillsController.text.trim(),
      'email': _userEmail,
      'imageUrl': imageUrlToSave,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    setState(() {
      _isDirty = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved successfully')),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _collegeController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.logout),
        //     onPressed: () async {
        //       await _auth.signOut();
        //       Navigator.of(context).pushAndRemoveUntil(
        //         MaterialPageRoute(
        //           builder: (_) => LoginForm(onSuccess: () {}),
        //         ),
        //         (route) => false, // clears the stack
        //       );
        //     },
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 24),
            _buildEditableFields(),
            const SizedBox(height: 24),
            if (_isDirty)
              FilledButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Save Profile'),
                onPressed: _saveProfile,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        GestureDetector(
          onTap: _pickImage,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: _selectedImage != null
                    ? FileImage(_selectedImage!)
                    : (_imageUrl != null
                        ? NetworkImage(_imageUrl!) as ImageProvider
                        : null),
                backgroundColor: Colors.grey[200],
              ),
              CircleAvatar(
                radius: 18,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: const Icon(Icons.camera_alt,
                    color: Colors.white, size: 20),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _nameController.text.isEmpty
              ? 'Your Name'
              : _nameController.text,
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onBackground),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          _collegeController.text.isEmpty
              ? 'Your College'
              : _collegeController.text,
          style: TextStyle(color: Colors.grey[600], fontSize: 16),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          _userEmail ?? '',
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildEditableFields() {
    return Column(
      children: [
        TextFormField(
          controller: _nameController,
          onChanged: (v) => _setDirty(),
          decoration: const InputDecoration(
            labelText: 'Name',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person_outline),
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _collegeController,
          onChanged: (v) => _setDirty(),
          decoration: const InputDecoration(
            labelText: 'College',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.school_outlined),
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _phoneController,
          onChanged: (v) => _setDirty(),
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Phone',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.phone),
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _bioController,
          onChanged: (v) => _setDirty(),
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Bio',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.description_outlined),
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _skillsController,
          onChanged: (v) => _setDirty(),
          decoration: const InputDecoration(
            labelText: 'Skills',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.military_tech_outlined),
          ),
        ),
      ],
    );
  }
}
