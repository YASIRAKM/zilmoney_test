import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:machine_test/models/user_model.dart';
import 'package:machine_test/providers/user_list_provider.dart';

class UserListScreen extends ConsumerStatefulWidget {
  const UserListScreen({super.key});

  @override
  ConsumerState<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends ConsumerState<UserListScreen> {
  @override
  Widget build(BuildContext context) {
    final userList = ref.watch(userListProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: userList.when(
        data: (users) {
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return UserCard(user: users[index]);
            },
          );
        },
        error: (error, stackTrace) {
          return Center(child: Text(error.toString()));
        },
        loading: () {
          return Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to add user screen or show dialog
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class UserCard extends ConsumerWidget {
  final User user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      title: Text(user.name ?? ""),
      subtitle: Text(user.email ?? ""),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              // Navigate to edit user screen
            },
            icon: Icon(Icons.edit),
          ),
          IconButton(
            onPressed: () {
              ref.read(userListProvider.notifier).deleteUser(user.id!);
            },
            icon: Icon(Icons.delete),
          ),
        ],
      ),
    );
  }
}
