import 'package:flutter/material.dart';

enum StateType {
  empty,
  loading,
  error,
  success,
}

class StateView extends StatelessWidget {
  final StateType state;
  final String? message;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final IconData? icon;
  final Widget? customWidget;

  const StateView({
    super.key,
    required this.state,
    this.message,
    this.buttonText,
    this.onButtonPressed,
    this.icon,
    this.customWidget,
  });

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case StateType.loading:
        return _buildLoading();
      case StateType.empty:
        return _buildEmpty();
      case StateType.error:
        return _buildError();
      case StateType.success:
        return _buildSuccess();
    }
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              style: const TextStyle(fontSize: 16, color: Color(0xFF757575)),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon ?? Icons.inbox_outlined,
            size: 64,
            color: const Color(0xFF9E9E9E),
          ),
          const SizedBox(height: 16),
          Text(
            message ?? 'No data available',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1C1B1F),
            ),
            textAlign: TextAlign.center,
          ),
          if (buttonText != null && onButtonPressed != null) ...[
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onButtonPressed,
              child: Text(buttonText!),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon ?? Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          Text(
            message ?? 'Something went wrong',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1C1B1F),
            ),
            textAlign: TextAlign.center,
          ),
          if (buttonText != null && onButtonPressed != null) ...[
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onButtonPressed,
              child: Text(buttonText!),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSuccess() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon ?? Icons.check_circle_outline,
            size: 64,
            color: const Color(0xFF388E3C),
          ),
          const SizedBox(height: 16),
          Text(
            message ?? 'Success',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1C1B1F),
            ),
            textAlign: TextAlign.center,
          ),
          if (buttonText != null && onButtonPressed != null) ...[
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onButtonPressed,
              child: Text(buttonText!),
            ),
          ],
        ],
      ),
    );
  }
}