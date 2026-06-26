// lib/game_state/models/game_message.dart
class GameMessage {
  final int day;
  final String text;
  const GameMessage({required this.day, required this.text});

  Map<String, dynamic> toJson() => {'day': day, 'text': text};
  factory GameMessage.fromJson(Map<String, dynamic> json) =>
      GameMessage(day: json['day'], text: json['text']);
}