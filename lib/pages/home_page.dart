import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/constants.dart';
import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/pages/login_screen.dart';
import 'package:chat_app/services/auth_service.dart';

class HomePage extends StatefulWidget {
  static String id = 'HomePage';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: const Text('Chats'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              await AuthService().signOut();
              if (!mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                LoginScreen.id,
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim().toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search by Email...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('users').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('Error'));
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data?.docs ?? [];
                final currentEmail = _auth.currentUser?.email?.toLowerCase();

                final List<UserModel> users = [];

                for (final doc in docs) {
                  final data = doc.data() as Map<String, dynamic>? ?? {};

                  final email = (data['email'] ?? '').toString().trim();
                  final uid = (data['uid'] ?? '').toString().trim();
                  final name = data['name']?.toString();
                  final photoUrl = data['photoUrl']?.toString();

                  if (email.isEmpty || uid.isEmpty) continue;
                  if (currentEmail != null && email.toLowerCase() == currentEmail) continue;

                  final user = UserModel(
                    email: email,
                    uid: uid,
                    name: name,
                    photoUrl: photoUrl,
                  );

                  final emailLower = user.email.toLowerCase();
                  final nameLower = (user.name ?? '').toLowerCase();

                  if (_searchQuery.isEmpty ||
                      emailLower.contains(_searchQuery) ||
                      nameLower.contains(_searchQuery)) {
                    users.add(user);
                  }
                }

                if (users.isEmpty) {
                  return const Center(child: Text('No users found'));
                }

                return ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return _buildUserListItem(users[index], context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserListItem(UserModel user, BuildContext context) {
    final name = (user.name ?? '').trim();
    final email = user.email.trim();

    final photo = (user.photoUrl ?? '').trim();
    final hasPhoto = photo.isNotEmpty;

    final baseText = name.isNotEmpty ? name : email;
    final letter = baseText.isNotEmpty ? baseText[0].toUpperCase() : '?';

    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: kPrimaryColor,
        backgroundImage: hasPhoto ? NetworkImage(photo) : null,
        child: hasPhoto
            ? null
            : Text(
                letter,
                style: const TextStyle(color: Colors.white),
              ),
      ),
      title: Text(name.isNotEmpty ? name : email),
      subtitle: name.isNotEmpty ? Text(email) : null,
      onTap: () {
        Navigator.pushNamed(
          context,
          ChatPage.id,
          arguments: {
            'email': user.email,
            'uid': user.uid,
            'name': user.name,
          },
        );
      },
    );
  }
}