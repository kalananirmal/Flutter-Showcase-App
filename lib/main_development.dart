import 'package:flutter_showcase/app/view/app.dart';
import 'package:flutter_showcase/bootstrap.dart';
import 'package:flutter_showcase/utils/settings.dart';

void main() {
  bootstrap(() => const FlutterShowcaseApp(), environment: AppEnvironment.development);
}