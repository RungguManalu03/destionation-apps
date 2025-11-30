import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final int id;
  final String username;

  const UserModel({required this.id, required this.username});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(id: json['id'] ?? 0, username: json['username'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'username': username};
  }

  @override
  List<Object?> get props => [id, username];
}
