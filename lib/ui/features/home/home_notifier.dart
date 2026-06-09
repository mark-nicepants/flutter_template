import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/domain/entities/user.dart';
import 'package:flutter_template/domain/use_cases/get_current_user.dart';

final currentUserProvider = FutureProvider.autoDispose<User>((ref) async {
  return GetCurrentUser().call();
});
