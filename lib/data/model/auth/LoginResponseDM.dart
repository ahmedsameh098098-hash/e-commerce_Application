import 'package:e_commerece_online_c13/domain/entity/auth/LoginResponseEntity.dart';

class LoginResponseDm extends LoginResponseEntity {
  LoginResponseDm({
      super.message,
    super.user,
    super.token,});

  LoginResponseDm.fromJson(dynamic json) {
    message = json['message'];
    statusMsg = json['statusMsg'];
    user = json['user'] != null ? LoginUserResponseDM.fromJson(json['user']) : null;
    token = json['token'];
  }


}

class LoginUserResponseDM extends LoginUserEntity {
  LoginUserResponseDM({
    super.name,
    super.email,
    super.role,});

  LoginUserResponseDM.fromJson(dynamic json) {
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