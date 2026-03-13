import 'package:flutter/material.dart';
import 'internet_checker.dart';

class ActionExecutor {
  static Future<void> execute({
    required BuildContext context,
    required Future<void> Function()? action,
    bool checkInternet = false,
    void Function(Object error)? onError,
    void Function(String message)? onMessage,
  }) async {
    final messenger = ScaffoldMessenger.of(context);

    try {
      if (checkInternet) {
        final hasInternet = await InternetChecker.hasInternet();

        if (!hasInternet) {
          final message = 'No internet connection';

          if (onMessage != null) {
            onMessage(message);
          } else {
            messenger.showSnackBar(
              const SnackBar(content: Text('No internet connection')),
            );
          }

          return;
        }
      }

      await action?.call();
    } catch (e) {
      onError?.call(e);

      final message = e.toString();

      if (onMessage != null) {
        onMessage(message);
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
    }
  }
}