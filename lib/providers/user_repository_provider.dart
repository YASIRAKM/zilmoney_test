import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:machine_test/models/user_model.dart';
import 'package:machine_test/repositeries/user_repository_impl.dart';

// final userListProvider = FutureProvider.autoDispose<List<User>>((ref) async {
//   return ref.read(userRepositoryProvider).getUsers();
// });
final userProvider = FutureProvider.family.autoDispose<User, int>((
  ref,
  id,
) async {
  return ref.read(userRepositoryProvider).getUser(id);
});

final userAddProvider = FutureProvider.family.autoDispose<bool, User>((
  ref,
  user,
) async {
  return ref.read(userRepositoryProvider).addUser(user);
});
final userUpdateProvider = FutureProvider.family.autoDispose<bool, User>((
  ref,
  user,
) async {
  return ref.read(userRepositoryProvider).updateUser(user);
});
final userDeleteProvider = FutureProvider.family<bool, int>((ref, id) async {
  return ref.read(userRepositoryProvider).deleteUser(id);
});
