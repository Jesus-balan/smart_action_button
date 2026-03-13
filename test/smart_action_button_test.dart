import 'package:flutter_test/flutter_test.dart';
import 'package:smart_action_button/smart_action_button.dart';

void main() {
  test('SmartActionController loading state', () {
    final controller = SmartActionController();

    expect(controller.isLoading, false);

    controller.startLoading();
    expect(controller.isLoading, true);

    controller.stopLoading();
    expect(controller.isLoading, false);
  });
}