import 'package:le_mans_roller_live_app/data/models/users/user_dto.dart';
import 'package:le_mans_roller_live_app/domain/models/users/user.dart';

extension UserDtoMapper on UserDto {
  User toDomain() {
    return User(
      email: email,
      pseudo: pseudo,
      isConnected: isConnected,
      isVerifiedEmail: isVerifiedEmail,
      createdAt: DateTime.parse(createdAt),
    );
  }
}
