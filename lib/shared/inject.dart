import 'package:get_it/get_it.dart';

T inject<T extends Object>({String? instanceName}) =>
    GetIt.I<T>(instanceName: instanceName);
