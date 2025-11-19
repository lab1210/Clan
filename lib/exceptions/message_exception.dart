class MessageException implements Exception {
  MessageException({String? message})
      : message = (message == null || message.trim().isEmpty)
            ? 'An unexpected error occurred.'
            : message;

  final String message;

  @override
  String toString() => message;
}

extension ExceptionExtension on String? {
  MessageException get toException {
    final msg =
        (this == null || this!.trim().isEmpty) ? 'An error occurred' : this!;
    return MessageException(message: msg);
  }
}
