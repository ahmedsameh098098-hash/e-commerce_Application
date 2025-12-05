import 'package:e_commerece_online_c13/domain/entity/auth/RegisterresponseEntity.dart';

class RegisterResponseDm extends RegisterResponseEntity{
  RegisterResponseDm({
      super.message,
    super.user,
    super.token,
  super.statusMsg
  });

  RegisterResponseDm.fromJson(dynamic json) {
    message = json['message'];
    statusMsg = json['statusMsg'];
    user = json['user'] != null ? UserDM.fromJson(json['user']) : null;
    token = json['token'];
  }

}

class UserDM extends UserEntity {
  UserDM({
    super.name,
    super.email,
    super.role,
super.statusMsg
  });

  UserDM.fromJson(dynamic json) {
    name = json['name'];
    email = json['email'];
    role = json['role'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['email'] = email;
    map['role'] = role;
    return map;
  }

}