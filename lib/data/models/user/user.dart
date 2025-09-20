import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

// create table main.user
// (
//     id               serial
//         primary key,
//     username         varchar(50)                           not null
//         unique,
//     email            varchar(100)                          not null
//         unique,
//     full_name        varchar(100),
//     profile_pic      varchar(255),
//     is_main          boolean     default false             not null,
//     bio              text,
//     created_at       timestamp   default current_timestamp not null,
//     updated_at       timestamp   default current_timestamp not null,
//     color_code       VARCHAR(7)  default '#FFFFFF',
//     background_color VARCHAR(30) default 'white',
//     background_pic   TEXT        default NULL
// );

@freezed
sealed class User with _$User {
  const factory User({
    required int id,
    required String username,
    required String email,
    String? full_name,
    String? profile_pic,
    @Default(0) int is_main,
    String? color_code,
    String? background_color,
    String? background_pic,
    String? bio,
    required DateTime created_at,
    required DateTime updated_at,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
