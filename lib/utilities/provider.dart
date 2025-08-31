import 'package:provider/provider.dart';
import 'package:testingappxpanca/controller/user_controller.dart';

UserController USER_CONTROLLER(context) => Provider.of(context, listen: false);
// ignore: non_constant_identifier_names
UserController USER_LISTENER(context) => Provider.of(context, listen: true);