import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:machine_test/models/user_model.dart';
import 'package:machine_test/repositeries/user_repository_impl.dart';

class UserListNotifier extends AsyncNotifier<List<User>> {
  @override
  Future<List<User>> build() async {
    return _getUsers();
  }

  Future<List<User>> _getUsers() async {
    return ref.read(userRepositoryProvider).getUsers();
  }

  Future<bool> addUser(User user) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final success = await ref.read(userRepositoryProvider).addUser(user);
      if (success) {
        return _getUsers();
      } else {
        throw Exception("Failed to add user");
      }
    });

    return !state.hasError;
  }

  Future<bool> updateUser(User user) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final success = await ref.read(userRepositoryProvider).updateUser(user);
      if (success) {
        return _getUsers();
      } else {
        throw Exception("Failed to update user");
      }
    });
    return !state.hasError;
  }

  Future<bool> deleteUser(int id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final success = await ref.read(userRepositoryProvider).deleteUser(id);
      if (success) {
        return _getUsers();
      } else {
        throw Exception("Failed to delete user");
      }
    });
    return !state.hasError;
  }
}

final userListProvider = AsyncNotifierProvider<UserListNotifier, List<User>>(
  () {
    return UserListNotifier();
  },
);
