import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/routes.dart';
import '../widgets/rtl_scaffold.dart';
import '../widgets/bottom_nav.dart';
import '../models/user_model.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _searchC = TextEditingController();
  String _searchQuery = "";

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RTLScaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pushNamed(context, Routes.settings),
                  icon: const Icon(Icons.settings_rounded),
                  color: AppTheme.green,
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      "المحادثات",
                      style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.green, fontSize: 18),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("البدء بمحادثة جديدة قريباً")),
                    );
                  },
                  icon: const Icon(Icons.edit_square),
                  color: AppTheme.green,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: AppTheme.g(0.25)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchC,
                      onChanged: (v) => setState(() => _searchQuery = v.trim().toLowerCase()),
                      decoration: InputDecoration(
                        hintText: "البحث عن مستخدمين...",
                        hintStyle: TextStyle(color: AppTheme.g(0.55), fontWeight: FontWeight.w900),
                        border: InputBorder.none,
                        isCollapsed: true,
                      ),
                      style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.green),
                    ),
                  ),
                  Icon(Icons.search_rounded, color: AppTheme.g(0.55)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('users').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) return const Center(child: Text("خطأ في تحميل البيانات"));
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: AppTheme.green));
                }

                final docs = snapshot.data?.docs ?? [];
                final currentEmail = _auth.currentUser?.email?.toLowerCase();
                final List<UserModel> users = [];

                for (var doc in docs) {
                  final data = doc.data() as Map<String, dynamic>;
                  final user = UserModel.fromJson(data);
                  if (currentEmail != null && user.email.toLowerCase() == currentEmail) continue;

                  final match = user.email.toLowerCase().contains(_searchQuery) ||
                      (user.name?.toLowerCase().contains(_searchQuery) ?? false);
                  if (_searchQuery.isEmpty || match) {
                    users.add(user);
                  }
                }

                if (users.isEmpty) {
                  return Center(
                    child: Text(
                      _searchQuery.isEmpty ? "لا يوجد مستخدمون" : "لا توجد نتائج للبحث",
                      style: TextStyle(color: AppTheme.g(0.65), fontWeight: FontWeight.w900),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: users.length,
                  itemBuilder: (context, index) => _row(context, users[index]),
                );
              },
            ),
          ),
          BottomNav(
            current: 1,
            onTap: (i) {
              if (i == 0) Navigator.pushNamed(context, Routes.profile);
              if (i == 4) Navigator.pushNamed(context, Routes.settings);
            },
          ),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, UserModel user) {
    final name = user.name ?? user.email.split('@')[0];
    return InkWell(
      onTap: () => Navigator.pushNamed(context, Routes.chat, arguments: user.toMap()),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: AppTheme.g(0.10),
              backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
              child: user.photoUrl == null ? Icon(Icons.person, color: AppTheme.green) : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.green)),
                  const SizedBox(height: 4),
                  Text(
                    user.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.g(0.65), fontSize: 13),
                  ),
                ],
              ),
            ),
            Text("نشط", style: TextStyle(color: AppTheme.g(0.55), fontWeight: FontWeight.w900, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
