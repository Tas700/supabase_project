import 'package:flutter/material.dart';
import 'models/user_model.dart';
import 'services/supabase_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SupabaseService supabaseService = SupabaseService();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  List<UserModel> users = [];
  Future<void> insertUser() async {
    final user = UserModel(
      name: nameController.text,
      email: emailController.text,
    );

    await supabaseService.insertUser(user);

    nameController.clear();
    emailController.clear();
  }

  Future<void> getUsers() async {
    final data = await supabaseService.getUsers();

    setState(() {
      users = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supabase Users')),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: nameController,

              decoration: const InputDecoration(labelText: 'Name'),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: emailController,

              decoration: const InputDecoration(labelText: 'Email'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: insertUser,

              child: const Text('Add User'),
            ),

            ElevatedButton(
              onPressed: getUsers,

              child: const Text('Show Users'),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: users.isEmpty
                  ? const Center(child: Text('No Users'))
                  : ListView.builder(
                      itemCount: users.length,

                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(users[index].name),

                            subtitle: Text(users[index].email),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
