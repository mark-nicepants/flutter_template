import 'package:flutter_template/data/repositories/user_repository.dart';
import 'package:flutter_template/domain/converters/user_converter.dart';
import 'package:flutter_template/domain/entities/user.dart';
import 'package:flutter_template/domain/use_cases/use_case.dart';
import 'package:flutter_template/shared/inject.dart';

class GetCurrentUser implements UseCase<User> {
  UserRepository get _repo => inject();

  @override
  Future<User> call() async => (await _repo.fetchMe()).toEntity();
}
