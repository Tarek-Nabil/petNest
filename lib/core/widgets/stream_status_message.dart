import 'package:flutter/material.dart';

class StreamStatusMessage extends StatelessWidget {
  final String message;
  final bool isError;

  const StreamStatusMessage({
    super.key,
    required this.message,
    this.isError = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isError ? Colors.red.shade700 : Colors.grey,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}

String firestoreErrorMessage(Object error) {
  final message = error.toString();
  if (message.contains('permission-denied')) {
    return 'Unable to load data. Check your Firestore permissions.';
  }
  return 'Something went wrong. Please try again.';
}
