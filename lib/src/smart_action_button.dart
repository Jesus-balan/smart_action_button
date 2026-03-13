import 'package:flutter/material.dart';
import 'action_executor.dart';
import 'smart_action_controller.dart';

class SmartActionButton extends StatefulWidget {
  final Future<void> Function()? action;
  final Widget child;

  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onHover;
  final ValueChanged<bool>? onFocusChange;

  final ButtonStyle? style;
  final FocusNode? focusNode;
  final bool autofocus;
  final Clip? clipBehavior;
  final WidgetStatesController? statesController;

  final Widget? loadingWidget;
  final bool checkInternet;
  final void Function(Object error)? onError;
  final void Function(String message)? onMessage;

  final SmartActionController? controller;

  const SmartActionButton({
    super.key,
    required this.child,
    required this.action,
    this.onLongPress,
    this.onHover,
    this.onFocusChange,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior,
    this.statesController,
    this.loadingWidget,
    this.checkInternet = false,
    this.onError,
    this.onMessage,
    this.controller,
  });

  /// Same API like ElevatedButton.styleFrom
  static ButtonStyle styleFrom({
    Color? foregroundColor,
    Color? backgroundColor,
    EdgeInsetsGeometry? padding,
    double? elevation,
    OutlinedBorder? shape,
  }) {
    return ElevatedButton.styleFrom(
      foregroundColor: foregroundColor,
      backgroundColor: backgroundColor,
      padding: padding,
      elevation: elevation,
      shape: shape,
    );
  }

  /// Icon constructor like ElevatedButton.icon
  factory SmartActionButton.icon({
    Key? key,
    required Future<void> Function()? action,
    required Widget icon,
    required Widget label,
    ButtonStyle? style,
  }) {
    return SmartActionButton(
      key: key,
      action: action,
      style: style,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(width: 8),
          label,
        ],
      ),
    );
  }

  @override
  State<SmartActionButton> createState() => _SmartActionButtonState();
}

class _SmartActionButtonState extends State<SmartActionButton> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();

    _loading = widget.controller?.isLoading ?? false;
    widget.controller?.addListener(_controllerListener);
  }

  void _controllerListener() {
    if (!mounted) return;

    setState(() {
      _loading = widget.controller!.isLoading;
    });
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_controllerListener);
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (_loading) return;

    setState(() => _loading = true);
    widget.controller?.startLoading();

    await ActionExecutor.execute(
      context: context,
      action: widget.action,
      checkInternet: widget.checkInternet,
      onError: widget.onError,
      onMessage: widget.onMessage,
    );

    if (mounted) {
      setState(() => _loading = false);
      widget.controller?.stopLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _loading ? null : _handleTap,
      onLongPress: widget.onLongPress,
      onHover: widget.onHover,
      onFocusChange: widget.onFocusChange,
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      clipBehavior: widget.clipBehavior ?? Clip.none,
      statesController: widget.statesController,
      style: widget.style,
      child: _loading
          ? widget.loadingWidget ??
              const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
          : widget.child,
    );
  }
}