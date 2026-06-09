import 'package:flutter_template/ui/features/dev/env_switcher_page.dart';
import 'package:flutter_template/ui/features/home/home_page.dart';
import 'package:go_router/go_router.dart';

List<RouteBase> get appRoutes => [HomePage.route(), EnvSwitcherPage.route()];
