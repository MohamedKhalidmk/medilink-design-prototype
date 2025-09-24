class Chat {
  final String id;
  final String name;
  final String lastMessage;
  final DateTime timestamp;
  final bool isActive;

  const Chat({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.timestamp,
    required this.isActive,
  });
}
