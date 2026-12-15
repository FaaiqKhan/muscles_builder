import 'package:material_ui/material_ui.dart';

class Commons {
  Commons._();

  static void showDefaultSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
        ),
      );
  }
}
