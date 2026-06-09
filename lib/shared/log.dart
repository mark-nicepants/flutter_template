import 'package:flutter_template/shared/contracts/i_logger.dart';
import 'package:flutter_template/shared/inject.dart';

ILogger get log => inject<ILogger>();
