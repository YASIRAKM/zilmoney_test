import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:machine_test/models/user_model.dart';
import 'package:machine_test/providers/dio_provider.dart';
import 'package:machine_test/repositeries/user_repository.dart';
import 'package:machine_test/utils/constants.dart';

class UserRepositoryImpl implements UserRepository {
  final DioClient _dioClient;

  UserRepositoryImpl(this._dioClient);

  @override
  Future<List<User>> getUsers() async {
    Response res = await _dioClient.get(usersEndpoint);
    List<User> users = User.listFromJson(res.data);
    return users;
  }

  @override
  Future<User> getUser(int id) async {
    Response res = await _dioClient.get(userEndpoint(id));
    User user = User.fromJson(res.data);
    return user;
  }

  @override
  Future<bool> addUser(User user) async {
    Response res = await _dioClient.post(usersEndpoint, data: user.toJson());
    return res.statusCode == 201;
  }

  @override
  Future<bool> updateUser(User user) async {
    Response res = await _dioClient.put(
      userEndpoint(user.id!),
      data: user.toJson(),
    );
    return res.statusCode == 200;
  }

  @override
  Future<bool> deleteUser(int id) async {
    Response res = await _dioClient.delete(userEndpoint(id));
    return res.statusCode == 200;
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl(ref.read(dioProvider));
});
