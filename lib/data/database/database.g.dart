// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class User extends Table with TableInfo<User, UserData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  User(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _profilePicMeta = const VerificationMeta(
    'profilePic',
  );
  late final GeneratedColumn<String> profilePic = GeneratedColumn<String>(
    'profile_pic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _accessTokenMeta = const VerificationMeta(
    'accessToken',
  );
  late final GeneratedColumn<String> accessToken = GeneratedColumn<String>(
    'access_token',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _refreshTokenMeta = const VerificationMeta(
    'refreshToken',
  );
  late final GeneratedColumn<String> refreshToken = GeneratedColumn<String>(
    'refresh_token',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isMainMeta = const VerificationMeta('isMain');
  late final GeneratedColumn<bool> isMain = GeneratedColumn<bool>(
    'is_main',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT \'offline\' NOT NULL',
    defaultValue: const CustomExpression('\'offline\''),
  );
  static const VerificationMeta _customStatusMeta = const VerificationMeta(
    'customStatus',
  );
  late final GeneratedColumn<String> customStatus = GeneratedColumn<String>(
    'custom_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _colorCodeMeta = const VerificationMeta(
    'colorCode',
  );
  late final GeneratedColumn<String> colorCode = GeneratedColumn<String>(
    'color_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT \'#5865F2\'',
    defaultValue: const CustomExpression('\'#5865F2\''),
  );
  static const VerificationMeta _backgroundColorMeta = const VerificationMeta(
    'backgroundColor',
  );
  late final GeneratedColumn<String> backgroundColor = GeneratedColumn<String>(
    'background_color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT \'#313338\'',
    defaultValue: const CustomExpression('\'#313338\''),
  );
  static const VerificationMeta _backgroundPicMeta = const VerificationMeta(
    'backgroundPic',
  );
  late final GeneratedColumn<String> backgroundPic = GeneratedColumn<String>(
    'background_pic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isBotMeta = const VerificationMeta('isBot');
  late final GeneratedColumn<bool> isBot = GeneratedColumn<bool>(
    'is_bot',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isVerifiedMeta = const VerificationMeta(
    'isVerified',
  );
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
    'is_verified',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _is2faEnabledMeta = const VerificationMeta(
    'is2faEnabled',
  );
  late final GeneratedColumn<bool> is2faEnabled = GeneratedColumn<bool>(
    'is_2fa_enabled',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    email,
    fullName,
    profilePic,
    accessToken,
    refreshToken,
    isMain,
    status,
    customStatus,
    bio,
    colorCode,
    backgroundColor,
    backgroundPic,
    isBot,
    isVerified,
    is2faEnabled,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('profile_pic')) {
      context.handle(
        _profilePicMeta,
        profilePic.isAcceptableOrUnknown(data['profile_pic']!, _profilePicMeta),
      );
    }
    if (data.containsKey('access_token')) {
      context.handle(
        _accessTokenMeta,
        accessToken.isAcceptableOrUnknown(
          data['access_token']!,
          _accessTokenMeta,
        ),
      );
    }
    if (data.containsKey('refresh_token')) {
      context.handle(
        _refreshTokenMeta,
        refreshToken.isAcceptableOrUnknown(
          data['refresh_token']!,
          _refreshTokenMeta,
        ),
      );
    }
    if (data.containsKey('is_main')) {
      context.handle(
        _isMainMeta,
        isMain.isAcceptableOrUnknown(data['is_main']!, _isMainMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('custom_status')) {
      context.handle(
        _customStatusMeta,
        customStatus.isAcceptableOrUnknown(
          data['custom_status']!,
          _customStatusMeta,
        ),
      );
    }
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
      );
    }
    if (data.containsKey('color_code')) {
      context.handle(
        _colorCodeMeta,
        colorCode.isAcceptableOrUnknown(data['color_code']!, _colorCodeMeta),
      );
    }
    if (data.containsKey('background_color')) {
      context.handle(
        _backgroundColorMeta,
        backgroundColor.isAcceptableOrUnknown(
          data['background_color']!,
          _backgroundColorMeta,
        ),
      );
    }
    if (data.containsKey('background_pic')) {
      context.handle(
        _backgroundPicMeta,
        backgroundPic.isAcceptableOrUnknown(
          data['background_pic']!,
          _backgroundPicMeta,
        ),
      );
    }
    if (data.containsKey('is_bot')) {
      context.handle(
        _isBotMeta,
        isBot.isAcceptableOrUnknown(data['is_bot']!, _isBotMeta),
      );
    }
    if (data.containsKey('is_verified')) {
      context.handle(
        _isVerifiedMeta,
        isVerified.isAcceptableOrUnknown(data['is_verified']!, _isVerifiedMeta),
      );
    }
    if (data.containsKey('is_2fa_enabled')) {
      context.handle(
        _is2faEnabledMeta,
        is2faEnabled.isAcceptableOrUnknown(
          data['is_2fa_enabled']!,
          _is2faEnabledMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      ),
      profilePic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_pic'],
      ),
      accessToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}access_token'],
      ),
      refreshToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}refresh_token'],
      ),
      isMain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_main'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      customStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_status'],
      ),
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      ),
      colorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_code'],
      ),
      backgroundColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background_color'],
      ),
      backgroundPic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background_pic'],
      ),
      isBot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_bot'],
      ),
      isVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_verified'],
      ),
      is2faEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_2fa_enabled'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  User createAlias(String alias) {
    return User(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class UserData extends DataClass implements Insertable<UserData> {
  final int id;
  final String username;
  final String email;
  final String? fullName;
  final String? profilePic;
  final String? accessToken;
  final String? refreshToken;
  final bool isMain;
  final String status;
  final String? customStatus;
  final String? bio;
  final String? colorCode;
  final String? backgroundColor;
  final String? backgroundPic;
  final bool? isBot;
  final bool? isVerified;
  final bool? is2faEnabled;
  final bool? isDeleted;
  final int createdAt;
  final int updatedAt;
  const UserData({
    required this.id,
    required this.username,
    required this.email,
    this.fullName,
    this.profilePic,
    this.accessToken,
    this.refreshToken,
    required this.isMain,
    required this.status,
    this.customStatus,
    this.bio,
    this.colorCode,
    this.backgroundColor,
    this.backgroundPic,
    this.isBot,
    this.isVerified,
    this.is2faEnabled,
    this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['username'] = Variable<String>(username);
    map['email'] = Variable<String>(email);
    if (!nullToAbsent || fullName != null) {
      map['full_name'] = Variable<String>(fullName);
    }
    if (!nullToAbsent || profilePic != null) {
      map['profile_pic'] = Variable<String>(profilePic);
    }
    if (!nullToAbsent || accessToken != null) {
      map['access_token'] = Variable<String>(accessToken);
    }
    if (!nullToAbsent || refreshToken != null) {
      map['refresh_token'] = Variable<String>(refreshToken);
    }
    map['is_main'] = Variable<bool>(isMain);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || customStatus != null) {
      map['custom_status'] = Variable<String>(customStatus);
    }
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    if (!nullToAbsent || colorCode != null) {
      map['color_code'] = Variable<String>(colorCode);
    }
    if (!nullToAbsent || backgroundColor != null) {
      map['background_color'] = Variable<String>(backgroundColor);
    }
    if (!nullToAbsent || backgroundPic != null) {
      map['background_pic'] = Variable<String>(backgroundPic);
    }
    if (!nullToAbsent || isBot != null) {
      map['is_bot'] = Variable<bool>(isBot);
    }
    if (!nullToAbsent || isVerified != null) {
      map['is_verified'] = Variable<bool>(isVerified);
    }
    if (!nullToAbsent || is2faEnabled != null) {
      map['is_2fa_enabled'] = Variable<bool>(is2faEnabled);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserCompanion toCompanion(bool nullToAbsent) {
    return UserCompanion(
      id: Value(id),
      username: Value(username),
      email: Value(email),
      fullName: fullName == null && nullToAbsent
          ? const Value.absent()
          : Value(fullName),
      profilePic: profilePic == null && nullToAbsent
          ? const Value.absent()
          : Value(profilePic),
      accessToken: accessToken == null && nullToAbsent
          ? const Value.absent()
          : Value(accessToken),
      refreshToken: refreshToken == null && nullToAbsent
          ? const Value.absent()
          : Value(refreshToken),
      isMain: Value(isMain),
      status: Value(status),
      customStatus: customStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(customStatus),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
      colorCode: colorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(colorCode),
      backgroundColor: backgroundColor == null && nullToAbsent
          ? const Value.absent()
          : Value(backgroundColor),
      backgroundPic: backgroundPic == null && nullToAbsent
          ? const Value.absent()
          : Value(backgroundPic),
      isBot: isBot == null && nullToAbsent
          ? const Value.absent()
          : Value(isBot),
      isVerified: isVerified == null && nullToAbsent
          ? const Value.absent()
          : Value(isVerified),
      is2faEnabled: is2faEnabled == null && nullToAbsent
          ? const Value.absent()
          : Value(is2faEnabled),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserData(
      id: serializer.fromJson<int>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      email: serializer.fromJson<String>(json['email']),
      fullName: serializer.fromJson<String?>(json['full_name']),
      profilePic: serializer.fromJson<String?>(json['profile_pic']),
      accessToken: serializer.fromJson<String?>(json['access_token']),
      refreshToken: serializer.fromJson<String?>(json['refresh_token']),
      isMain: serializer.fromJson<bool>(json['is_main']),
      status: serializer.fromJson<String>(json['status']),
      customStatus: serializer.fromJson<String?>(json['custom_status']),
      bio: serializer.fromJson<String?>(json['bio']),
      colorCode: serializer.fromJson<String?>(json['color_code']),
      backgroundColor: serializer.fromJson<String?>(json['background_color']),
      backgroundPic: serializer.fromJson<String?>(json['background_pic']),
      isBot: serializer.fromJson<bool?>(json['is_bot']),
      isVerified: serializer.fromJson<bool?>(json['is_verified']),
      is2faEnabled: serializer.fromJson<bool?>(json['is_2fa_enabled']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'username': serializer.toJson<String>(username),
      'email': serializer.toJson<String>(email),
      'full_name': serializer.toJson<String?>(fullName),
      'profile_pic': serializer.toJson<String?>(profilePic),
      'access_token': serializer.toJson<String?>(accessToken),
      'refresh_token': serializer.toJson<String?>(refreshToken),
      'is_main': serializer.toJson<bool>(isMain),
      'status': serializer.toJson<String>(status),
      'custom_status': serializer.toJson<String?>(customStatus),
      'bio': serializer.toJson<String?>(bio),
      'color_code': serializer.toJson<String?>(colorCode),
      'background_color': serializer.toJson<String?>(backgroundColor),
      'background_pic': serializer.toJson<String?>(backgroundPic),
      'is_bot': serializer.toJson<bool?>(isBot),
      'is_verified': serializer.toJson<bool?>(isVerified),
      'is_2fa_enabled': serializer.toJson<bool?>(is2faEnabled),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  UserData copyWith({
    int? id,
    String? username,
    String? email,
    Value<String?> fullName = const Value.absent(),
    Value<String?> profilePic = const Value.absent(),
    Value<String?> accessToken = const Value.absent(),
    Value<String?> refreshToken = const Value.absent(),
    bool? isMain,
    String? status,
    Value<String?> customStatus = const Value.absent(),
    Value<String?> bio = const Value.absent(),
    Value<String?> colorCode = const Value.absent(),
    Value<String?> backgroundColor = const Value.absent(),
    Value<String?> backgroundPic = const Value.absent(),
    Value<bool?> isBot = const Value.absent(),
    Value<bool?> isVerified = const Value.absent(),
    Value<bool?> is2faEnabled = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => UserData(
    id: id ?? this.id,
    username: username ?? this.username,
    email: email ?? this.email,
    fullName: fullName.present ? fullName.value : this.fullName,
    profilePic: profilePic.present ? profilePic.value : this.profilePic,
    accessToken: accessToken.present ? accessToken.value : this.accessToken,
    refreshToken: refreshToken.present ? refreshToken.value : this.refreshToken,
    isMain: isMain ?? this.isMain,
    status: status ?? this.status,
    customStatus: customStatus.present ? customStatus.value : this.customStatus,
    bio: bio.present ? bio.value : this.bio,
    colorCode: colorCode.present ? colorCode.value : this.colorCode,
    backgroundColor: backgroundColor.present
        ? backgroundColor.value
        : this.backgroundColor,
    backgroundPic: backgroundPic.present
        ? backgroundPic.value
        : this.backgroundPic,
    isBot: isBot.present ? isBot.value : this.isBot,
    isVerified: isVerified.present ? isVerified.value : this.isVerified,
    is2faEnabled: is2faEnabled.present ? is2faEnabled.value : this.is2faEnabled,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserData copyWithCompanion(UserCompanion data) {
    return UserData(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      email: data.email.present ? data.email.value : this.email,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      profilePic: data.profilePic.present
          ? data.profilePic.value
          : this.profilePic,
      accessToken: data.accessToken.present
          ? data.accessToken.value
          : this.accessToken,
      refreshToken: data.refreshToken.present
          ? data.refreshToken.value
          : this.refreshToken,
      isMain: data.isMain.present ? data.isMain.value : this.isMain,
      status: data.status.present ? data.status.value : this.status,
      customStatus: data.customStatus.present
          ? data.customStatus.value
          : this.customStatus,
      bio: data.bio.present ? data.bio.value : this.bio,
      colorCode: data.colorCode.present ? data.colorCode.value : this.colorCode,
      backgroundColor: data.backgroundColor.present
          ? data.backgroundColor.value
          : this.backgroundColor,
      backgroundPic: data.backgroundPic.present
          ? data.backgroundPic.value
          : this.backgroundPic,
      isBot: data.isBot.present ? data.isBot.value : this.isBot,
      isVerified: data.isVerified.present
          ? data.isVerified.value
          : this.isVerified,
      is2faEnabled: data.is2faEnabled.present
          ? data.is2faEnabled.value
          : this.is2faEnabled,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserData(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('profilePic: $profilePic, ')
          ..write('accessToken: $accessToken, ')
          ..write('refreshToken: $refreshToken, ')
          ..write('isMain: $isMain, ')
          ..write('status: $status, ')
          ..write('customStatus: $customStatus, ')
          ..write('bio: $bio, ')
          ..write('colorCode: $colorCode, ')
          ..write('backgroundColor: $backgroundColor, ')
          ..write('backgroundPic: $backgroundPic, ')
          ..write('isBot: $isBot, ')
          ..write('isVerified: $isVerified, ')
          ..write('is2faEnabled: $is2faEnabled, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    username,
    email,
    fullName,
    profilePic,
    accessToken,
    refreshToken,
    isMain,
    status,
    customStatus,
    bio,
    colorCode,
    backgroundColor,
    backgroundPic,
    isBot,
    isVerified,
    is2faEnabled,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserData &&
          other.id == this.id &&
          other.username == this.username &&
          other.email == this.email &&
          other.fullName == this.fullName &&
          other.profilePic == this.profilePic &&
          other.accessToken == this.accessToken &&
          other.refreshToken == this.refreshToken &&
          other.isMain == this.isMain &&
          other.status == this.status &&
          other.customStatus == this.customStatus &&
          other.bio == this.bio &&
          other.colorCode == this.colorCode &&
          other.backgroundColor == this.backgroundColor &&
          other.backgroundPic == this.backgroundPic &&
          other.isBot == this.isBot &&
          other.isVerified == this.isVerified &&
          other.is2faEnabled == this.is2faEnabled &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserCompanion extends UpdateCompanion<UserData> {
  final Value<int> id;
  final Value<String> username;
  final Value<String> email;
  final Value<String?> fullName;
  final Value<String?> profilePic;
  final Value<String?> accessToken;
  final Value<String?> refreshToken;
  final Value<bool> isMain;
  final Value<String> status;
  final Value<String?> customStatus;
  final Value<String?> bio;
  final Value<String?> colorCode;
  final Value<String?> backgroundColor;
  final Value<String?> backgroundPic;
  final Value<bool?> isBot;
  final Value<bool?> isVerified;
  final Value<bool?> is2faEnabled;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const UserCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.email = const Value.absent(),
    this.fullName = const Value.absent(),
    this.profilePic = const Value.absent(),
    this.accessToken = const Value.absent(),
    this.refreshToken = const Value.absent(),
    this.isMain = const Value.absent(),
    this.status = const Value.absent(),
    this.customStatus = const Value.absent(),
    this.bio = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.backgroundColor = const Value.absent(),
    this.backgroundPic = const Value.absent(),
    this.isBot = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.is2faEnabled = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserCompanion.insert({
    this.id = const Value.absent(),
    required String username,
    required String email,
    this.fullName = const Value.absent(),
    this.profilePic = const Value.absent(),
    this.accessToken = const Value.absent(),
    this.refreshToken = const Value.absent(),
    this.isMain = const Value.absent(),
    this.status = const Value.absent(),
    this.customStatus = const Value.absent(),
    this.bio = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.backgroundColor = const Value.absent(),
    this.backgroundPic = const Value.absent(),
    this.isBot = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.is2faEnabled = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : username = Value(username),
       email = Value(email);
  static Insertable<UserData> custom({
    Expression<int>? id,
    Expression<String>? username,
    Expression<String>? email,
    Expression<String>? fullName,
    Expression<String>? profilePic,
    Expression<String>? accessToken,
    Expression<String>? refreshToken,
    Expression<bool>? isMain,
    Expression<String>? status,
    Expression<String>? customStatus,
    Expression<String>? bio,
    Expression<String>? colorCode,
    Expression<String>? backgroundColor,
    Expression<String>? backgroundPic,
    Expression<bool>? isBot,
    Expression<bool>? isVerified,
    Expression<bool>? is2faEnabled,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (email != null) 'email': email,
      if (fullName != null) 'full_name': fullName,
      if (profilePic != null) 'profile_pic': profilePic,
      if (accessToken != null) 'access_token': accessToken,
      if (refreshToken != null) 'refresh_token': refreshToken,
      if (isMain != null) 'is_main': isMain,
      if (status != null) 'status': status,
      if (customStatus != null) 'custom_status': customStatus,
      if (bio != null) 'bio': bio,
      if (colorCode != null) 'color_code': colorCode,
      if (backgroundColor != null) 'background_color': backgroundColor,
      if (backgroundPic != null) 'background_pic': backgroundPic,
      if (isBot != null) 'is_bot': isBot,
      if (isVerified != null) 'is_verified': isVerified,
      if (is2faEnabled != null) 'is_2fa_enabled': is2faEnabled,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserCompanion copyWith({
    Value<int>? id,
    Value<String>? username,
    Value<String>? email,
    Value<String?>? fullName,
    Value<String?>? profilePic,
    Value<String?>? accessToken,
    Value<String?>? refreshToken,
    Value<bool>? isMain,
    Value<String>? status,
    Value<String?>? customStatus,
    Value<String?>? bio,
    Value<String?>? colorCode,
    Value<String?>? backgroundColor,
    Value<String?>? backgroundPic,
    Value<bool?>? isBot,
    Value<bool?>? isVerified,
    Value<bool?>? is2faEnabled,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return UserCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      profilePic: profilePic ?? this.profilePic,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      isMain: isMain ?? this.isMain,
      status: status ?? this.status,
      customStatus: customStatus ?? this.customStatus,
      bio: bio ?? this.bio,
      colorCode: colorCode ?? this.colorCode,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundPic: backgroundPic ?? this.backgroundPic,
      isBot: isBot ?? this.isBot,
      isVerified: isVerified ?? this.isVerified,
      is2faEnabled: is2faEnabled ?? this.is2faEnabled,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (profilePic.present) {
      map['profile_pic'] = Variable<String>(profilePic.value);
    }
    if (accessToken.present) {
      map['access_token'] = Variable<String>(accessToken.value);
    }
    if (refreshToken.present) {
      map['refresh_token'] = Variable<String>(refreshToken.value);
    }
    if (isMain.present) {
      map['is_main'] = Variable<bool>(isMain.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (customStatus.present) {
      map['custom_status'] = Variable<String>(customStatus.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (colorCode.present) {
      map['color_code'] = Variable<String>(colorCode.value);
    }
    if (backgroundColor.present) {
      map['background_color'] = Variable<String>(backgroundColor.value);
    }
    if (backgroundPic.present) {
      map['background_pic'] = Variable<String>(backgroundPic.value);
    }
    if (isBot.present) {
      map['is_bot'] = Variable<bool>(isBot.value);
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    if (is2faEnabled.present) {
      map['is_2fa_enabled'] = Variable<bool>(is2faEnabled.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('profilePic: $profilePic, ')
          ..write('accessToken: $accessToken, ')
          ..write('refreshToken: $refreshToken, ')
          ..write('isMain: $isMain, ')
          ..write('status: $status, ')
          ..write('customStatus: $customStatus, ')
          ..write('bio: $bio, ')
          ..write('colorCode: $colorCode, ')
          ..write('backgroundColor: $backgroundColor, ')
          ..write('backgroundPic: $backgroundPic, ')
          ..write('isBot: $isBot, ')
          ..write('isVerified: $isVerified, ')
          ..write('is2faEnabled: $is2faEnabled, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class Server extends Table with TableInfo<Server, ServerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Server(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _bannerMeta = const VerificationMeta('banner');
  late final GeneratedColumn<String> banner = GeneratedColumn<String>(
    'banner',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  late final GeneratedColumn<int> ownerId = GeneratedColumn<int>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _regionMeta = const VerificationMeta('region');
  late final GeneratedColumn<String> region = GeneratedColumn<String>(
    'region',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT \'auto\'',
    defaultValue: const CustomExpression('\'auto\''),
  );
  static const VerificationMeta _memberCountMeta = const VerificationMeta(
    'memberCount',
  );
  late final GeneratedColumn<int> memberCount = GeneratedColumn<int>(
    'member_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 1',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _isVerifiedMeta = const VerificationMeta(
    'isVerified',
  );
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
    'is_verified',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _vanityUrlMeta = const VerificationMeta(
    'vanityUrl',
  );
  late final GeneratedColumn<String> vanityUrl = GeneratedColumn<String>(
    'vanity_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'UNIQUE',
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    icon,
    banner,
    description,
    ownerId,
    region,
    memberCount,
    isVerified,
    vanityUrl,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'server';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('banner')) {
      context.handle(
        _bannerMeta,
        banner.isAcceptableOrUnknown(data['banner']!, _bannerMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('region')) {
      context.handle(
        _regionMeta,
        region.isAcceptableOrUnknown(data['region']!, _regionMeta),
      );
    }
    if (data.containsKey('member_count')) {
      context.handle(
        _memberCountMeta,
        memberCount.isAcceptableOrUnknown(
          data['member_count']!,
          _memberCountMeta,
        ),
      );
    }
    if (data.containsKey('is_verified')) {
      context.handle(
        _isVerifiedMeta,
        isVerified.isAcceptableOrUnknown(data['is_verified']!, _isVerifiedMeta),
      );
    }
    if (data.containsKey('vanity_url')) {
      context.handle(
        _vanityUrlMeta,
        vanityUrl.isAcceptableOrUnknown(data['vanity_url']!, _vanityUrlMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      banner: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}banner'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}owner_id'],
      )!,
      region: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region'],
      ),
      memberCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}member_count'],
      ),
      isVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_verified'],
      ),
      vanityUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vanity_url'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Server createAlias(String alias) {
    return Server(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ServerData extends DataClass implements Insertable<ServerData> {
  final int id;
  final String name;
  final String? icon;
  final String? banner;
  final String? description;
  final int ownerId;
  final String? region;
  final int? memberCount;
  final bool? isVerified;
  final String? vanityUrl;
  final bool? isDeleted;
  final int createdAt;
  final int updatedAt;
  const ServerData({
    required this.id,
    required this.name,
    this.icon,
    this.banner,
    this.description,
    required this.ownerId,
    this.region,
    this.memberCount,
    this.isVerified,
    this.vanityUrl,
    this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || banner != null) {
      map['banner'] = Variable<String>(banner);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['owner_id'] = Variable<int>(ownerId);
    if (!nullToAbsent || region != null) {
      map['region'] = Variable<String>(region);
    }
    if (!nullToAbsent || memberCount != null) {
      map['member_count'] = Variable<int>(memberCount);
    }
    if (!nullToAbsent || isVerified != null) {
      map['is_verified'] = Variable<bool>(isVerified);
    }
    if (!nullToAbsent || vanityUrl != null) {
      map['vanity_url'] = Variable<String>(vanityUrl);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ServerCompanion toCompanion(bool nullToAbsent) {
    return ServerCompanion(
      id: Value(id),
      name: Value(name),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      banner: banner == null && nullToAbsent
          ? const Value.absent()
          : Value(banner),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      ownerId: Value(ownerId),
      region: region == null && nullToAbsent
          ? const Value.absent()
          : Value(region),
      memberCount: memberCount == null && nullToAbsent
          ? const Value.absent()
          : Value(memberCount),
      isVerified: isVerified == null && nullToAbsent
          ? const Value.absent()
          : Value(isVerified),
      vanityUrl: vanityUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(vanityUrl),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ServerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String?>(json['icon']),
      banner: serializer.fromJson<String?>(json['banner']),
      description: serializer.fromJson<String?>(json['description']),
      ownerId: serializer.fromJson<int>(json['owner_id']),
      region: serializer.fromJson<String?>(json['region']),
      memberCount: serializer.fromJson<int?>(json['member_count']),
      isVerified: serializer.fromJson<bool?>(json['is_verified']),
      vanityUrl: serializer.fromJson<String?>(json['vanity_url']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String?>(icon),
      'banner': serializer.toJson<String?>(banner),
      'description': serializer.toJson<String?>(description),
      'owner_id': serializer.toJson<int>(ownerId),
      'region': serializer.toJson<String?>(region),
      'member_count': serializer.toJson<int?>(memberCount),
      'is_verified': serializer.toJson<bool?>(isVerified),
      'vanity_url': serializer.toJson<String?>(vanityUrl),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  ServerData copyWith({
    int? id,
    String? name,
    Value<String?> icon = const Value.absent(),
    Value<String?> banner = const Value.absent(),
    Value<String?> description = const Value.absent(),
    int? ownerId,
    Value<String?> region = const Value.absent(),
    Value<int?> memberCount = const Value.absent(),
    Value<bool?> isVerified = const Value.absent(),
    Value<String?> vanityUrl = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => ServerData(
    id: id ?? this.id,
    name: name ?? this.name,
    icon: icon.present ? icon.value : this.icon,
    banner: banner.present ? banner.value : this.banner,
    description: description.present ? description.value : this.description,
    ownerId: ownerId ?? this.ownerId,
    region: region.present ? region.value : this.region,
    memberCount: memberCount.present ? memberCount.value : this.memberCount,
    isVerified: isVerified.present ? isVerified.value : this.isVerified,
    vanityUrl: vanityUrl.present ? vanityUrl.value : this.vanityUrl,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ServerData copyWithCompanion(ServerCompanion data) {
    return ServerData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      banner: data.banner.present ? data.banner.value : this.banner,
      description: data.description.present
          ? data.description.value
          : this.description,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      region: data.region.present ? data.region.value : this.region,
      memberCount: data.memberCount.present
          ? data.memberCount.value
          : this.memberCount,
      isVerified: data.isVerified.present
          ? data.isVerified.value
          : this.isVerified,
      vanityUrl: data.vanityUrl.present ? data.vanityUrl.value : this.vanityUrl,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('banner: $banner, ')
          ..write('description: $description, ')
          ..write('ownerId: $ownerId, ')
          ..write('region: $region, ')
          ..write('memberCount: $memberCount, ')
          ..write('isVerified: $isVerified, ')
          ..write('vanityUrl: $vanityUrl, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    icon,
    banner,
    description,
    ownerId,
    region,
    memberCount,
    isVerified,
    vanityUrl,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerData &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.banner == this.banner &&
          other.description == this.description &&
          other.ownerId == this.ownerId &&
          other.region == this.region &&
          other.memberCount == this.memberCount &&
          other.isVerified == this.isVerified &&
          other.vanityUrl == this.vanityUrl &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ServerCompanion extends UpdateCompanion<ServerData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> icon;
  final Value<String?> banner;
  final Value<String?> description;
  final Value<int> ownerId;
  final Value<String?> region;
  final Value<int?> memberCount;
  final Value<bool?> isVerified;
  final Value<String?> vanityUrl;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const ServerCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.banner = const Value.absent(),
    this.description = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.region = const Value.absent(),
    this.memberCount = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.vanityUrl = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ServerCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.icon = const Value.absent(),
    this.banner = const Value.absent(),
    this.description = const Value.absent(),
    required int ownerId,
    this.region = const Value.absent(),
    this.memberCount = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.vanityUrl = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       ownerId = Value(ownerId);
  static Insertable<ServerData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<String>? banner,
    Expression<String>? description,
    Expression<int>? ownerId,
    Expression<String>? region,
    Expression<int>? memberCount,
    Expression<bool>? isVerified,
    Expression<String>? vanityUrl,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (banner != null) 'banner': banner,
      if (description != null) 'description': description,
      if (ownerId != null) 'owner_id': ownerId,
      if (region != null) 'region': region,
      if (memberCount != null) 'member_count': memberCount,
      if (isVerified != null) 'is_verified': isVerified,
      if (vanityUrl != null) 'vanity_url': vanityUrl,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ServerCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? icon,
    Value<String?>? banner,
    Value<String?>? description,
    Value<int>? ownerId,
    Value<String?>? region,
    Value<int?>? memberCount,
    Value<bool?>? isVerified,
    Value<String?>? vanityUrl,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return ServerCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      banner: banner ?? this.banner,
      description: description ?? this.description,
      ownerId: ownerId ?? this.ownerId,
      region: region ?? this.region,
      memberCount: memberCount ?? this.memberCount,
      isVerified: isVerified ?? this.isVerified,
      vanityUrl: vanityUrl ?? this.vanityUrl,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (banner.present) {
      map['banner'] = Variable<String>(banner.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<int>(ownerId.value);
    }
    if (region.present) {
      map['region'] = Variable<String>(region.value);
    }
    if (memberCount.present) {
      map['member_count'] = Variable<int>(memberCount.value);
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    if (vanityUrl.present) {
      map['vanity_url'] = Variable<String>(vanityUrl.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServerCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('banner: $banner, ')
          ..write('description: $description, ')
          ..write('ownerId: $ownerId, ')
          ..write('region: $region, ')
          ..write('memberCount: $memberCount, ')
          ..write('isVerified: $isVerified, ')
          ..write('vanityUrl: $vanityUrl, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class AuditLog extends Table with TableInfo<AuditLog, AuditLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  AuditLog(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES server ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES user ON DELETE SET NULL',
  );
  static const VerificationMeta _actionsMeta = const VerificationMeta(
    'actions',
  );
  late final GeneratedColumn<String> actions = GeneratedColumn<String>(
    'actions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  late final GeneratedColumn<int> targetId = GeneratedColumn<int>(
    'target_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _changessMeta = const VerificationMeta(
    'changess',
  );
  late final GeneratedColumn<String> changess = GeneratedColumn<String>(
    'changess',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    userId,
    actions,
    targetId,
    targetType,
    changess,
    reason,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('actions')) {
      context.handle(
        _actionsMeta,
        actions.isAcceptableOrUnknown(data['actions']!, _actionsMeta),
      );
    } else if (isInserting) {
      context.missing(_actionsMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    }
    if (data.containsKey('changess')) {
      context.handle(
        _changessMeta,
        changess.isAcceptableOrUnknown(data['changess']!, _changessMeta),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      ),
      actions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actions'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_id'],
      ),
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      ),
      changess: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}changess'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  AuditLog createAlias(String alias) {
    return AuditLog(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class AuditLogData extends DataClass implements Insertable<AuditLogData> {
  final int id;
  final int serverId;
  final int? userId;
  final String actions;
  final int? targetId;
  final String? targetType;
  final String? changess;
  final String? reason;
  final int createdAt;
  const AuditLogData({
    required this.id,
    required this.serverId,
    this.userId,
    required this.actions,
    this.targetId,
    this.targetType,
    this.changess,
    this.reason,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['server_id'] = Variable<int>(serverId);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    map['actions'] = Variable<String>(actions);
    if (!nullToAbsent || targetId != null) {
      map['target_id'] = Variable<int>(targetId);
    }
    if (!nullToAbsent || targetType != null) {
      map['target_type'] = Variable<String>(targetType);
    }
    if (!nullToAbsent || changess != null) {
      map['changess'] = Variable<String>(changess);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  AuditLogCompanion toCompanion(bool nullToAbsent) {
    return AuditLogCompanion(
      id: Value(id),
      serverId: Value(serverId),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      actions: Value(actions),
      targetId: targetId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetId),
      targetType: targetType == null && nullToAbsent
          ? const Value.absent()
          : Value(targetType),
      changess: changess == null && nullToAbsent
          ? const Value.absent()
          : Value(changess),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLogData(
      id: serializer.fromJson<int>(json['id']),
      serverId: serializer.fromJson<int>(json['server_id']),
      userId: serializer.fromJson<int?>(json['user_id']),
      actions: serializer.fromJson<String>(json['actions']),
      targetId: serializer.fromJson<int?>(json['target_id']),
      targetType: serializer.fromJson<String?>(json['target_type']),
      changess: serializer.fromJson<String?>(json['changess']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'server_id': serializer.toJson<int>(serverId),
      'user_id': serializer.toJson<int?>(userId),
      'actions': serializer.toJson<String>(actions),
      'target_id': serializer.toJson<int?>(targetId),
      'target_type': serializer.toJson<String?>(targetType),
      'changess': serializer.toJson<String?>(changess),
      'reason': serializer.toJson<String?>(reason),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  AuditLogData copyWith({
    int? id,
    int? serverId,
    Value<int?> userId = const Value.absent(),
    String? actions,
    Value<int?> targetId = const Value.absent(),
    Value<String?> targetType = const Value.absent(),
    Value<String?> changess = const Value.absent(),
    Value<String?> reason = const Value.absent(),
    int? createdAt,
  }) => AuditLogData(
    id: id ?? this.id,
    serverId: serverId ?? this.serverId,
    userId: userId.present ? userId.value : this.userId,
    actions: actions ?? this.actions,
    targetId: targetId.present ? targetId.value : this.targetId,
    targetType: targetType.present ? targetType.value : this.targetType,
    changess: changess.present ? changess.value : this.changess,
    reason: reason.present ? reason.value : this.reason,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditLogData copyWithCompanion(AuditLogCompanion data) {
    return AuditLogData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      userId: data.userId.present ? data.userId.value : this.userId,
      actions: data.actions.present ? data.actions.value : this.actions,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      changess: data.changess.present ? data.changess.value : this.changess,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('userId: $userId, ')
          ..write('actions: $actions, ')
          ..write('targetId: $targetId, ')
          ..write('targetType: $targetType, ')
          ..write('changess: $changess, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    userId,
    actions,
    targetId,
    targetType,
    changess,
    reason,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLogData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.userId == this.userId &&
          other.actions == this.actions &&
          other.targetId == this.targetId &&
          other.targetType == this.targetType &&
          other.changess == this.changess &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class AuditLogCompanion extends UpdateCompanion<AuditLogData> {
  final Value<int> id;
  final Value<int> serverId;
  final Value<int?> userId;
  final Value<String> actions;
  final Value<int?> targetId;
  final Value<String?> targetType;
  final Value<String?> changess;
  final Value<String?> reason;
  final Value<int> createdAt;
  const AuditLogCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.userId = const Value.absent(),
    this.actions = const Value.absent(),
    this.targetId = const Value.absent(),
    this.targetType = const Value.absent(),
    this.changess = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AuditLogCompanion.insert({
    this.id = const Value.absent(),
    required int serverId,
    this.userId = const Value.absent(),
    required String actions,
    this.targetId = const Value.absent(),
    this.targetType = const Value.absent(),
    this.changess = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : serverId = Value(serverId),
       actions = Value(actions);
  static Insertable<AuditLogData> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<int>? userId,
    Expression<String>? actions,
    Expression<int>? targetId,
    Expression<String>? targetType,
    Expression<String>? changess,
    Expression<String>? reason,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (userId != null) 'user_id': userId,
      if (actions != null) 'actions': actions,
      if (targetId != null) 'target_id': targetId,
      if (targetType != null) 'target_type': targetType,
      if (changess != null) 'changess': changess,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AuditLogCompanion copyWith({
    Value<int>? id,
    Value<int>? serverId,
    Value<int?>? userId,
    Value<String>? actions,
    Value<int?>? targetId,
    Value<String?>? targetType,
    Value<String?>? changess,
    Value<String?>? reason,
    Value<int>? createdAt,
  }) {
    return AuditLogCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      userId: userId ?? this.userId,
      actions: actions ?? this.actions,
      targetId: targetId ?? this.targetId,
      targetType: targetType ?? this.targetType,
      changess: changess ?? this.changess,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (actions.present) {
      map['actions'] = Variable<String>(actions.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<int>(targetId.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (changess.present) {
      map['changess'] = Variable<String>(changess.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('userId: $userId, ')
          ..write('actions: $actions, ')
          ..write('targetId: $targetId, ')
          ..write('targetType: $targetType, ')
          ..write('changess: $changess, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class UserPresence extends Table
    with TableInfo<UserPresence, UserPresenceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  UserPresence(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'DEFAULT \'offline\' CHECK (status IN (\'online\', \'idle\', \'dnd\', \'offline\', \'invisible\'))',
    defaultValue: const CustomExpression('\'offline\''),
  );
  static const VerificationMeta _customStatusMeta = const VerificationMeta(
    'customStatus',
  );
  late final GeneratedColumn<String> customStatus = GeneratedColumn<String>(
    'custom_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _customStatusEmojiMeta = const VerificationMeta(
    'customStatusEmoji',
  );
  late final GeneratedColumn<String> customStatusEmoji =
      GeneratedColumn<String>(
        'custom_status_emoji',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _customStatusExpiresAtMeta =
      const VerificationMeta('customStatusExpiresAt');
  late final GeneratedColumn<int> customStatusExpiresAt = GeneratedColumn<int>(
    'custom_status_expires_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _activityMeta = const VerificationMeta(
    'activity',
  );
  late final GeneratedColumn<String> activity = GeneratedColumn<String>(
    'activity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lastSeenMeta = const VerificationMeta(
    'lastSeen',
  );
  late final GeneratedColumn<int> lastSeen = GeneratedColumn<int>(
    'last_seen',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\'))',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    status,
    customStatus,
    customStatusEmoji,
    customStatusExpiresAt,
    activity,
    lastSeen,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_presence';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPresenceData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('custom_status')) {
      context.handle(
        _customStatusMeta,
        customStatus.isAcceptableOrUnknown(
          data['custom_status']!,
          _customStatusMeta,
        ),
      );
    }
    if (data.containsKey('custom_status_emoji')) {
      context.handle(
        _customStatusEmojiMeta,
        customStatusEmoji.isAcceptableOrUnknown(
          data['custom_status_emoji']!,
          _customStatusEmojiMeta,
        ),
      );
    }
    if (data.containsKey('custom_status_expires_at')) {
      context.handle(
        _customStatusExpiresAtMeta,
        customStatusExpiresAt.isAcceptableOrUnknown(
          data['custom_status_expires_at']!,
          _customStatusExpiresAtMeta,
        ),
      );
    }
    if (data.containsKey('activity')) {
      context.handle(
        _activityMeta,
        activity.isAcceptableOrUnknown(data['activity']!, _activityMeta),
      );
    }
    if (data.containsKey('last_seen')) {
      context.handle(
        _lastSeenMeta,
        lastSeen.isAcceptableOrUnknown(data['last_seen']!, _lastSeenMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserPresenceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPresenceData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      customStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_status'],
      ),
      customStatusEmoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_status_emoji'],
      ),
      customStatusExpiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}custom_status_expires_at'],
      ),
      activity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity'],
      ),
      lastSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_seen'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  UserPresence createAlias(String alias) {
    return UserPresence(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class UserPresenceData extends DataClass
    implements Insertable<UserPresenceData> {
  final int id;
  final int userId;
  final String? status;
  final String? customStatus;
  final String? customStatusEmoji;
  final int? customStatusExpiresAt;
  final String? activity;
  final int? lastSeen;
  final int updatedAt;
  const UserPresenceData({
    required this.id,
    required this.userId,
    this.status,
    this.customStatus,
    this.customStatusEmoji,
    this.customStatusExpiresAt,
    this.activity,
    this.lastSeen,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<int>(userId);
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || customStatus != null) {
      map['custom_status'] = Variable<String>(customStatus);
    }
    if (!nullToAbsent || customStatusEmoji != null) {
      map['custom_status_emoji'] = Variable<String>(customStatusEmoji);
    }
    if (!nullToAbsent || customStatusExpiresAt != null) {
      map['custom_status_expires_at'] = Variable<int>(customStatusExpiresAt);
    }
    if (!nullToAbsent || activity != null) {
      map['activity'] = Variable<String>(activity);
    }
    if (!nullToAbsent || lastSeen != null) {
      map['last_seen'] = Variable<int>(lastSeen);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserPresenceCompanion toCompanion(bool nullToAbsent) {
    return UserPresenceCompanion(
      id: Value(id),
      userId: Value(userId),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      customStatus: customStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(customStatus),
      customStatusEmoji: customStatusEmoji == null && nullToAbsent
          ? const Value.absent()
          : Value(customStatusEmoji),
      customStatusExpiresAt: customStatusExpiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(customStatusExpiresAt),
      activity: activity == null && nullToAbsent
          ? const Value.absent()
          : Value(activity),
      lastSeen: lastSeen == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSeen),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserPresenceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPresenceData(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int>(json['user_id']),
      status: serializer.fromJson<String?>(json['status']),
      customStatus: serializer.fromJson<String?>(json['custom_status']),
      customStatusEmoji: serializer.fromJson<String?>(
        json['custom_status_emoji'],
      ),
      customStatusExpiresAt: serializer.fromJson<int?>(
        json['custom_status_expires_at'],
      ),
      activity: serializer.fromJson<String?>(json['activity']),
      lastSeen: serializer.fromJson<int?>(json['last_seen']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'user_id': serializer.toJson<int>(userId),
      'status': serializer.toJson<String?>(status),
      'custom_status': serializer.toJson<String?>(customStatus),
      'custom_status_emoji': serializer.toJson<String?>(customStatusEmoji),
      'custom_status_expires_at': serializer.toJson<int?>(
        customStatusExpiresAt,
      ),
      'activity': serializer.toJson<String?>(activity),
      'last_seen': serializer.toJson<int?>(lastSeen),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  UserPresenceData copyWith({
    int? id,
    int? userId,
    Value<String?> status = const Value.absent(),
    Value<String?> customStatus = const Value.absent(),
    Value<String?> customStatusEmoji = const Value.absent(),
    Value<int?> customStatusExpiresAt = const Value.absent(),
    Value<String?> activity = const Value.absent(),
    Value<int?> lastSeen = const Value.absent(),
    int? updatedAt,
  }) => UserPresenceData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    status: status.present ? status.value : this.status,
    customStatus: customStatus.present ? customStatus.value : this.customStatus,
    customStatusEmoji: customStatusEmoji.present
        ? customStatusEmoji.value
        : this.customStatusEmoji,
    customStatusExpiresAt: customStatusExpiresAt.present
        ? customStatusExpiresAt.value
        : this.customStatusExpiresAt,
    activity: activity.present ? activity.value : this.activity,
    lastSeen: lastSeen.present ? lastSeen.value : this.lastSeen,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserPresenceData copyWithCompanion(UserPresenceCompanion data) {
    return UserPresenceData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      status: data.status.present ? data.status.value : this.status,
      customStatus: data.customStatus.present
          ? data.customStatus.value
          : this.customStatus,
      customStatusEmoji: data.customStatusEmoji.present
          ? data.customStatusEmoji.value
          : this.customStatusEmoji,
      customStatusExpiresAt: data.customStatusExpiresAt.present
          ? data.customStatusExpiresAt.value
          : this.customStatusExpiresAt,
      activity: data.activity.present ? data.activity.value : this.activity,
      lastSeen: data.lastSeen.present ? data.lastSeen.value : this.lastSeen,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPresenceData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('status: $status, ')
          ..write('customStatus: $customStatus, ')
          ..write('customStatusEmoji: $customStatusEmoji, ')
          ..write('customStatusExpiresAt: $customStatusExpiresAt, ')
          ..write('activity: $activity, ')
          ..write('lastSeen: $lastSeen, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    status,
    customStatus,
    customStatusEmoji,
    customStatusExpiresAt,
    activity,
    lastSeen,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPresenceData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.status == this.status &&
          other.customStatus == this.customStatus &&
          other.customStatusEmoji == this.customStatusEmoji &&
          other.customStatusExpiresAt == this.customStatusExpiresAt &&
          other.activity == this.activity &&
          other.lastSeen == this.lastSeen &&
          other.updatedAt == this.updatedAt);
}

class UserPresenceCompanion extends UpdateCompanion<UserPresenceData> {
  final Value<int> id;
  final Value<int> userId;
  final Value<String?> status;
  final Value<String?> customStatus;
  final Value<String?> customStatusEmoji;
  final Value<int?> customStatusExpiresAt;
  final Value<String?> activity;
  final Value<int?> lastSeen;
  final Value<int> updatedAt;
  const UserPresenceCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.status = const Value.absent(),
    this.customStatus = const Value.absent(),
    this.customStatusEmoji = const Value.absent(),
    this.customStatusExpiresAt = const Value.absent(),
    this.activity = const Value.absent(),
    this.lastSeen = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserPresenceCompanion.insert({
    this.id = const Value.absent(),
    required int userId,
    this.status = const Value.absent(),
    this.customStatus = const Value.absent(),
    this.customStatusEmoji = const Value.absent(),
    this.customStatusExpiresAt = const Value.absent(),
    this.activity = const Value.absent(),
    this.lastSeen = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : userId = Value(userId);
  static Insertable<UserPresenceData> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<String>? status,
    Expression<String>? customStatus,
    Expression<String>? customStatusEmoji,
    Expression<int>? customStatusExpiresAt,
    Expression<String>? activity,
    Expression<int>? lastSeen,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (status != null) 'status': status,
      if (customStatus != null) 'custom_status': customStatus,
      if (customStatusEmoji != null) 'custom_status_emoji': customStatusEmoji,
      if (customStatusExpiresAt != null)
        'custom_status_expires_at': customStatusExpiresAt,
      if (activity != null) 'activity': activity,
      if (lastSeen != null) 'last_seen': lastSeen,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserPresenceCompanion copyWith({
    Value<int>? id,
    Value<int>? userId,
    Value<String?>? status,
    Value<String?>? customStatus,
    Value<String?>? customStatusEmoji,
    Value<int?>? customStatusExpiresAt,
    Value<String?>? activity,
    Value<int?>? lastSeen,
    Value<int>? updatedAt,
  }) {
    return UserPresenceCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      customStatus: customStatus ?? this.customStatus,
      customStatusEmoji: customStatusEmoji ?? this.customStatusEmoji,
      customStatusExpiresAt:
          customStatusExpiresAt ?? this.customStatusExpiresAt,
      activity: activity ?? this.activity,
      lastSeen: lastSeen ?? this.lastSeen,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (customStatus.present) {
      map['custom_status'] = Variable<String>(customStatus.value);
    }
    if (customStatusEmoji.present) {
      map['custom_status_emoji'] = Variable<String>(customStatusEmoji.value);
    }
    if (customStatusExpiresAt.present) {
      map['custom_status_expires_at'] = Variable<int>(
        customStatusExpiresAt.value,
      );
    }
    if (activity.present) {
      map['activity'] = Variable<String>(activity.value);
    }
    if (lastSeen.present) {
      map['last_seen'] = Variable<int>(lastSeen.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPresenceCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('status: $status, ')
          ..write('customStatus: $customStatus, ')
          ..write('customStatusEmoji: $customStatusEmoji, ')
          ..write('customStatusExpiresAt: $customStatusExpiresAt, ')
          ..write('activity: $activity, ')
          ..write('lastSeen: $lastSeen, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class Channel extends Table with TableInfo<Channel, ChannelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Channel(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES channel(id)ON DELETE SET NULL',
  );
  static const VerificationMeta _uniqueIdMeta = const VerificationMeta(
    'uniqueId',
  );
  late final GeneratedColumn<String> uniqueId = GeneratedColumn<String>(
    'unique_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'DEFAULT \'text\' NOT NULL CHECK (type IN (\'text\', \'voice\', \'category\', \'announcement\', \'stage\', \'forum\', \'dm\', \'group_dm\'))',
    defaultValue: const CustomExpression('\'text\''),
  );
  static const VerificationMeta _picMeta = const VerificationMeta('pic');
  late final GeneratedColumn<String> pic = GeneratedColumn<String>(
    'pic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0 NOT NULL',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _topicMeta = const VerificationMeta('topic');
  late final GeneratedColumn<String> topic = GeneratedColumn<String>(
    'topic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isNsfwMeta = const VerificationMeta('isNsfw');
  late final GeneratedColumn<bool> isNsfw = GeneratedColumn<bool>(
    'is_nsfw',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _slowmodeDelayMeta = const VerificationMeta(
    'slowmodeDelay',
  );
  late final GeneratedColumn<int> slowmodeDelay = GeneratedColumn<int>(
    'slowmode_delay',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _userLimitMeta = const VerificationMeta(
    'userLimit',
  );
  late final GeneratedColumn<int> userLimit = GeneratedColumn<int>(
    'user_limit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _bitrateMeta = const VerificationMeta(
    'bitrate',
  );
  late final GeneratedColumn<int> bitrate = GeneratedColumn<int>(
    'bitrate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 64000',
    defaultValue: const CustomExpression('64000'),
  );
  static const VerificationMeta _isPrivateMeta = const VerificationMeta(
    'isPrivate',
  );
  late final GeneratedColumn<bool> isPrivate = GeneratedColumn<bool>(
    'is_private',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT NULL',
    defaultValue: const CustomExpression('NULL'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    categoryId,
    uniqueId,
    name,
    type,
    pic,
    position,
    topic,
    description,
    isNsfw,
    slowmodeDelay,
    userLimit,
    bitrate,
    isPrivate,
    isDeleted,
    groupId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channel';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChannelData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('unique_id')) {
      context.handle(
        _uniqueIdMeta,
        uniqueId.isAcceptableOrUnknown(data['unique_id']!, _uniqueIdMeta),
      );
    } else if (isInserting) {
      context.missing(_uniqueIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('pic')) {
      context.handle(
        _picMeta,
        pic.isAcceptableOrUnknown(data['pic']!, _picMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('topic')) {
      context.handle(
        _topicMeta,
        topic.isAcceptableOrUnknown(data['topic']!, _topicMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_nsfw')) {
      context.handle(
        _isNsfwMeta,
        isNsfw.isAcceptableOrUnknown(data['is_nsfw']!, _isNsfwMeta),
      );
    }
    if (data.containsKey('slowmode_delay')) {
      context.handle(
        _slowmodeDelayMeta,
        slowmodeDelay.isAcceptableOrUnknown(
          data['slowmode_delay']!,
          _slowmodeDelayMeta,
        ),
      );
    }
    if (data.containsKey('user_limit')) {
      context.handle(
        _userLimitMeta,
        userLimit.isAcceptableOrUnknown(data['user_limit']!, _userLimitMeta),
      );
    }
    if (data.containsKey('bitrate')) {
      context.handle(
        _bitrateMeta,
        bitrate.isAcceptableOrUnknown(data['bitrate']!, _bitrateMeta),
      );
    }
    if (data.containsKey('is_private')) {
      context.handle(
        _isPrivateMeta,
        isPrivate.isAcceptableOrUnknown(data['is_private']!, _isPrivateMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChannelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChannelData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      ),
      uniqueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unique_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      pic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pic'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      topic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isNsfw: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_nsfw'],
      ),
      slowmodeDelay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slowmode_delay'],
      ),
      userLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_limit'],
      ),
      bitrate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bitrate'],
      ),
      isPrivate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_private'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Channel createAlias(String alias) {
    return Channel(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ChannelData extends DataClass implements Insertable<ChannelData> {
  final int id;
  final int? serverId;
  final int? categoryId;
  final String uniqueId;
  final String name;
  final String type;
  final String? pic;
  final int position;
  final String? topic;
  final String? description;
  final bool? isNsfw;
  final int? slowmodeDelay;
  final int? userLimit;
  final int? bitrate;
  final bool? isPrivate;
  final bool? isDeleted;
  final int? groupId;
  final int createdAt;
  final int updatedAt;
  const ChannelData({
    required this.id,
    this.serverId,
    this.categoryId,
    required this.uniqueId,
    required this.name,
    required this.type,
    this.pic,
    required this.position,
    this.topic,
    this.description,
    this.isNsfw,
    this.slowmodeDelay,
    this.userLimit,
    this.bitrate,
    this.isPrivate,
    this.isDeleted,
    this.groupId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['unique_id'] = Variable<String>(uniqueId);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || pic != null) {
      map['pic'] = Variable<String>(pic);
    }
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || topic != null) {
      map['topic'] = Variable<String>(topic);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || isNsfw != null) {
      map['is_nsfw'] = Variable<bool>(isNsfw);
    }
    if (!nullToAbsent || slowmodeDelay != null) {
      map['slowmode_delay'] = Variable<int>(slowmodeDelay);
    }
    if (!nullToAbsent || userLimit != null) {
      map['user_limit'] = Variable<int>(userLimit);
    }
    if (!nullToAbsent || bitrate != null) {
      map['bitrate'] = Variable<int>(bitrate);
    }
    if (!nullToAbsent || isPrivate != null) {
      map['is_private'] = Variable<bool>(isPrivate);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    if (!nullToAbsent || groupId != null) {
      map['group_id'] = Variable<int>(groupId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ChannelCompanion toCompanion(bool nullToAbsent) {
    return ChannelCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      uniqueId: Value(uniqueId),
      name: Value(name),
      type: Value(type),
      pic: pic == null && nullToAbsent ? const Value.absent() : Value(pic),
      position: Value(position),
      topic: topic == null && nullToAbsent
          ? const Value.absent()
          : Value(topic),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isNsfw: isNsfw == null && nullToAbsent
          ? const Value.absent()
          : Value(isNsfw),
      slowmodeDelay: slowmodeDelay == null && nullToAbsent
          ? const Value.absent()
          : Value(slowmodeDelay),
      userLimit: userLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(userLimit),
      bitrate: bitrate == null && nullToAbsent
          ? const Value.absent()
          : Value(bitrate),
      isPrivate: isPrivate == null && nullToAbsent
          ? const Value.absent()
          : Value(isPrivate),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      groupId: groupId == null && nullToAbsent
          ? const Value.absent()
          : Value(groupId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ChannelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChannelData(
      id: serializer.fromJson<int>(json['id']),
      serverId: serializer.fromJson<int?>(json['server_id']),
      categoryId: serializer.fromJson<int?>(json['category_id']),
      uniqueId: serializer.fromJson<String>(json['unique_id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      pic: serializer.fromJson<String?>(json['pic']),
      position: serializer.fromJson<int>(json['position']),
      topic: serializer.fromJson<String?>(json['topic']),
      description: serializer.fromJson<String?>(json['description']),
      isNsfw: serializer.fromJson<bool?>(json['is_nsfw']),
      slowmodeDelay: serializer.fromJson<int?>(json['slowmode_delay']),
      userLimit: serializer.fromJson<int?>(json['user_limit']),
      bitrate: serializer.fromJson<int?>(json['bitrate']),
      isPrivate: serializer.fromJson<bool?>(json['is_private']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      groupId: serializer.fromJson<int?>(json['group_id']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'server_id': serializer.toJson<int?>(serverId),
      'category_id': serializer.toJson<int?>(categoryId),
      'unique_id': serializer.toJson<String>(uniqueId),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'pic': serializer.toJson<String?>(pic),
      'position': serializer.toJson<int>(position),
      'topic': serializer.toJson<String?>(topic),
      'description': serializer.toJson<String?>(description),
      'is_nsfw': serializer.toJson<bool?>(isNsfw),
      'slowmode_delay': serializer.toJson<int?>(slowmodeDelay),
      'user_limit': serializer.toJson<int?>(userLimit),
      'bitrate': serializer.toJson<int?>(bitrate),
      'is_private': serializer.toJson<bool?>(isPrivate),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'group_id': serializer.toJson<int?>(groupId),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  ChannelData copyWith({
    int? id,
    Value<int?> serverId = const Value.absent(),
    Value<int?> categoryId = const Value.absent(),
    String? uniqueId,
    String? name,
    String? type,
    Value<String?> pic = const Value.absent(),
    int? position,
    Value<String?> topic = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<bool?> isNsfw = const Value.absent(),
    Value<int?> slowmodeDelay = const Value.absent(),
    Value<int?> userLimit = const Value.absent(),
    Value<int?> bitrate = const Value.absent(),
    Value<bool?> isPrivate = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    Value<int?> groupId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => ChannelData(
    id: id ?? this.id,
    serverId: serverId.present ? serverId.value : this.serverId,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    uniqueId: uniqueId ?? this.uniqueId,
    name: name ?? this.name,
    type: type ?? this.type,
    pic: pic.present ? pic.value : this.pic,
    position: position ?? this.position,
    topic: topic.present ? topic.value : this.topic,
    description: description.present ? description.value : this.description,
    isNsfw: isNsfw.present ? isNsfw.value : this.isNsfw,
    slowmodeDelay: slowmodeDelay.present
        ? slowmodeDelay.value
        : this.slowmodeDelay,
    userLimit: userLimit.present ? userLimit.value : this.userLimit,
    bitrate: bitrate.present ? bitrate.value : this.bitrate,
    isPrivate: isPrivate.present ? isPrivate.value : this.isPrivate,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    groupId: groupId.present ? groupId.value : this.groupId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ChannelData copyWithCompanion(ChannelCompanion data) {
    return ChannelData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      uniqueId: data.uniqueId.present ? data.uniqueId.value : this.uniqueId,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      pic: data.pic.present ? data.pic.value : this.pic,
      position: data.position.present ? data.position.value : this.position,
      topic: data.topic.present ? data.topic.value : this.topic,
      description: data.description.present
          ? data.description.value
          : this.description,
      isNsfw: data.isNsfw.present ? data.isNsfw.value : this.isNsfw,
      slowmodeDelay: data.slowmodeDelay.present
          ? data.slowmodeDelay.value
          : this.slowmodeDelay,
      userLimit: data.userLimit.present ? data.userLimit.value : this.userLimit,
      bitrate: data.bitrate.present ? data.bitrate.value : this.bitrate,
      isPrivate: data.isPrivate.present ? data.isPrivate.value : this.isPrivate,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('categoryId: $categoryId, ')
          ..write('uniqueId: $uniqueId, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('pic: $pic, ')
          ..write('position: $position, ')
          ..write('topic: $topic, ')
          ..write('description: $description, ')
          ..write('isNsfw: $isNsfw, ')
          ..write('slowmodeDelay: $slowmodeDelay, ')
          ..write('userLimit: $userLimit, ')
          ..write('bitrate: $bitrate, ')
          ..write('isPrivate: $isPrivate, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('groupId: $groupId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    categoryId,
    uniqueId,
    name,
    type,
    pic,
    position,
    topic,
    description,
    isNsfw,
    slowmodeDelay,
    userLimit,
    bitrate,
    isPrivate,
    isDeleted,
    groupId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.categoryId == this.categoryId &&
          other.uniqueId == this.uniqueId &&
          other.name == this.name &&
          other.type == this.type &&
          other.pic == this.pic &&
          other.position == this.position &&
          other.topic == this.topic &&
          other.description == this.description &&
          other.isNsfw == this.isNsfw &&
          other.slowmodeDelay == this.slowmodeDelay &&
          other.userLimit == this.userLimit &&
          other.bitrate == this.bitrate &&
          other.isPrivate == this.isPrivate &&
          other.isDeleted == this.isDeleted &&
          other.groupId == this.groupId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ChannelCompanion extends UpdateCompanion<ChannelData> {
  final Value<int> id;
  final Value<int?> serverId;
  final Value<int?> categoryId;
  final Value<String> uniqueId;
  final Value<String> name;
  final Value<String> type;
  final Value<String?> pic;
  final Value<int> position;
  final Value<String?> topic;
  final Value<String?> description;
  final Value<bool?> isNsfw;
  final Value<int?> slowmodeDelay;
  final Value<int?> userLimit;
  final Value<int?> bitrate;
  final Value<bool?> isPrivate;
  final Value<bool?> isDeleted;
  final Value<int?> groupId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const ChannelCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.uniqueId = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.pic = const Value.absent(),
    this.position = const Value.absent(),
    this.topic = const Value.absent(),
    this.description = const Value.absent(),
    this.isNsfw = const Value.absent(),
    this.slowmodeDelay = const Value.absent(),
    this.userLimit = const Value.absent(),
    this.bitrate = const Value.absent(),
    this.isPrivate = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.groupId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ChannelCompanion.insert({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.categoryId = const Value.absent(),
    required String uniqueId,
    required String name,
    this.type = const Value.absent(),
    this.pic = const Value.absent(),
    this.position = const Value.absent(),
    this.topic = const Value.absent(),
    this.description = const Value.absent(),
    this.isNsfw = const Value.absent(),
    this.slowmodeDelay = const Value.absent(),
    this.userLimit = const Value.absent(),
    this.bitrate = const Value.absent(),
    this.isPrivate = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.groupId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : uniqueId = Value(uniqueId),
       name = Value(name);
  static Insertable<ChannelData> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<int>? categoryId,
    Expression<String>? uniqueId,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? pic,
    Expression<int>? position,
    Expression<String>? topic,
    Expression<String>? description,
    Expression<bool>? isNsfw,
    Expression<int>? slowmodeDelay,
    Expression<int>? userLimit,
    Expression<int>? bitrate,
    Expression<bool>? isPrivate,
    Expression<bool>? isDeleted,
    Expression<int>? groupId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (categoryId != null) 'category_id': categoryId,
      if (uniqueId != null) 'unique_id': uniqueId,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (pic != null) 'pic': pic,
      if (position != null) 'position': position,
      if (topic != null) 'topic': topic,
      if (description != null) 'description': description,
      if (isNsfw != null) 'is_nsfw': isNsfw,
      if (slowmodeDelay != null) 'slowmode_delay': slowmodeDelay,
      if (userLimit != null) 'user_limit': userLimit,
      if (bitrate != null) 'bitrate': bitrate,
      if (isPrivate != null) 'is_private': isPrivate,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (groupId != null) 'group_id': groupId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ChannelCompanion copyWith({
    Value<int>? id,
    Value<int?>? serverId,
    Value<int?>? categoryId,
    Value<String>? uniqueId,
    Value<String>? name,
    Value<String>? type,
    Value<String?>? pic,
    Value<int>? position,
    Value<String?>? topic,
    Value<String?>? description,
    Value<bool?>? isNsfw,
    Value<int?>? slowmodeDelay,
    Value<int?>? userLimit,
    Value<int?>? bitrate,
    Value<bool?>? isPrivate,
    Value<bool?>? isDeleted,
    Value<int?>? groupId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return ChannelCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      categoryId: categoryId ?? this.categoryId,
      uniqueId: uniqueId ?? this.uniqueId,
      name: name ?? this.name,
      type: type ?? this.type,
      pic: pic ?? this.pic,
      position: position ?? this.position,
      topic: topic ?? this.topic,
      description: description ?? this.description,
      isNsfw: isNsfw ?? this.isNsfw,
      slowmodeDelay: slowmodeDelay ?? this.slowmodeDelay,
      userLimit: userLimit ?? this.userLimit,
      bitrate: bitrate ?? this.bitrate,
      isPrivate: isPrivate ?? this.isPrivate,
      isDeleted: isDeleted ?? this.isDeleted,
      groupId: groupId ?? this.groupId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (uniqueId.present) {
      map['unique_id'] = Variable<String>(uniqueId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (pic.present) {
      map['pic'] = Variable<String>(pic.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (topic.present) {
      map['topic'] = Variable<String>(topic.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isNsfw.present) {
      map['is_nsfw'] = Variable<bool>(isNsfw.value);
    }
    if (slowmodeDelay.present) {
      map['slowmode_delay'] = Variable<int>(slowmodeDelay.value);
    }
    if (userLimit.present) {
      map['user_limit'] = Variable<int>(userLimit.value);
    }
    if (bitrate.present) {
      map['bitrate'] = Variable<int>(bitrate.value);
    }
    if (isPrivate.present) {
      map['is_private'] = Variable<bool>(isPrivate.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('categoryId: $categoryId, ')
          ..write('uniqueId: $uniqueId, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('pic: $pic, ')
          ..write('position: $position, ')
          ..write('topic: $topic, ')
          ..write('description: $description, ')
          ..write('isNsfw: $isNsfw, ')
          ..write('slowmodeDelay: $slowmodeDelay, ')
          ..write('userLimit: $userLimit, ')
          ..write('bitrate: $bitrate, ')
          ..write('isPrivate: $isPrivate, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('groupId: $groupId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class VoiceState extends Table with TableInfo<VoiceState, VoiceStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  VoiceState(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES channel ON DELETE CASCADE',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES server ON DELETE CASCADE',
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _isMutedMeta = const VerificationMeta(
    'isMuted',
  );
  late final GeneratedColumn<bool> isMuted = GeneratedColumn<bool>(
    'is_muted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isDeafenedMeta = const VerificationMeta(
    'isDeafened',
  );
  late final GeneratedColumn<bool> isDeafened = GeneratedColumn<bool>(
    'is_deafened',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _selfMuteMeta = const VerificationMeta(
    'selfMute',
  );
  late final GeneratedColumn<bool> selfMute = GeneratedColumn<bool>(
    'self_mute',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _selfDeafMeta = const VerificationMeta(
    'selfDeaf',
  );
  late final GeneratedColumn<bool> selfDeaf = GeneratedColumn<bool>(
    'self_deaf',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _selfVideoMeta = const VerificationMeta(
    'selfVideo',
  );
  late final GeneratedColumn<bool> selfVideo = GeneratedColumn<bool>(
    'self_video',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _selfStreamMeta = const VerificationMeta(
    'selfStream',
  );
  late final GeneratedColumn<bool> selfStream = GeneratedColumn<bool>(
    'self_stream',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _suppressMeta = const VerificationMeta(
    'suppress',
  );
  late final GeneratedColumn<bool> suppress = GeneratedColumn<bool>(
    'suppress',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  late final GeneratedColumn<int> joinedAt = GeneratedColumn<int>(
    'joined_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    channelId,
    serverId,
    sessionId,
    isMuted,
    isDeafened,
    selfMute,
    selfDeaf,
    selfVideo,
    selfStream,
    suppress,
    joinedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voice_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoiceStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('is_muted')) {
      context.handle(
        _isMutedMeta,
        isMuted.isAcceptableOrUnknown(data['is_muted']!, _isMutedMeta),
      );
    }
    if (data.containsKey('is_deafened')) {
      context.handle(
        _isDeafenedMeta,
        isDeafened.isAcceptableOrUnknown(data['is_deafened']!, _isDeafenedMeta),
      );
    }
    if (data.containsKey('self_mute')) {
      context.handle(
        _selfMuteMeta,
        selfMute.isAcceptableOrUnknown(data['self_mute']!, _selfMuteMeta),
      );
    }
    if (data.containsKey('self_deaf')) {
      context.handle(
        _selfDeafMeta,
        selfDeaf.isAcceptableOrUnknown(data['self_deaf']!, _selfDeafMeta),
      );
    }
    if (data.containsKey('self_video')) {
      context.handle(
        _selfVideoMeta,
        selfVideo.isAcceptableOrUnknown(data['self_video']!, _selfVideoMeta),
      );
    }
    if (data.containsKey('self_stream')) {
      context.handle(
        _selfStreamMeta,
        selfStream.isAcceptableOrUnknown(data['self_stream']!, _selfStreamMeta),
      );
    }
    if (data.containsKey('suppress')) {
      context.handle(
        _suppressMeta,
        suppress.isAcceptableOrUnknown(data['suppress']!, _suppressMeta),
      );
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {userId, channelId},
  ];
  @override
  VoiceStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceStateData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      isMuted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_muted'],
      ),
      isDeafened: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deafened'],
      ),
      selfMute: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}self_mute'],
      ),
      selfDeaf: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}self_deaf'],
      ),
      selfVideo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}self_video'],
      ),
      selfStream: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}self_stream'],
      ),
      suppress: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}suppress'],
      ),
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}joined_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  VoiceState createAlias(String alias) {
    return VoiceState(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(user_id, channel_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class VoiceStateData extends DataClass implements Insertable<VoiceStateData> {
  final int id;
  final int userId;
  final int channelId;
  final int? serverId;
  final String sessionId;
  final bool? isMuted;
  final bool? isDeafened;
  final bool? selfMute;
  final bool? selfDeaf;
  final bool? selfVideo;
  final bool? selfStream;
  final bool? suppress;
  final int joinedAt;
  final int updatedAt;
  const VoiceStateData({
    required this.id,
    required this.userId,
    required this.channelId,
    this.serverId,
    required this.sessionId,
    this.isMuted,
    this.isDeafened,
    this.selfMute,
    this.selfDeaf,
    this.selfVideo,
    this.selfStream,
    this.suppress,
    required this.joinedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<int>(userId);
    map['channel_id'] = Variable<int>(channelId);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    map['session_id'] = Variable<String>(sessionId);
    if (!nullToAbsent || isMuted != null) {
      map['is_muted'] = Variable<bool>(isMuted);
    }
    if (!nullToAbsent || isDeafened != null) {
      map['is_deafened'] = Variable<bool>(isDeafened);
    }
    if (!nullToAbsent || selfMute != null) {
      map['self_mute'] = Variable<bool>(selfMute);
    }
    if (!nullToAbsent || selfDeaf != null) {
      map['self_deaf'] = Variable<bool>(selfDeaf);
    }
    if (!nullToAbsent || selfVideo != null) {
      map['self_video'] = Variable<bool>(selfVideo);
    }
    if (!nullToAbsent || selfStream != null) {
      map['self_stream'] = Variable<bool>(selfStream);
    }
    if (!nullToAbsent || suppress != null) {
      map['suppress'] = Variable<bool>(suppress);
    }
    map['joined_at'] = Variable<int>(joinedAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  VoiceStateCompanion toCompanion(bool nullToAbsent) {
    return VoiceStateCompanion(
      id: Value(id),
      userId: Value(userId),
      channelId: Value(channelId),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      sessionId: Value(sessionId),
      isMuted: isMuted == null && nullToAbsent
          ? const Value.absent()
          : Value(isMuted),
      isDeafened: isDeafened == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeafened),
      selfMute: selfMute == null && nullToAbsent
          ? const Value.absent()
          : Value(selfMute),
      selfDeaf: selfDeaf == null && nullToAbsent
          ? const Value.absent()
          : Value(selfDeaf),
      selfVideo: selfVideo == null && nullToAbsent
          ? const Value.absent()
          : Value(selfVideo),
      selfStream: selfStream == null && nullToAbsent
          ? const Value.absent()
          : Value(selfStream),
      suppress: suppress == null && nullToAbsent
          ? const Value.absent()
          : Value(suppress),
      joinedAt: Value(joinedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VoiceStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceStateData(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int>(json['user_id']),
      channelId: serializer.fromJson<int>(json['channel_id']),
      serverId: serializer.fromJson<int?>(json['server_id']),
      sessionId: serializer.fromJson<String>(json['session_id']),
      isMuted: serializer.fromJson<bool?>(json['is_muted']),
      isDeafened: serializer.fromJson<bool?>(json['is_deafened']),
      selfMute: serializer.fromJson<bool?>(json['self_mute']),
      selfDeaf: serializer.fromJson<bool?>(json['self_deaf']),
      selfVideo: serializer.fromJson<bool?>(json['self_video']),
      selfStream: serializer.fromJson<bool?>(json['self_stream']),
      suppress: serializer.fromJson<bool?>(json['suppress']),
      joinedAt: serializer.fromJson<int>(json['joined_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'user_id': serializer.toJson<int>(userId),
      'channel_id': serializer.toJson<int>(channelId),
      'server_id': serializer.toJson<int?>(serverId),
      'session_id': serializer.toJson<String>(sessionId),
      'is_muted': serializer.toJson<bool?>(isMuted),
      'is_deafened': serializer.toJson<bool?>(isDeafened),
      'self_mute': serializer.toJson<bool?>(selfMute),
      'self_deaf': serializer.toJson<bool?>(selfDeaf),
      'self_video': serializer.toJson<bool?>(selfVideo),
      'self_stream': serializer.toJson<bool?>(selfStream),
      'suppress': serializer.toJson<bool?>(suppress),
      'joined_at': serializer.toJson<int>(joinedAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  VoiceStateData copyWith({
    int? id,
    int? userId,
    int? channelId,
    Value<int?> serverId = const Value.absent(),
    String? sessionId,
    Value<bool?> isMuted = const Value.absent(),
    Value<bool?> isDeafened = const Value.absent(),
    Value<bool?> selfMute = const Value.absent(),
    Value<bool?> selfDeaf = const Value.absent(),
    Value<bool?> selfVideo = const Value.absent(),
    Value<bool?> selfStream = const Value.absent(),
    Value<bool?> suppress = const Value.absent(),
    int? joinedAt,
    int? updatedAt,
  }) => VoiceStateData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    channelId: channelId ?? this.channelId,
    serverId: serverId.present ? serverId.value : this.serverId,
    sessionId: sessionId ?? this.sessionId,
    isMuted: isMuted.present ? isMuted.value : this.isMuted,
    isDeafened: isDeafened.present ? isDeafened.value : this.isDeafened,
    selfMute: selfMute.present ? selfMute.value : this.selfMute,
    selfDeaf: selfDeaf.present ? selfDeaf.value : this.selfDeaf,
    selfVideo: selfVideo.present ? selfVideo.value : this.selfVideo,
    selfStream: selfStream.present ? selfStream.value : this.selfStream,
    suppress: suppress.present ? suppress.value : this.suppress,
    joinedAt: joinedAt ?? this.joinedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VoiceStateData copyWithCompanion(VoiceStateCompanion data) {
    return VoiceStateData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      isMuted: data.isMuted.present ? data.isMuted.value : this.isMuted,
      isDeafened: data.isDeafened.present
          ? data.isDeafened.value
          : this.isDeafened,
      selfMute: data.selfMute.present ? data.selfMute.value : this.selfMute,
      selfDeaf: data.selfDeaf.present ? data.selfDeaf.value : this.selfDeaf,
      selfVideo: data.selfVideo.present ? data.selfVideo.value : this.selfVideo,
      selfStream: data.selfStream.present
          ? data.selfStream.value
          : this.selfStream,
      suppress: data.suppress.present ? data.suppress.value : this.suppress,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceStateData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('channelId: $channelId, ')
          ..write('serverId: $serverId, ')
          ..write('sessionId: $sessionId, ')
          ..write('isMuted: $isMuted, ')
          ..write('isDeafened: $isDeafened, ')
          ..write('selfMute: $selfMute, ')
          ..write('selfDeaf: $selfDeaf, ')
          ..write('selfVideo: $selfVideo, ')
          ..write('selfStream: $selfStream, ')
          ..write('suppress: $suppress, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    channelId,
    serverId,
    sessionId,
    isMuted,
    isDeafened,
    selfMute,
    selfDeaf,
    selfVideo,
    selfStream,
    suppress,
    joinedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceStateData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.channelId == this.channelId &&
          other.serverId == this.serverId &&
          other.sessionId == this.sessionId &&
          other.isMuted == this.isMuted &&
          other.isDeafened == this.isDeafened &&
          other.selfMute == this.selfMute &&
          other.selfDeaf == this.selfDeaf &&
          other.selfVideo == this.selfVideo &&
          other.selfStream == this.selfStream &&
          other.suppress == this.suppress &&
          other.joinedAt == this.joinedAt &&
          other.updatedAt == this.updatedAt);
}

class VoiceStateCompanion extends UpdateCompanion<VoiceStateData> {
  final Value<int> id;
  final Value<int> userId;
  final Value<int> channelId;
  final Value<int?> serverId;
  final Value<String> sessionId;
  final Value<bool?> isMuted;
  final Value<bool?> isDeafened;
  final Value<bool?> selfMute;
  final Value<bool?> selfDeaf;
  final Value<bool?> selfVideo;
  final Value<bool?> selfStream;
  final Value<bool?> suppress;
  final Value<int> joinedAt;
  final Value<int> updatedAt;
  const VoiceStateCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.channelId = const Value.absent(),
    this.serverId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.isMuted = const Value.absent(),
    this.isDeafened = const Value.absent(),
    this.selfMute = const Value.absent(),
    this.selfDeaf = const Value.absent(),
    this.selfVideo = const Value.absent(),
    this.selfStream = const Value.absent(),
    this.suppress = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  VoiceStateCompanion.insert({
    this.id = const Value.absent(),
    required int userId,
    required int channelId,
    this.serverId = const Value.absent(),
    required String sessionId,
    this.isMuted = const Value.absent(),
    this.isDeafened = const Value.absent(),
    this.selfMute = const Value.absent(),
    this.selfDeaf = const Value.absent(),
    this.selfVideo = const Value.absent(),
    this.selfStream = const Value.absent(),
    this.suppress = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : userId = Value(userId),
       channelId = Value(channelId),
       sessionId = Value(sessionId);
  static Insertable<VoiceStateData> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<int>? channelId,
    Expression<int>? serverId,
    Expression<String>? sessionId,
    Expression<bool>? isMuted,
    Expression<bool>? isDeafened,
    Expression<bool>? selfMute,
    Expression<bool>? selfDeaf,
    Expression<bool>? selfVideo,
    Expression<bool>? selfStream,
    Expression<bool>? suppress,
    Expression<int>? joinedAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (channelId != null) 'channel_id': channelId,
      if (serverId != null) 'server_id': serverId,
      if (sessionId != null) 'session_id': sessionId,
      if (isMuted != null) 'is_muted': isMuted,
      if (isDeafened != null) 'is_deafened': isDeafened,
      if (selfMute != null) 'self_mute': selfMute,
      if (selfDeaf != null) 'self_deaf': selfDeaf,
      if (selfVideo != null) 'self_video': selfVideo,
      if (selfStream != null) 'self_stream': selfStream,
      if (suppress != null) 'suppress': suppress,
      if (joinedAt != null) 'joined_at': joinedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  VoiceStateCompanion copyWith({
    Value<int>? id,
    Value<int>? userId,
    Value<int>? channelId,
    Value<int?>? serverId,
    Value<String>? sessionId,
    Value<bool?>? isMuted,
    Value<bool?>? isDeafened,
    Value<bool?>? selfMute,
    Value<bool?>? selfDeaf,
    Value<bool?>? selfVideo,
    Value<bool?>? selfStream,
    Value<bool?>? suppress,
    Value<int>? joinedAt,
    Value<int>? updatedAt,
  }) {
    return VoiceStateCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      channelId: channelId ?? this.channelId,
      serverId: serverId ?? this.serverId,
      sessionId: sessionId ?? this.sessionId,
      isMuted: isMuted ?? this.isMuted,
      isDeafened: isDeafened ?? this.isDeafened,
      selfMute: selfMute ?? this.selfMute,
      selfDeaf: selfDeaf ?? this.selfDeaf,
      selfVideo: selfVideo ?? this.selfVideo,
      selfStream: selfStream ?? this.selfStream,
      suppress: suppress ?? this.suppress,
      joinedAt: joinedAt ?? this.joinedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (isMuted.present) {
      map['is_muted'] = Variable<bool>(isMuted.value);
    }
    if (isDeafened.present) {
      map['is_deafened'] = Variable<bool>(isDeafened.value);
    }
    if (selfMute.present) {
      map['self_mute'] = Variable<bool>(selfMute.value);
    }
    if (selfDeaf.present) {
      map['self_deaf'] = Variable<bool>(selfDeaf.value);
    }
    if (selfVideo.present) {
      map['self_video'] = Variable<bool>(selfVideo.value);
    }
    if (selfStream.present) {
      map['self_stream'] = Variable<bool>(selfStream.value);
    }
    if (suppress.present) {
      map['suppress'] = Variable<bool>(suppress.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<int>(joinedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoiceStateCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('channelId: $channelId, ')
          ..write('serverId: $serverId, ')
          ..write('sessionId: $sessionId, ')
          ..write('isMuted: $isMuted, ')
          ..write('isDeafened: $isDeafened, ')
          ..write('selfMute: $selfMute, ')
          ..write('selfDeaf: $selfDeaf, ')
          ..write('selfVideo: $selfVideo, ')
          ..write('selfStream: $selfStream, ')
          ..write('suppress: $suppress, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class Emoji extends Table with TableInfo<Emoji, EmojiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Emoji(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES server ON DELETE CASCADE',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _creatorIdMeta = const VerificationMeta(
    'creatorId',
  );
  late final GeneratedColumn<int> creatorId = GeneratedColumn<int>(
    'creator_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES user ON DELETE SET NULL',
  );
  static const VerificationMeta _requireColonsMeta = const VerificationMeta(
    'requireColons',
  );
  late final GeneratedColumn<bool> requireColons = GeneratedColumn<bool>(
    'require_colons',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT TRUE',
    defaultValue: const CustomExpression('TRUE'),
  );
  static const VerificationMeta _managedMeta = const VerificationMeta(
    'managed',
  );
  late final GeneratedColumn<bool> managed = GeneratedColumn<bool>(
    'managed',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _animatedMeta = const VerificationMeta(
    'animated',
  );
  late final GeneratedColumn<bool> animated = GeneratedColumn<bool>(
    'animated',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _availableMeta = const VerificationMeta(
    'available',
  );
  late final GeneratedColumn<bool> available = GeneratedColumn<bool>(
    'available',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT TRUE',
    defaultValue: const CustomExpression('TRUE'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    name,
    imageUrl,
    creatorId,
    requireColons,
    managed,
    animated,
    available,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'emoji';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmojiData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('creator_id')) {
      context.handle(
        _creatorIdMeta,
        creatorId.isAcceptableOrUnknown(data['creator_id']!, _creatorIdMeta),
      );
    }
    if (data.containsKey('require_colons')) {
      context.handle(
        _requireColonsMeta,
        requireColons.isAcceptableOrUnknown(
          data['require_colons']!,
          _requireColonsMeta,
        ),
      );
    }
    if (data.containsKey('managed')) {
      context.handle(
        _managedMeta,
        managed.isAcceptableOrUnknown(data['managed']!, _managedMeta),
      );
    }
    if (data.containsKey('animated')) {
      context.handle(
        _animatedMeta,
        animated.isAcceptableOrUnknown(data['animated']!, _animatedMeta),
      );
    }
    if (data.containsKey('available')) {
      context.handle(
        _availableMeta,
        available.isAcceptableOrUnknown(data['available']!, _availableMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {serverId, name},
  ];
  @override
  EmojiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmojiData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      creatorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creator_id'],
      ),
      requireColons: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}require_colons'],
      ),
      managed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}managed'],
      ),
      animated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}animated'],
      ),
      available: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}available'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  Emoji createAlias(String alias) {
    return Emoji(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(server_id, name)'];
  @override
  bool get dontWriteConstraints => true;
}

class EmojiData extends DataClass implements Insertable<EmojiData> {
  final int id;
  final int serverId;
  final String name;
  final String imageUrl;
  final int? creatorId;
  final bool? requireColons;
  final bool? managed;
  final bool? animated;
  final bool? available;
  final bool? isDeleted;
  final int createdAt;
  const EmojiData({
    required this.id,
    required this.serverId,
    required this.name,
    required this.imageUrl,
    this.creatorId,
    this.requireColons,
    this.managed,
    this.animated,
    this.available,
    this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['server_id'] = Variable<int>(serverId);
    map['name'] = Variable<String>(name);
    map['image_url'] = Variable<String>(imageUrl);
    if (!nullToAbsent || creatorId != null) {
      map['creator_id'] = Variable<int>(creatorId);
    }
    if (!nullToAbsent || requireColons != null) {
      map['require_colons'] = Variable<bool>(requireColons);
    }
    if (!nullToAbsent || managed != null) {
      map['managed'] = Variable<bool>(managed);
    }
    if (!nullToAbsent || animated != null) {
      map['animated'] = Variable<bool>(animated);
    }
    if (!nullToAbsent || available != null) {
      map['available'] = Variable<bool>(available);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  EmojiCompanion toCompanion(bool nullToAbsent) {
    return EmojiCompanion(
      id: Value(id),
      serverId: Value(serverId),
      name: Value(name),
      imageUrl: Value(imageUrl),
      creatorId: creatorId == null && nullToAbsent
          ? const Value.absent()
          : Value(creatorId),
      requireColons: requireColons == null && nullToAbsent
          ? const Value.absent()
          : Value(requireColons),
      managed: managed == null && nullToAbsent
          ? const Value.absent()
          : Value(managed),
      animated: animated == null && nullToAbsent
          ? const Value.absent()
          : Value(animated),
      available: available == null && nullToAbsent
          ? const Value.absent()
          : Value(available),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory EmojiData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmojiData(
      id: serializer.fromJson<int>(json['id']),
      serverId: serializer.fromJson<int>(json['server_id']),
      name: serializer.fromJson<String>(json['name']),
      imageUrl: serializer.fromJson<String>(json['image_url']),
      creatorId: serializer.fromJson<int?>(json['creator_id']),
      requireColons: serializer.fromJson<bool?>(json['require_colons']),
      managed: serializer.fromJson<bool?>(json['managed']),
      animated: serializer.fromJson<bool?>(json['animated']),
      available: serializer.fromJson<bool?>(json['available']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'server_id': serializer.toJson<int>(serverId),
      'name': serializer.toJson<String>(name),
      'image_url': serializer.toJson<String>(imageUrl),
      'creator_id': serializer.toJson<int?>(creatorId),
      'require_colons': serializer.toJson<bool?>(requireColons),
      'managed': serializer.toJson<bool?>(managed),
      'animated': serializer.toJson<bool?>(animated),
      'available': serializer.toJson<bool?>(available),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  EmojiData copyWith({
    int? id,
    int? serverId,
    String? name,
    String? imageUrl,
    Value<int?> creatorId = const Value.absent(),
    Value<bool?> requireColons = const Value.absent(),
    Value<bool?> managed = const Value.absent(),
    Value<bool?> animated = const Value.absent(),
    Value<bool?> available = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
  }) => EmojiData(
    id: id ?? this.id,
    serverId: serverId ?? this.serverId,
    name: name ?? this.name,
    imageUrl: imageUrl ?? this.imageUrl,
    creatorId: creatorId.present ? creatorId.value : this.creatorId,
    requireColons: requireColons.present
        ? requireColons.value
        : this.requireColons,
    managed: managed.present ? managed.value : this.managed,
    animated: animated.present ? animated.value : this.animated,
    available: available.present ? available.value : this.available,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  EmojiData copyWithCompanion(EmojiCompanion data) {
    return EmojiData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      creatorId: data.creatorId.present ? data.creatorId.value : this.creatorId,
      requireColons: data.requireColons.present
          ? data.requireColons.value
          : this.requireColons,
      managed: data.managed.present ? data.managed.value : this.managed,
      animated: data.animated.present ? data.animated.value : this.animated,
      available: data.available.present ? data.available.value : this.available,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmojiData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('creatorId: $creatorId, ')
          ..write('requireColons: $requireColons, ')
          ..write('managed: $managed, ')
          ..write('animated: $animated, ')
          ..write('available: $available, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    name,
    imageUrl,
    creatorId,
    requireColons,
    managed,
    animated,
    available,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmojiData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.creatorId == this.creatorId &&
          other.requireColons == this.requireColons &&
          other.managed == this.managed &&
          other.animated == this.animated &&
          other.available == this.available &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class EmojiCompanion extends UpdateCompanion<EmojiData> {
  final Value<int> id;
  final Value<int> serverId;
  final Value<String> name;
  final Value<String> imageUrl;
  final Value<int?> creatorId;
  final Value<bool?> requireColons;
  final Value<bool?> managed;
  final Value<bool?> animated;
  final Value<bool?> available;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  const EmojiCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.creatorId = const Value.absent(),
    this.requireColons = const Value.absent(),
    this.managed = const Value.absent(),
    this.animated = const Value.absent(),
    this.available = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EmojiCompanion.insert({
    this.id = const Value.absent(),
    required int serverId,
    required String name,
    required String imageUrl,
    this.creatorId = const Value.absent(),
    this.requireColons = const Value.absent(),
    this.managed = const Value.absent(),
    this.animated = const Value.absent(),
    this.available = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : serverId = Value(serverId),
       name = Value(name),
       imageUrl = Value(imageUrl);
  static Insertable<EmojiData> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<int>? creatorId,
    Expression<bool>? requireColons,
    Expression<bool>? managed,
    Expression<bool>? animated,
    Expression<bool>? available,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (creatorId != null) 'creator_id': creatorId,
      if (requireColons != null) 'require_colons': requireColons,
      if (managed != null) 'managed': managed,
      if (animated != null) 'animated': animated,
      if (available != null) 'available': available,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EmojiCompanion copyWith({
    Value<int>? id,
    Value<int>? serverId,
    Value<String>? name,
    Value<String>? imageUrl,
    Value<int?>? creatorId,
    Value<bool?>? requireColons,
    Value<bool?>? managed,
    Value<bool?>? animated,
    Value<bool?>? available,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
  }) {
    return EmojiCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      creatorId: creatorId ?? this.creatorId,
      requireColons: requireColons ?? this.requireColons,
      managed: managed ?? this.managed,
      animated: animated ?? this.animated,
      available: available ?? this.available,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (creatorId.present) {
      map['creator_id'] = Variable<int>(creatorId.value);
    }
    if (requireColons.present) {
      map['require_colons'] = Variable<bool>(requireColons.value);
    }
    if (managed.present) {
      map['managed'] = Variable<bool>(managed.value);
    }
    if (animated.present) {
      map['animated'] = Variable<bool>(animated.value);
    }
    if (available.present) {
      map['available'] = Variable<bool>(available.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmojiCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('creatorId: $creatorId, ')
          ..write('requireColons: $requireColons, ')
          ..write('managed: $managed, ')
          ..write('animated: $animated, ')
          ..write('available: $available, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class Ban extends Table with TableInfo<Ban, BanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Ban(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES server ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _moderatorIdMeta = const VerificationMeta(
    'moderatorId',
  );
  late final GeneratedColumn<int> moderatorId = GeneratedColumn<int>(
    'moderator_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE SET NULL',
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  late final GeneratedColumn<int> expiresAt = GeneratedColumn<int>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    userId,
    moderatorId,
    reason,
    expiresAt,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ban';
  @override
  VerificationContext validateIntegrity(
    Insertable<BanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('moderator_id')) {
      context.handle(
        _moderatorIdMeta,
        moderatorId.isAcceptableOrUnknown(
          data['moderator_id']!,
          _moderatorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_moderatorIdMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {serverId, userId},
  ];
  @override
  BanData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      moderatorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}moderator_id'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expires_at'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  Ban createAlias(String alias) {
    return Ban(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(server_id, user_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class BanData extends DataClass implements Insertable<BanData> {
  final int id;
  final int serverId;
  final int userId;
  final int moderatorId;
  final String? reason;
  final int? expiresAt;
  final bool? isDeleted;
  final int createdAt;
  const BanData({
    required this.id,
    required this.serverId,
    required this.userId,
    required this.moderatorId,
    this.reason,
    this.expiresAt,
    this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['server_id'] = Variable<int>(serverId);
    map['user_id'] = Variable<int>(userId);
    map['moderator_id'] = Variable<int>(moderatorId);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<int>(expiresAt);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  BanCompanion toCompanion(bool nullToAbsent) {
    return BanCompanion(
      id: Value(id),
      serverId: Value(serverId),
      userId: Value(userId),
      moderatorId: Value(moderatorId),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory BanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BanData(
      id: serializer.fromJson<int>(json['id']),
      serverId: serializer.fromJson<int>(json['server_id']),
      userId: serializer.fromJson<int>(json['user_id']),
      moderatorId: serializer.fromJson<int>(json['moderator_id']),
      reason: serializer.fromJson<String?>(json['reason']),
      expiresAt: serializer.fromJson<int?>(json['expires_at']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'server_id': serializer.toJson<int>(serverId),
      'user_id': serializer.toJson<int>(userId),
      'moderator_id': serializer.toJson<int>(moderatorId),
      'reason': serializer.toJson<String?>(reason),
      'expires_at': serializer.toJson<int?>(expiresAt),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  BanData copyWith({
    int? id,
    int? serverId,
    int? userId,
    int? moderatorId,
    Value<String?> reason = const Value.absent(),
    Value<int?> expiresAt = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
  }) => BanData(
    id: id ?? this.id,
    serverId: serverId ?? this.serverId,
    userId: userId ?? this.userId,
    moderatorId: moderatorId ?? this.moderatorId,
    reason: reason.present ? reason.value : this.reason,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  BanData copyWithCompanion(BanCompanion data) {
    return BanData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      userId: data.userId.present ? data.userId.value : this.userId,
      moderatorId: data.moderatorId.present
          ? data.moderatorId.value
          : this.moderatorId,
      reason: data.reason.present ? data.reason.value : this.reason,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BanData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('userId: $userId, ')
          ..write('moderatorId: $moderatorId, ')
          ..write('reason: $reason, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    userId,
    moderatorId,
    reason,
    expiresAt,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BanData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.userId == this.userId &&
          other.moderatorId == this.moderatorId &&
          other.reason == this.reason &&
          other.expiresAt == this.expiresAt &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class BanCompanion extends UpdateCompanion<BanData> {
  final Value<int> id;
  final Value<int> serverId;
  final Value<int> userId;
  final Value<int> moderatorId;
  final Value<String?> reason;
  final Value<int?> expiresAt;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  const BanCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.userId = const Value.absent(),
    this.moderatorId = const Value.absent(),
    this.reason = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BanCompanion.insert({
    this.id = const Value.absent(),
    required int serverId,
    required int userId,
    required int moderatorId,
    this.reason = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : serverId = Value(serverId),
       userId = Value(userId),
       moderatorId = Value(moderatorId);
  static Insertable<BanData> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<int>? userId,
    Expression<int>? moderatorId,
    Expression<String>? reason,
    Expression<int>? expiresAt,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (userId != null) 'user_id': userId,
      if (moderatorId != null) 'moderator_id': moderatorId,
      if (reason != null) 'reason': reason,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BanCompanion copyWith({
    Value<int>? id,
    Value<int>? serverId,
    Value<int>? userId,
    Value<int>? moderatorId,
    Value<String?>? reason,
    Value<int?>? expiresAt,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
  }) {
    return BanCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      userId: userId ?? this.userId,
      moderatorId: moderatorId ?? this.moderatorId,
      reason: reason ?? this.reason,
      expiresAt: expiresAt ?? this.expiresAt,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (moderatorId.present) {
      map['moderator_id'] = Variable<int>(moderatorId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<int>(expiresAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BanCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('userId: $userId, ')
          ..write('moderatorId: $moderatorId, ')
          ..write('reason: $reason, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class Invite extends Table with TableInfo<Invite, InviteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Invite(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES server ON DELETE CASCADE',
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES channel ON DELETE CASCADE',
  );
  static const VerificationMeta _inviterIdMeta = const VerificationMeta(
    'inviterId',
  );
  late final GeneratedColumn<int> inviterId = GeneratedColumn<int>(
    'inviter_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _maxUsesMeta = const VerificationMeta(
    'maxUses',
  );
  late final GeneratedColumn<int> maxUses = GeneratedColumn<int>(
    'max_uses',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _usesMeta = const VerificationMeta('uses');
  late final GeneratedColumn<int> uses = GeneratedColumn<int>(
    'uses',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _maxAgeMeta = const VerificationMeta('maxAge');
  late final GeneratedColumn<int> maxAge = GeneratedColumn<int>(
    'max_age',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _temporaryMeta = const VerificationMeta(
    'temporary',
  );
  late final GeneratedColumn<int> temporary = GeneratedColumn<int>(
    'temporary',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<int> isDeleted = GeneratedColumn<int>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  late final GeneratedColumn<int> expiresAt = GeneratedColumn<int>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT NULL',
    defaultValue: const CustomExpression('NULL'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    serverId,
    channelId,
    inviterId,
    maxUses,
    uses,
    maxAge,
    temporary,
    isDeleted,
    createdAt,
    expiresAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invite';
  @override
  VerificationContext validateIntegrity(
    Insertable<InviteData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    }
    if (data.containsKey('inviter_id')) {
      context.handle(
        _inviterIdMeta,
        inviterId.isAcceptableOrUnknown(data['inviter_id']!, _inviterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_inviterIdMeta);
    }
    if (data.containsKey('max_uses')) {
      context.handle(
        _maxUsesMeta,
        maxUses.isAcceptableOrUnknown(data['max_uses']!, _maxUsesMeta),
      );
    }
    if (data.containsKey('uses')) {
      context.handle(
        _usesMeta,
        uses.isAcceptableOrUnknown(data['uses']!, _usesMeta),
      );
    }
    if (data.containsKey('max_age')) {
      context.handle(
        _maxAgeMeta,
        maxAge.isAcceptableOrUnknown(data['max_age']!, _maxAgeMeta),
      );
    }
    if (data.containsKey('temporary')) {
      context.handle(
        _temporaryMeta,
        temporary.isAcceptableOrUnknown(data['temporary']!, _temporaryMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InviteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InviteData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      ),
      inviterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}inviter_id'],
      )!,
      maxUses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_uses'],
      ),
      uses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uses'],
      ),
      maxAge: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_age'],
      ),
      temporary: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}temporary'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expires_at'],
      ),
    );
  }

  @override
  Invite createAlias(String alias) {
    return Invite(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class InviteData extends DataClass implements Insertable<InviteData> {
  final int id;
  final String code;
  final int serverId;
  final int? channelId;
  final int inviterId;
  final int? maxUses;
  final int? uses;
  final int? maxAge;
  final int? temporary;
  final int? isDeleted;
  final int createdAt;
  final int? expiresAt;
  const InviteData({
    required this.id,
    required this.code,
    required this.serverId,
    this.channelId,
    required this.inviterId,
    this.maxUses,
    this.uses,
    this.maxAge,
    this.temporary,
    this.isDeleted,
    required this.createdAt,
    this.expiresAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['server_id'] = Variable<int>(serverId);
    if (!nullToAbsent || channelId != null) {
      map['channel_id'] = Variable<int>(channelId);
    }
    map['inviter_id'] = Variable<int>(inviterId);
    if (!nullToAbsent || maxUses != null) {
      map['max_uses'] = Variable<int>(maxUses);
    }
    if (!nullToAbsent || uses != null) {
      map['uses'] = Variable<int>(uses);
    }
    if (!nullToAbsent || maxAge != null) {
      map['max_age'] = Variable<int>(maxAge);
    }
    if (!nullToAbsent || temporary != null) {
      map['temporary'] = Variable<int>(temporary);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<int>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<int>(expiresAt);
    }
    return map;
  }

  InviteCompanion toCompanion(bool nullToAbsent) {
    return InviteCompanion(
      id: Value(id),
      code: Value(code),
      serverId: Value(serverId),
      channelId: channelId == null && nullToAbsent
          ? const Value.absent()
          : Value(channelId),
      inviterId: Value(inviterId),
      maxUses: maxUses == null && nullToAbsent
          ? const Value.absent()
          : Value(maxUses),
      uses: uses == null && nullToAbsent ? const Value.absent() : Value(uses),
      maxAge: maxAge == null && nullToAbsent
          ? const Value.absent()
          : Value(maxAge),
      temporary: temporary == null && nullToAbsent
          ? const Value.absent()
          : Value(temporary),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
    );
  }

  factory InviteData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InviteData(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      serverId: serializer.fromJson<int>(json['server_id']),
      channelId: serializer.fromJson<int?>(json['channel_id']),
      inviterId: serializer.fromJson<int>(json['inviter_id']),
      maxUses: serializer.fromJson<int?>(json['max_uses']),
      uses: serializer.fromJson<int?>(json['uses']),
      maxAge: serializer.fromJson<int?>(json['max_age']),
      temporary: serializer.fromJson<int?>(json['temporary']),
      isDeleted: serializer.fromJson<int?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      expiresAt: serializer.fromJson<int?>(json['expires_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'server_id': serializer.toJson<int>(serverId),
      'channel_id': serializer.toJson<int?>(channelId),
      'inviter_id': serializer.toJson<int>(inviterId),
      'max_uses': serializer.toJson<int?>(maxUses),
      'uses': serializer.toJson<int?>(uses),
      'max_age': serializer.toJson<int?>(maxAge),
      'temporary': serializer.toJson<int?>(temporary),
      'is_deleted': serializer.toJson<int?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
      'expires_at': serializer.toJson<int?>(expiresAt),
    };
  }

  InviteData copyWith({
    int? id,
    String? code,
    int? serverId,
    Value<int?> channelId = const Value.absent(),
    int? inviterId,
    Value<int?> maxUses = const Value.absent(),
    Value<int?> uses = const Value.absent(),
    Value<int?> maxAge = const Value.absent(),
    Value<int?> temporary = const Value.absent(),
    Value<int?> isDeleted = const Value.absent(),
    int? createdAt,
    Value<int?> expiresAt = const Value.absent(),
  }) => InviteData(
    id: id ?? this.id,
    code: code ?? this.code,
    serverId: serverId ?? this.serverId,
    channelId: channelId.present ? channelId.value : this.channelId,
    inviterId: inviterId ?? this.inviterId,
    maxUses: maxUses.present ? maxUses.value : this.maxUses,
    uses: uses.present ? uses.value : this.uses,
    maxAge: maxAge.present ? maxAge.value : this.maxAge,
    temporary: temporary.present ? temporary.value : this.temporary,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
  );
  InviteData copyWithCompanion(InviteCompanion data) {
    return InviteData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      inviterId: data.inviterId.present ? data.inviterId.value : this.inviterId,
      maxUses: data.maxUses.present ? data.maxUses.value : this.maxUses,
      uses: data.uses.present ? data.uses.value : this.uses,
      maxAge: data.maxAge.present ? data.maxAge.value : this.maxAge,
      temporary: data.temporary.present ? data.temporary.value : this.temporary,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InviteData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('serverId: $serverId, ')
          ..write('channelId: $channelId, ')
          ..write('inviterId: $inviterId, ')
          ..write('maxUses: $maxUses, ')
          ..write('uses: $uses, ')
          ..write('maxAge: $maxAge, ')
          ..write('temporary: $temporary, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    serverId,
    channelId,
    inviterId,
    maxUses,
    uses,
    maxAge,
    temporary,
    isDeleted,
    createdAt,
    expiresAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InviteData &&
          other.id == this.id &&
          other.code == this.code &&
          other.serverId == this.serverId &&
          other.channelId == this.channelId &&
          other.inviterId == this.inviterId &&
          other.maxUses == this.maxUses &&
          other.uses == this.uses &&
          other.maxAge == this.maxAge &&
          other.temporary == this.temporary &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.expiresAt == this.expiresAt);
}

class InviteCompanion extends UpdateCompanion<InviteData> {
  final Value<int> id;
  final Value<String> code;
  final Value<int> serverId;
  final Value<int?> channelId;
  final Value<int> inviterId;
  final Value<int?> maxUses;
  final Value<int?> uses;
  final Value<int?> maxAge;
  final Value<int?> temporary;
  final Value<int?> isDeleted;
  final Value<int> createdAt;
  final Value<int?> expiresAt;
  const InviteCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.serverId = const Value.absent(),
    this.channelId = const Value.absent(),
    this.inviterId = const Value.absent(),
    this.maxUses = const Value.absent(),
    this.uses = const Value.absent(),
    this.maxAge = const Value.absent(),
    this.temporary = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
  });
  InviteCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required int serverId,
    this.channelId = const Value.absent(),
    required int inviterId,
    this.maxUses = const Value.absent(),
    this.uses = const Value.absent(),
    this.maxAge = const Value.absent(),
    this.temporary = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
  }) : code = Value(code),
       serverId = Value(serverId),
       inviterId = Value(inviterId);
  static Insertable<InviteData> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<int>? serverId,
    Expression<int>? channelId,
    Expression<int>? inviterId,
    Expression<int>? maxUses,
    Expression<int>? uses,
    Expression<int>? maxAge,
    Expression<int>? temporary,
    Expression<int>? isDeleted,
    Expression<int>? createdAt,
    Expression<int>? expiresAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (serverId != null) 'server_id': serverId,
      if (channelId != null) 'channel_id': channelId,
      if (inviterId != null) 'inviter_id': inviterId,
      if (maxUses != null) 'max_uses': maxUses,
      if (uses != null) 'uses': uses,
      if (maxAge != null) 'max_age': maxAge,
      if (temporary != null) 'temporary': temporary,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (expiresAt != null) 'expires_at': expiresAt,
    });
  }

  InviteCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<int>? serverId,
    Value<int?>? channelId,
    Value<int>? inviterId,
    Value<int?>? maxUses,
    Value<int?>? uses,
    Value<int?>? maxAge,
    Value<int?>? temporary,
    Value<int?>? isDeleted,
    Value<int>? createdAt,
    Value<int?>? expiresAt,
  }) {
    return InviteCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      serverId: serverId ?? this.serverId,
      channelId: channelId ?? this.channelId,
      inviterId: inviterId ?? this.inviterId,
      maxUses: maxUses ?? this.maxUses,
      uses: uses ?? this.uses,
      maxAge: maxAge ?? this.maxAge,
      temporary: temporary ?? this.temporary,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (inviterId.present) {
      map['inviter_id'] = Variable<int>(inviterId.value);
    }
    if (maxUses.present) {
      map['max_uses'] = Variable<int>(maxUses.value);
    }
    if (uses.present) {
      map['uses'] = Variable<int>(uses.value);
    }
    if (maxAge.present) {
      map['max_age'] = Variable<int>(maxAge.value);
    }
    if (temporary.present) {
      map['temporary'] = Variable<int>(temporary.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<int>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<int>(expiresAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InviteCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('serverId: $serverId, ')
          ..write('channelId: $channelId, ')
          ..write('inviterId: $inviterId, ')
          ..write('maxUses: $maxUses, ')
          ..write('uses: $uses, ')
          ..write('maxAge: $maxAge, ')
          ..write('temporary: $temporary, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }
}

class DmChannel extends Table with TableInfo<DmChannel, DmChannelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  DmChannel(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  late final GeneratedColumn<int> ownerId = GeneratedColumn<int>(
    'owner_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES user ON DELETE SET NULL',
  );
  static const VerificationMeta _isGroupMeta = const VerificationMeta(
    'isGroup',
  );
  late final GeneratedColumn<bool> isGroup = GeneratedColumn<bool>(
    'is_group',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _lastMessageIdMeta = const VerificationMeta(
    'lastMessageId',
  );
  late final GeneratedColumn<String> lastMessageId = GeneratedColumn<String>(
    'last_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lastMessageAtMeta = const VerificationMeta(
    'lastMessageAt',
  );
  late final GeneratedColumn<int> lastMessageAt = GeneratedColumn<int>(
    'last_message_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    icon,
    ownerId,
    isGroup,
    lastMessageId,
    lastMessageAt,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dm_channel';
  @override
  VerificationContext validateIntegrity(
    Insertable<DmChannelData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    }
    if (data.containsKey('is_group')) {
      context.handle(
        _isGroupMeta,
        isGroup.isAcceptableOrUnknown(data['is_group']!, _isGroupMeta),
      );
    }
    if (data.containsKey('last_message_id')) {
      context.handle(
        _lastMessageIdMeta,
        lastMessageId.isAcceptableOrUnknown(
          data['last_message_id']!,
          _lastMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('last_message_at')) {
      context.handle(
        _lastMessageAtMeta,
        lastMessageAt.isAcceptableOrUnknown(
          data['last_message_at']!,
          _lastMessageAtMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DmChannelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DmChannelData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}owner_id'],
      ),
      isGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_group'],
      ),
      lastMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_message_id'],
      ),
      lastMessageAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_message_at'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  DmChannel createAlias(String alias) {
    return DmChannel(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class DmChannelData extends DataClass implements Insertable<DmChannelData> {
  final int id;
  final String? name;
  final String? icon;
  final int? ownerId;
  final bool? isGroup;
  final String? lastMessageId;
  final int? lastMessageAt;
  final bool? isDeleted;
  final int createdAt;
  const DmChannelData({
    required this.id,
    this.name,
    this.icon,
    this.ownerId,
    this.isGroup,
    this.lastMessageId,
    this.lastMessageAt,
    this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || ownerId != null) {
      map['owner_id'] = Variable<int>(ownerId);
    }
    if (!nullToAbsent || isGroup != null) {
      map['is_group'] = Variable<bool>(isGroup);
    }
    if (!nullToAbsent || lastMessageId != null) {
      map['last_message_id'] = Variable<String>(lastMessageId);
    }
    if (!nullToAbsent || lastMessageAt != null) {
      map['last_message_at'] = Variable<int>(lastMessageAt);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  DmChannelCompanion toCompanion(bool nullToAbsent) {
    return DmChannelCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      ownerId: ownerId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerId),
      isGroup: isGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(isGroup),
      lastMessageId: lastMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageId),
      lastMessageAt: lastMessageAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageAt),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory DmChannelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DmChannelData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      icon: serializer.fromJson<String?>(json['icon']),
      ownerId: serializer.fromJson<int?>(json['owner_id']),
      isGroup: serializer.fromJson<bool?>(json['is_group']),
      lastMessageId: serializer.fromJson<String?>(json['last_message_id']),
      lastMessageAt: serializer.fromJson<int?>(json['last_message_at']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String?>(name),
      'icon': serializer.toJson<String?>(icon),
      'owner_id': serializer.toJson<int?>(ownerId),
      'is_group': serializer.toJson<bool?>(isGroup),
      'last_message_id': serializer.toJson<String?>(lastMessageId),
      'last_message_at': serializer.toJson<int?>(lastMessageAt),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  DmChannelData copyWith({
    int? id,
    Value<String?> name = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    Value<int?> ownerId = const Value.absent(),
    Value<bool?> isGroup = const Value.absent(),
    Value<String?> lastMessageId = const Value.absent(),
    Value<int?> lastMessageAt = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
  }) => DmChannelData(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    icon: icon.present ? icon.value : this.icon,
    ownerId: ownerId.present ? ownerId.value : this.ownerId,
    isGroup: isGroup.present ? isGroup.value : this.isGroup,
    lastMessageId: lastMessageId.present
        ? lastMessageId.value
        : this.lastMessageId,
    lastMessageAt: lastMessageAt.present
        ? lastMessageAt.value
        : this.lastMessageAt,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  DmChannelData copyWithCompanion(DmChannelCompanion data) {
    return DmChannelData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      isGroup: data.isGroup.present ? data.isGroup.value : this.isGroup,
      lastMessageId: data.lastMessageId.present
          ? data.lastMessageId.value
          : this.lastMessageId,
      lastMessageAt: data.lastMessageAt.present
          ? data.lastMessageAt.value
          : this.lastMessageAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DmChannelData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('ownerId: $ownerId, ')
          ..write('isGroup: $isGroup, ')
          ..write('lastMessageId: $lastMessageId, ')
          ..write('lastMessageAt: $lastMessageAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    icon,
    ownerId,
    isGroup,
    lastMessageId,
    lastMessageAt,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DmChannelData &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.ownerId == this.ownerId &&
          other.isGroup == this.isGroup &&
          other.lastMessageId == this.lastMessageId &&
          other.lastMessageAt == this.lastMessageAt &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class DmChannelCompanion extends UpdateCompanion<DmChannelData> {
  final Value<int> id;
  final Value<String?> name;
  final Value<String?> icon;
  final Value<int?> ownerId;
  final Value<bool?> isGroup;
  final Value<String?> lastMessageId;
  final Value<int?> lastMessageAt;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  const DmChannelCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.isGroup = const Value.absent(),
    this.lastMessageId = const Value.absent(),
    this.lastMessageAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DmChannelCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.isGroup = const Value.absent(),
    this.lastMessageId = const Value.absent(),
    this.lastMessageAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<DmChannelData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<int>? ownerId,
    Expression<bool>? isGroup,
    Expression<String>? lastMessageId,
    Expression<int>? lastMessageAt,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (ownerId != null) 'owner_id': ownerId,
      if (isGroup != null) 'is_group': isGroup,
      if (lastMessageId != null) 'last_message_id': lastMessageId,
      if (lastMessageAt != null) 'last_message_at': lastMessageAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DmChannelCompanion copyWith({
    Value<int>? id,
    Value<String?>? name,
    Value<String?>? icon,
    Value<int?>? ownerId,
    Value<bool?>? isGroup,
    Value<String?>? lastMessageId,
    Value<int?>? lastMessageAt,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
  }) {
    return DmChannelCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      ownerId: ownerId ?? this.ownerId,
      isGroup: isGroup ?? this.isGroup,
      lastMessageId: lastMessageId ?? this.lastMessageId,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<int>(ownerId.value);
    }
    if (isGroup.present) {
      map['is_group'] = Variable<bool>(isGroup.value);
    }
    if (lastMessageId.present) {
      map['last_message_id'] = Variable<String>(lastMessageId.value);
    }
    if (lastMessageAt.present) {
      map['last_message_at'] = Variable<int>(lastMessageAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DmChannelCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('ownerId: $ownerId, ')
          ..write('isGroup: $isGroup, ')
          ..write('lastMessageId: $lastMessageId, ')
          ..write('lastMessageAt: $lastMessageAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class DmParticipant extends Table
    with TableInfo<DmParticipant, DmParticipantData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  DmParticipant(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _dmChannelIdMeta = const VerificationMeta(
    'dmChannelId',
  );
  late final GeneratedColumn<int> dmChannelId = GeneratedColumn<int>(
    'dm_channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES dm_channel ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _lastReadMessageIdMeta = const VerificationMeta(
    'lastReadMessageId',
  );
  late final GeneratedColumn<String> lastReadMessageId =
      GeneratedColumn<String>(
        'last_read_message_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  late final GeneratedColumn<int> joinedAt = GeneratedColumn<int>(
    'joined_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dmChannelId,
    userId,
    lastReadMessageId,
    joinedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dm_participant';
  @override
  VerificationContext validateIntegrity(
    Insertable<DmParticipantData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dm_channel_id')) {
      context.handle(
        _dmChannelIdMeta,
        dmChannelId.isAcceptableOrUnknown(
          data['dm_channel_id']!,
          _dmChannelIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dmChannelIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('last_read_message_id')) {
      context.handle(
        _lastReadMessageIdMeta,
        lastReadMessageId.isAcceptableOrUnknown(
          data['last_read_message_id']!,
          _lastReadMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {dmChannelId, userId},
  ];
  @override
  DmParticipantData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DmParticipantData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dmChannelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dm_channel_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      lastReadMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_read_message_id'],
      ),
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}joined_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  DmParticipant createAlias(String alias) {
    return DmParticipant(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE(dm_channel_id, user_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class DmParticipantData extends DataClass
    implements Insertable<DmParticipantData> {
  final int id;
  final int dmChannelId;
  final int userId;
  final String? lastReadMessageId;
  final int joinedAt;
  final int updatedAt;
  const DmParticipantData({
    required this.id,
    required this.dmChannelId,
    required this.userId,
    this.lastReadMessageId,
    required this.joinedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dm_channel_id'] = Variable<int>(dmChannelId);
    map['user_id'] = Variable<int>(userId);
    if (!nullToAbsent || lastReadMessageId != null) {
      map['last_read_message_id'] = Variable<String>(lastReadMessageId);
    }
    map['joined_at'] = Variable<int>(joinedAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  DmParticipantCompanion toCompanion(bool nullToAbsent) {
    return DmParticipantCompanion(
      id: Value(id),
      dmChannelId: Value(dmChannelId),
      userId: Value(userId),
      lastReadMessageId: lastReadMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReadMessageId),
      joinedAt: Value(joinedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DmParticipantData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DmParticipantData(
      id: serializer.fromJson<int>(json['id']),
      dmChannelId: serializer.fromJson<int>(json['dm_channel_id']),
      userId: serializer.fromJson<int>(json['user_id']),
      lastReadMessageId: serializer.fromJson<String?>(
        json['last_read_message_id'],
      ),
      joinedAt: serializer.fromJson<int>(json['joined_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dm_channel_id': serializer.toJson<int>(dmChannelId),
      'user_id': serializer.toJson<int>(userId),
      'last_read_message_id': serializer.toJson<String?>(lastReadMessageId),
      'joined_at': serializer.toJson<int>(joinedAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  DmParticipantData copyWith({
    int? id,
    int? dmChannelId,
    int? userId,
    Value<String?> lastReadMessageId = const Value.absent(),
    int? joinedAt,
    int? updatedAt,
  }) => DmParticipantData(
    id: id ?? this.id,
    dmChannelId: dmChannelId ?? this.dmChannelId,
    userId: userId ?? this.userId,
    lastReadMessageId: lastReadMessageId.present
        ? lastReadMessageId.value
        : this.lastReadMessageId,
    joinedAt: joinedAt ?? this.joinedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DmParticipantData copyWithCompanion(DmParticipantCompanion data) {
    return DmParticipantData(
      id: data.id.present ? data.id.value : this.id,
      dmChannelId: data.dmChannelId.present
          ? data.dmChannelId.value
          : this.dmChannelId,
      userId: data.userId.present ? data.userId.value : this.userId,
      lastReadMessageId: data.lastReadMessageId.present
          ? data.lastReadMessageId.value
          : this.lastReadMessageId,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DmParticipantData(')
          ..write('id: $id, ')
          ..write('dmChannelId: $dmChannelId, ')
          ..write('userId: $userId, ')
          ..write('lastReadMessageId: $lastReadMessageId, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dmChannelId,
    userId,
    lastReadMessageId,
    joinedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DmParticipantData &&
          other.id == this.id &&
          other.dmChannelId == this.dmChannelId &&
          other.userId == this.userId &&
          other.lastReadMessageId == this.lastReadMessageId &&
          other.joinedAt == this.joinedAt &&
          other.updatedAt == this.updatedAt);
}

class DmParticipantCompanion extends UpdateCompanion<DmParticipantData> {
  final Value<int> id;
  final Value<int> dmChannelId;
  final Value<int> userId;
  final Value<String?> lastReadMessageId;
  final Value<int> joinedAt;
  final Value<int> updatedAt;
  const DmParticipantCompanion({
    this.id = const Value.absent(),
    this.dmChannelId = const Value.absent(),
    this.userId = const Value.absent(),
    this.lastReadMessageId = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DmParticipantCompanion.insert({
    this.id = const Value.absent(),
    required int dmChannelId,
    required int userId,
    this.lastReadMessageId = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : dmChannelId = Value(dmChannelId),
       userId = Value(userId);
  static Insertable<DmParticipantData> custom({
    Expression<int>? id,
    Expression<int>? dmChannelId,
    Expression<int>? userId,
    Expression<String>? lastReadMessageId,
    Expression<int>? joinedAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dmChannelId != null) 'dm_channel_id': dmChannelId,
      if (userId != null) 'user_id': userId,
      if (lastReadMessageId != null) 'last_read_message_id': lastReadMessageId,
      if (joinedAt != null) 'joined_at': joinedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DmParticipantCompanion copyWith({
    Value<int>? id,
    Value<int>? dmChannelId,
    Value<int>? userId,
    Value<String?>? lastReadMessageId,
    Value<int>? joinedAt,
    Value<int>? updatedAt,
  }) {
    return DmParticipantCompanion(
      id: id ?? this.id,
      dmChannelId: dmChannelId ?? this.dmChannelId,
      userId: userId ?? this.userId,
      lastReadMessageId: lastReadMessageId ?? this.lastReadMessageId,
      joinedAt: joinedAt ?? this.joinedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dmChannelId.present) {
      map['dm_channel_id'] = Variable<int>(dmChannelId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (lastReadMessageId.present) {
      map['last_read_message_id'] = Variable<String>(lastReadMessageId.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<int>(joinedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DmParticipantCompanion(')
          ..write('id: $id, ')
          ..write('dmChannelId: $dmChannelId, ')
          ..write('userId: $userId, ')
          ..write('lastReadMessageId: $lastReadMessageId, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class Message extends Table with TableInfo<Message, MessageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Message(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'UNIQUE PRIMARY KEY',
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES channel ON DELETE CASCADE',
  );
  static const VerificationMeta _reciverIdMeta = const VerificationMeta(
    'reciverId',
  );
  late final GeneratedColumn<int> reciverId = GeneratedColumn<int>(
    'reciver_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _senderIdMeta = const VerificationMeta(
    'senderId',
  );
  late final GeneratedColumn<int> senderId = GeneratedColumn<int>(
    'sender_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _replyToMessageIdMeta = const VerificationMeta(
    'replyToMessageId',
  );
  late final GeneratedColumn<int> replyToMessageId = GeneratedColumn<int>(
    'reply_to_message_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES message ON DELETE SET NULL',
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _messageTypeMeta = const VerificationMeta(
    'messageType',
  );
  late final GeneratedColumn<String> messageType = GeneratedColumn<String>(
    'message_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'DEFAULT \'default\' CHECK (message_type IN (\'default\', \'reply\', \'system\', \'user_join\', \'user_leave\', \'call\', \'pinned\'))',
    defaultValue: const CustomExpression('\'default\''),
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
    'isRead',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isDeliveredMeta = const VerificationMeta(
    'isDelivered',
  );
  late final GeneratedColumn<bool> isDelivered = GeneratedColumn<bool>(
    'isDelivered',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isEditedMeta = const VerificationMeta(
    'isEdited',
  );
  late final GeneratedColumn<bool> isEdited = GeneratedColumn<bool>(
    'is_edited',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isPinnedMeta = const VerificationMeta(
    'isPinned',
  );
  late final GeneratedColumn<bool> isPinned = GeneratedColumn<bool>(
    'is_pinned',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _mentionEveryoneMeta = const VerificationMeta(
    'mentionEveryone',
  );
  late final GeneratedColumn<bool> mentionEveryone = GeneratedColumn<bool>(
    'mention_everyone',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _editedAtMeta = const VerificationMeta(
    'editedAt',
  );
  late final GeneratedColumn<int> editedAt = GeneratedColumn<int>(
    'edited_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    channelId,
    reciverId,
    senderId,
    replyToMessageId,
    content,
    messageType,
    isRead,
    isDelivered,
    isEdited,
    isPinned,
    mentionEveryone,
    isDeleted,
    editedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    }
    if (data.containsKey('reciver_id')) {
      context.handle(
        _reciverIdMeta,
        reciverId.isAcceptableOrUnknown(data['reciver_id']!, _reciverIdMeta),
      );
    }
    if (data.containsKey('sender_id')) {
      context.handle(
        _senderIdMeta,
        senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('reply_to_message_id')) {
      context.handle(
        _replyToMessageIdMeta,
        replyToMessageId.isAcceptableOrUnknown(
          data['reply_to_message_id']!,
          _replyToMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('message_type')) {
      context.handle(
        _messageTypeMeta,
        messageType.isAcceptableOrUnknown(
          data['message_type']!,
          _messageTypeMeta,
        ),
      );
    }
    if (data.containsKey('isRead')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['isRead']!, _isReadMeta),
      );
    }
    if (data.containsKey('isDelivered')) {
      context.handle(
        _isDeliveredMeta,
        isDelivered.isAcceptableOrUnknown(
          data['isDelivered']!,
          _isDeliveredMeta,
        ),
      );
    }
    if (data.containsKey('is_edited')) {
      context.handle(
        _isEditedMeta,
        isEdited.isAcceptableOrUnknown(data['is_edited']!, _isEditedMeta),
      );
    }
    if (data.containsKey('is_pinned')) {
      context.handle(
        _isPinnedMeta,
        isPinned.isAcceptableOrUnknown(data['is_pinned']!, _isPinnedMeta),
      );
    }
    if (data.containsKey('mention_everyone')) {
      context.handle(
        _mentionEveryoneMeta,
        mentionEveryone.isAcceptableOrUnknown(
          data['mention_everyone']!,
          _mentionEveryoneMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('edited_at')) {
      context.handle(
        _editedAtMeta,
        editedAt.isAcceptableOrUnknown(data['edited_at']!, _editedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      ),
      reciverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reciver_id'],
      ),
      senderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sender_id'],
      )!,
      replyToMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reply_to_message_id'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      messageType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_type'],
      ),
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isRead'],
      )!,
      isDelivered: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isDelivered'],
      )!,
      isEdited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_edited'],
      ),
      isPinned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_pinned'],
      ),
      mentionEveryone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mention_everyone'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      editedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}edited_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  Message createAlias(String alias) {
    return Message(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class MessageData extends DataClass implements Insertable<MessageData> {
  final String? id;
  final int? channelId;
  final int? reciverId;
  final int senderId;
  final int? replyToMessageId;
  final String content;
  final String? messageType;
  final bool isRead;
  final bool isDelivered;
  final bool? isEdited;
  final bool? isPinned;
  final bool? mentionEveryone;
  final bool? isDeleted;
  final int? editedAt;
  final int createdAt;
  const MessageData({
    this.id,
    this.channelId,
    this.reciverId,
    required this.senderId,
    this.replyToMessageId,
    required this.content,
    this.messageType,
    required this.isRead,
    required this.isDelivered,
    this.isEdited,
    this.isPinned,
    this.mentionEveryone,
    this.isDeleted,
    this.editedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    if (!nullToAbsent || channelId != null) {
      map['channel_id'] = Variable<int>(channelId);
    }
    if (!nullToAbsent || reciverId != null) {
      map['reciver_id'] = Variable<int>(reciverId);
    }
    map['sender_id'] = Variable<int>(senderId);
    if (!nullToAbsent || replyToMessageId != null) {
      map['reply_to_message_id'] = Variable<int>(replyToMessageId);
    }
    map['content'] = Variable<String>(content);
    if (!nullToAbsent || messageType != null) {
      map['message_type'] = Variable<String>(messageType);
    }
    map['isRead'] = Variable<bool>(isRead);
    map['isDelivered'] = Variable<bool>(isDelivered);
    if (!nullToAbsent || isEdited != null) {
      map['is_edited'] = Variable<bool>(isEdited);
    }
    if (!nullToAbsent || isPinned != null) {
      map['is_pinned'] = Variable<bool>(isPinned);
    }
    if (!nullToAbsent || mentionEveryone != null) {
      map['mention_everyone'] = Variable<bool>(mentionEveryone);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    if (!nullToAbsent || editedAt != null) {
      map['edited_at'] = Variable<int>(editedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MessageCompanion toCompanion(bool nullToAbsent) {
    return MessageCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      channelId: channelId == null && nullToAbsent
          ? const Value.absent()
          : Value(channelId),
      reciverId: reciverId == null && nullToAbsent
          ? const Value.absent()
          : Value(reciverId),
      senderId: Value(senderId),
      replyToMessageId: replyToMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(replyToMessageId),
      content: Value(content),
      messageType: messageType == null && nullToAbsent
          ? const Value.absent()
          : Value(messageType),
      isRead: Value(isRead),
      isDelivered: Value(isDelivered),
      isEdited: isEdited == null && nullToAbsent
          ? const Value.absent()
          : Value(isEdited),
      isPinned: isPinned == null && nullToAbsent
          ? const Value.absent()
          : Value(isPinned),
      mentionEveryone: mentionEveryone == null && nullToAbsent
          ? const Value.absent()
          : Value(mentionEveryone),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      editedAt: editedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(editedAt),
      createdAt: Value(createdAt),
    );
  }

  factory MessageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageData(
      id: serializer.fromJson<String?>(json['id']),
      channelId: serializer.fromJson<int?>(json['channel_id']),
      reciverId: serializer.fromJson<int?>(json['reciver_id']),
      senderId: serializer.fromJson<int>(json['sender_id']),
      replyToMessageId: serializer.fromJson<int?>(json['reply_to_message_id']),
      content: serializer.fromJson<String>(json['content']),
      messageType: serializer.fromJson<String?>(json['message_type']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      isDelivered: serializer.fromJson<bool>(json['isDelivered']),
      isEdited: serializer.fromJson<bool?>(json['is_edited']),
      isPinned: serializer.fromJson<bool?>(json['is_pinned']),
      mentionEveryone: serializer.fromJson<bool?>(json['mention_everyone']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      editedAt: serializer.fromJson<int?>(json['edited_at']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'channel_id': serializer.toJson<int?>(channelId),
      'reciver_id': serializer.toJson<int?>(reciverId),
      'sender_id': serializer.toJson<int>(senderId),
      'reply_to_message_id': serializer.toJson<int?>(replyToMessageId),
      'content': serializer.toJson<String>(content),
      'message_type': serializer.toJson<String?>(messageType),
      'isRead': serializer.toJson<bool>(isRead),
      'isDelivered': serializer.toJson<bool>(isDelivered),
      'is_edited': serializer.toJson<bool?>(isEdited),
      'is_pinned': serializer.toJson<bool?>(isPinned),
      'mention_everyone': serializer.toJson<bool?>(mentionEveryone),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'edited_at': serializer.toJson<int?>(editedAt),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  MessageData copyWith({
    Value<String?> id = const Value.absent(),
    Value<int?> channelId = const Value.absent(),
    Value<int?> reciverId = const Value.absent(),
    int? senderId,
    Value<int?> replyToMessageId = const Value.absent(),
    String? content,
    Value<String?> messageType = const Value.absent(),
    bool? isRead,
    bool? isDelivered,
    Value<bool?> isEdited = const Value.absent(),
    Value<bool?> isPinned = const Value.absent(),
    Value<bool?> mentionEveryone = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    Value<int?> editedAt = const Value.absent(),
    int? createdAt,
  }) => MessageData(
    id: id.present ? id.value : this.id,
    channelId: channelId.present ? channelId.value : this.channelId,
    reciverId: reciverId.present ? reciverId.value : this.reciverId,
    senderId: senderId ?? this.senderId,
    replyToMessageId: replyToMessageId.present
        ? replyToMessageId.value
        : this.replyToMessageId,
    content: content ?? this.content,
    messageType: messageType.present ? messageType.value : this.messageType,
    isRead: isRead ?? this.isRead,
    isDelivered: isDelivered ?? this.isDelivered,
    isEdited: isEdited.present ? isEdited.value : this.isEdited,
    isPinned: isPinned.present ? isPinned.value : this.isPinned,
    mentionEveryone: mentionEveryone.present
        ? mentionEveryone.value
        : this.mentionEveryone,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    editedAt: editedAt.present ? editedAt.value : this.editedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  MessageData copyWithCompanion(MessageCompanion data) {
    return MessageData(
      id: data.id.present ? data.id.value : this.id,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      reciverId: data.reciverId.present ? data.reciverId.value : this.reciverId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      replyToMessageId: data.replyToMessageId.present
          ? data.replyToMessageId.value
          : this.replyToMessageId,
      content: data.content.present ? data.content.value : this.content,
      messageType: data.messageType.present
          ? data.messageType.value
          : this.messageType,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      isDelivered: data.isDelivered.present
          ? data.isDelivered.value
          : this.isDelivered,
      isEdited: data.isEdited.present ? data.isEdited.value : this.isEdited,
      isPinned: data.isPinned.present ? data.isPinned.value : this.isPinned,
      mentionEveryone: data.mentionEveryone.present
          ? data.mentionEveryone.value
          : this.mentionEveryone,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      editedAt: data.editedAt.present ? data.editedAt.value : this.editedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageData(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('reciverId: $reciverId, ')
          ..write('senderId: $senderId, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('content: $content, ')
          ..write('messageType: $messageType, ')
          ..write('isRead: $isRead, ')
          ..write('isDelivered: $isDelivered, ')
          ..write('isEdited: $isEdited, ')
          ..write('isPinned: $isPinned, ')
          ..write('mentionEveryone: $mentionEveryone, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('editedAt: $editedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    channelId,
    reciverId,
    senderId,
    replyToMessageId,
    content,
    messageType,
    isRead,
    isDelivered,
    isEdited,
    isPinned,
    mentionEveryone,
    isDeleted,
    editedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageData &&
          other.id == this.id &&
          other.channelId == this.channelId &&
          other.reciverId == this.reciverId &&
          other.senderId == this.senderId &&
          other.replyToMessageId == this.replyToMessageId &&
          other.content == this.content &&
          other.messageType == this.messageType &&
          other.isRead == this.isRead &&
          other.isDelivered == this.isDelivered &&
          other.isEdited == this.isEdited &&
          other.isPinned == this.isPinned &&
          other.mentionEveryone == this.mentionEveryone &&
          other.isDeleted == this.isDeleted &&
          other.editedAt == this.editedAt &&
          other.createdAt == this.createdAt);
}

class MessageCompanion extends UpdateCompanion<MessageData> {
  final Value<String?> id;
  final Value<int?> channelId;
  final Value<int?> reciverId;
  final Value<int> senderId;
  final Value<int?> replyToMessageId;
  final Value<String> content;
  final Value<String?> messageType;
  final Value<bool> isRead;
  final Value<bool> isDelivered;
  final Value<bool?> isEdited;
  final Value<bool?> isPinned;
  final Value<bool?> mentionEveryone;
  final Value<bool?> isDeleted;
  final Value<int?> editedAt;
  final Value<int> createdAt;
  final Value<int> rowid;
  const MessageCompanion({
    this.id = const Value.absent(),
    this.channelId = const Value.absent(),
    this.reciverId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.replyToMessageId = const Value.absent(),
    this.content = const Value.absent(),
    this.messageType = const Value.absent(),
    this.isRead = const Value.absent(),
    this.isDelivered = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.isPinned = const Value.absent(),
    this.mentionEveryone = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.editedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessageCompanion.insert({
    this.id = const Value.absent(),
    this.channelId = const Value.absent(),
    this.reciverId = const Value.absent(),
    required int senderId,
    this.replyToMessageId = const Value.absent(),
    required String content,
    this.messageType = const Value.absent(),
    this.isRead = const Value.absent(),
    this.isDelivered = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.isPinned = const Value.absent(),
    this.mentionEveryone = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.editedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : senderId = Value(senderId),
       content = Value(content);
  static Insertable<MessageData> custom({
    Expression<String>? id,
    Expression<int>? channelId,
    Expression<int>? reciverId,
    Expression<int>? senderId,
    Expression<int>? replyToMessageId,
    Expression<String>? content,
    Expression<String>? messageType,
    Expression<bool>? isRead,
    Expression<bool>? isDelivered,
    Expression<bool>? isEdited,
    Expression<bool>? isPinned,
    Expression<bool>? mentionEveryone,
    Expression<bool>? isDeleted,
    Expression<int>? editedAt,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (channelId != null) 'channel_id': channelId,
      if (reciverId != null) 'reciver_id': reciverId,
      if (senderId != null) 'sender_id': senderId,
      if (replyToMessageId != null) 'reply_to_message_id': replyToMessageId,
      if (content != null) 'content': content,
      if (messageType != null) 'message_type': messageType,
      if (isRead != null) 'isRead': isRead,
      if (isDelivered != null) 'isDelivered': isDelivered,
      if (isEdited != null) 'is_edited': isEdited,
      if (isPinned != null) 'is_pinned': isPinned,
      if (mentionEveryone != null) 'mention_everyone': mentionEveryone,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (editedAt != null) 'edited_at': editedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessageCompanion copyWith({
    Value<String?>? id,
    Value<int?>? channelId,
    Value<int?>? reciverId,
    Value<int>? senderId,
    Value<int?>? replyToMessageId,
    Value<String>? content,
    Value<String?>? messageType,
    Value<bool>? isRead,
    Value<bool>? isDelivered,
    Value<bool?>? isEdited,
    Value<bool?>? isPinned,
    Value<bool?>? mentionEveryone,
    Value<bool?>? isDeleted,
    Value<int?>? editedAt,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return MessageCompanion(
      id: id ?? this.id,
      channelId: channelId ?? this.channelId,
      reciverId: reciverId ?? this.reciverId,
      senderId: senderId ?? this.senderId,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      content: content ?? this.content,
      messageType: messageType ?? this.messageType,
      isRead: isRead ?? this.isRead,
      isDelivered: isDelivered ?? this.isDelivered,
      isEdited: isEdited ?? this.isEdited,
      isPinned: isPinned ?? this.isPinned,
      mentionEveryone: mentionEveryone ?? this.mentionEveryone,
      isDeleted: isDeleted ?? this.isDeleted,
      editedAt: editedAt ?? this.editedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (reciverId.present) {
      map['reciver_id'] = Variable<int>(reciverId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<int>(senderId.value);
    }
    if (replyToMessageId.present) {
      map['reply_to_message_id'] = Variable<int>(replyToMessageId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (messageType.present) {
      map['message_type'] = Variable<String>(messageType.value);
    }
    if (isRead.present) {
      map['isRead'] = Variable<bool>(isRead.value);
    }
    if (isDelivered.present) {
      map['isDelivered'] = Variable<bool>(isDelivered.value);
    }
    if (isEdited.present) {
      map['is_edited'] = Variable<bool>(isEdited.value);
    }
    if (isPinned.present) {
      map['is_pinned'] = Variable<bool>(isPinned.value);
    }
    if (mentionEveryone.present) {
      map['mention_everyone'] = Variable<bool>(mentionEveryone.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (editedAt.present) {
      map['edited_at'] = Variable<int>(editedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageCompanion(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('reciverId: $reciverId, ')
          ..write('senderId: $senderId, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('content: $content, ')
          ..write('messageType: $messageType, ')
          ..write('isRead: $isRead, ')
          ..write('isDelivered: $isDelivered, ')
          ..write('isEdited: $isEdited, ')
          ..write('isPinned: $isPinned, ')
          ..write('mentionEveryone: $mentionEveryone, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('editedAt: $editedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Role extends Table with TableInfo<Role, RoleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Role(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT \'#99AAB5\'',
    defaultValue: const CustomExpression('\'#99AAB5\''),
  );
  static const VerificationMeta _hoistMeta = const VerificationMeta('hoist');
  late final GeneratedColumn<bool> hoist = GeneratedColumn<bool>(
    'hoist',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _permissionsMeta = const VerificationMeta(
    'permissions',
  );
  late final GeneratedColumn<int> permissions = GeneratedColumn<int>(
    'permissions',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _mentionableMeta = const VerificationMeta(
    'mentionable',
  );
  late final GeneratedColumn<bool> mentionable = GeneratedColumn<bool>(
    'mentionable',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    name,
    color,
    hoist,
    position,
    permissions,
    mentionable,
    icon,
    description,
    isDefault,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'role';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoleData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('hoist')) {
      context.handle(
        _hoistMeta,
        hoist.isAcceptableOrUnknown(data['hoist']!, _hoistMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('permissions')) {
      context.handle(
        _permissionsMeta,
        permissions.isAcceptableOrUnknown(
          data['permissions']!,
          _permissionsMeta,
        ),
      );
    }
    if (data.containsKey('mentionable')) {
      context.handle(
        _mentionableMeta,
        mentionable.isAcceptableOrUnknown(
          data['mentionable']!,
          _mentionableMeta,
        ),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {serverId, name},
  ];
  @override
  RoleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoleData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      hoist: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hoist'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      ),
      permissions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}permissions'],
      ),
      mentionable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mentionable'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Role createAlias(String alias) {
    return Role(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(server_id, name)'];
  @override
  bool get dontWriteConstraints => true;
}

class RoleData extends DataClass implements Insertable<RoleData> {
  final int id;
  final int? serverId;
  final String name;
  final String? color;
  final bool? hoist;
  final int? position;
  final int? permissions;
  final bool? mentionable;
  final String? icon;
  final String? description;
  final bool? isDefault;
  final bool? isDeleted;
  final int createdAt;
  final int updatedAt;
  const RoleData({
    required this.id,
    this.serverId,
    required this.name,
    this.color,
    this.hoist,
    this.position,
    this.permissions,
    this.mentionable,
    this.icon,
    this.description,
    this.isDefault,
    this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || hoist != null) {
      map['hoist'] = Variable<bool>(hoist);
    }
    if (!nullToAbsent || position != null) {
      map['position'] = Variable<int>(position);
    }
    if (!nullToAbsent || permissions != null) {
      map['permissions'] = Variable<int>(permissions);
    }
    if (!nullToAbsent || mentionable != null) {
      map['mentionable'] = Variable<bool>(mentionable);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || isDefault != null) {
      map['is_default'] = Variable<bool>(isDefault);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  RoleCompanion toCompanion(bool nullToAbsent) {
    return RoleCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      name: Value(name),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      hoist: hoist == null && nullToAbsent
          ? const Value.absent()
          : Value(hoist),
      position: position == null && nullToAbsent
          ? const Value.absent()
          : Value(position),
      permissions: permissions == null && nullToAbsent
          ? const Value.absent()
          : Value(permissions),
      mentionable: mentionable == null && nullToAbsent
          ? const Value.absent()
          : Value(mentionable),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isDefault: isDefault == null && nullToAbsent
          ? const Value.absent()
          : Value(isDefault),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RoleData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoleData(
      id: serializer.fromJson<int>(json['id']),
      serverId: serializer.fromJson<int?>(json['server_id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<String?>(json['color']),
      hoist: serializer.fromJson<bool?>(json['hoist']),
      position: serializer.fromJson<int?>(json['position']),
      permissions: serializer.fromJson<int?>(json['permissions']),
      mentionable: serializer.fromJson<bool?>(json['mentionable']),
      icon: serializer.fromJson<String?>(json['icon']),
      description: serializer.fromJson<String?>(json['description']),
      isDefault: serializer.fromJson<bool?>(json['is_default']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'server_id': serializer.toJson<int?>(serverId),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<String?>(color),
      'hoist': serializer.toJson<bool?>(hoist),
      'position': serializer.toJson<int?>(position),
      'permissions': serializer.toJson<int?>(permissions),
      'mentionable': serializer.toJson<bool?>(mentionable),
      'icon': serializer.toJson<String?>(icon),
      'description': serializer.toJson<String?>(description),
      'is_default': serializer.toJson<bool?>(isDefault),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  RoleData copyWith({
    int? id,
    Value<int?> serverId = const Value.absent(),
    String? name,
    Value<String?> color = const Value.absent(),
    Value<bool?> hoist = const Value.absent(),
    Value<int?> position = const Value.absent(),
    Value<int?> permissions = const Value.absent(),
    Value<bool?> mentionable = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<bool?> isDefault = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => RoleData(
    id: id ?? this.id,
    serverId: serverId.present ? serverId.value : this.serverId,
    name: name ?? this.name,
    color: color.present ? color.value : this.color,
    hoist: hoist.present ? hoist.value : this.hoist,
    position: position.present ? position.value : this.position,
    permissions: permissions.present ? permissions.value : this.permissions,
    mentionable: mentionable.present ? mentionable.value : this.mentionable,
    icon: icon.present ? icon.value : this.icon,
    description: description.present ? description.value : this.description,
    isDefault: isDefault.present ? isDefault.value : this.isDefault,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  RoleData copyWithCompanion(RoleCompanion data) {
    return RoleData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      hoist: data.hoist.present ? data.hoist.value : this.hoist,
      position: data.position.present ? data.position.value : this.position,
      permissions: data.permissions.present
          ? data.permissions.value
          : this.permissions,
      mentionable: data.mentionable.present
          ? data.mentionable.value
          : this.mentionable,
      icon: data.icon.present ? data.icon.value : this.icon,
      description: data.description.present
          ? data.description.value
          : this.description,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoleData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('hoist: $hoist, ')
          ..write('position: $position, ')
          ..write('permissions: $permissions, ')
          ..write('mentionable: $mentionable, ')
          ..write('icon: $icon, ')
          ..write('description: $description, ')
          ..write('isDefault: $isDefault, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    name,
    color,
    hoist,
    position,
    permissions,
    mentionable,
    icon,
    description,
    isDefault,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoleData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.name == this.name &&
          other.color == this.color &&
          other.hoist == this.hoist &&
          other.position == this.position &&
          other.permissions == this.permissions &&
          other.mentionable == this.mentionable &&
          other.icon == this.icon &&
          other.description == this.description &&
          other.isDefault == this.isDefault &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RoleCompanion extends UpdateCompanion<RoleData> {
  final Value<int> id;
  final Value<int?> serverId;
  final Value<String> name;
  final Value<String?> color;
  final Value<bool?> hoist;
  final Value<int?> position;
  final Value<int?> permissions;
  final Value<bool?> mentionable;
  final Value<String?> icon;
  final Value<String?> description;
  final Value<bool?> isDefault;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const RoleCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.hoist = const Value.absent(),
    this.position = const Value.absent(),
    this.permissions = const Value.absent(),
    this.mentionable = const Value.absent(),
    this.icon = const Value.absent(),
    this.description = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RoleCompanion.insert({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    required String name,
    this.color = const Value.absent(),
    this.hoist = const Value.absent(),
    this.position = const Value.absent(),
    this.permissions = const Value.absent(),
    this.mentionable = const Value.absent(),
    this.icon = const Value.absent(),
    this.description = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<RoleData> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<String>? name,
    Expression<String>? color,
    Expression<bool>? hoist,
    Expression<int>? position,
    Expression<int>? permissions,
    Expression<bool>? mentionable,
    Expression<String>? icon,
    Expression<String>? description,
    Expression<bool>? isDefault,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (hoist != null) 'hoist': hoist,
      if (position != null) 'position': position,
      if (permissions != null) 'permissions': permissions,
      if (mentionable != null) 'mentionable': mentionable,
      if (icon != null) 'icon': icon,
      if (description != null) 'description': description,
      if (isDefault != null) 'is_default': isDefault,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RoleCompanion copyWith({
    Value<int>? id,
    Value<int?>? serverId,
    Value<String>? name,
    Value<String?>? color,
    Value<bool?>? hoist,
    Value<int?>? position,
    Value<int?>? permissions,
    Value<bool?>? mentionable,
    Value<String?>? icon,
    Value<String?>? description,
    Value<bool?>? isDefault,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return RoleCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      name: name ?? this.name,
      color: color ?? this.color,
      hoist: hoist ?? this.hoist,
      position: position ?? this.position,
      permissions: permissions ?? this.permissions,
      mentionable: mentionable ?? this.mentionable,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      isDefault: isDefault ?? this.isDefault,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (hoist.present) {
      map['hoist'] = Variable<bool>(hoist.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (permissions.present) {
      map['permissions'] = Variable<int>(permissions.value);
    }
    if (mentionable.present) {
      map['mentionable'] = Variable<bool>(mentionable.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoleCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('hoist: $hoist, ')
          ..write('position: $position, ')
          ..write('permissions: $permissions, ')
          ..write('mentionable: $mentionable, ')
          ..write('icon: $icon, ')
          ..write('description: $description, ')
          ..write('isDefault: $isDefault, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MessageMention extends Table
    with TableInfo<MessageMention, MessageMentionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MessageMention(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES message ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _roleIdMeta = const VerificationMeta('roleId');
  late final GeneratedColumn<int> roleId = GeneratedColumn<int>(
    'role_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES role ON DELETE CASCADE',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messageId,
    userId,
    roleId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message_mention';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageMentionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('role_id')) {
      context.handle(
        _roleIdMeta,
        roleId.isAcceptableOrUnknown(data['role_id']!, _roleIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageMentionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageMentionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      ),
      roleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}role_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  MessageMention createAlias(String alias) {
    return MessageMention(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK((user_id IS NOT NULL AND role_id IS NULL)OR(user_id IS NULL AND role_id IS NOT NULL))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class MessageMentionData extends DataClass
    implements Insertable<MessageMentionData> {
  final int id;
  final String messageId;
  final int? userId;
  final int? roleId;
  final int createdAt;
  const MessageMentionData({
    required this.id,
    required this.messageId,
    this.userId,
    this.roleId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['message_id'] = Variable<String>(messageId);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    if (!nullToAbsent || roleId != null) {
      map['role_id'] = Variable<int>(roleId);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MessageMentionCompanion toCompanion(bool nullToAbsent) {
    return MessageMentionCompanion(
      id: Value(id),
      messageId: Value(messageId),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      roleId: roleId == null && nullToAbsent
          ? const Value.absent()
          : Value(roleId),
      createdAt: Value(createdAt),
    );
  }

  factory MessageMentionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageMentionData(
      id: serializer.fromJson<int>(json['id']),
      messageId: serializer.fromJson<String>(json['message_id']),
      userId: serializer.fromJson<int?>(json['user_id']),
      roleId: serializer.fromJson<int?>(json['role_id']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'message_id': serializer.toJson<String>(messageId),
      'user_id': serializer.toJson<int?>(userId),
      'role_id': serializer.toJson<int?>(roleId),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  MessageMentionData copyWith({
    int? id,
    String? messageId,
    Value<int?> userId = const Value.absent(),
    Value<int?> roleId = const Value.absent(),
    int? createdAt,
  }) => MessageMentionData(
    id: id ?? this.id,
    messageId: messageId ?? this.messageId,
    userId: userId.present ? userId.value : this.userId,
    roleId: roleId.present ? roleId.value : this.roleId,
    createdAt: createdAt ?? this.createdAt,
  );
  MessageMentionData copyWithCompanion(MessageMentionCompanion data) {
    return MessageMentionData(
      id: data.id.present ? data.id.value : this.id,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      userId: data.userId.present ? data.userId.value : this.userId,
      roleId: data.roleId.present ? data.roleId.value : this.roleId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageMentionData(')
          ..write('id: $id, ')
          ..write('messageId: $messageId, ')
          ..write('userId: $userId, ')
          ..write('roleId: $roleId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, messageId, userId, roleId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageMentionData &&
          other.id == this.id &&
          other.messageId == this.messageId &&
          other.userId == this.userId &&
          other.roleId == this.roleId &&
          other.createdAt == this.createdAt);
}

class MessageMentionCompanion extends UpdateCompanion<MessageMentionData> {
  final Value<int> id;
  final Value<String> messageId;
  final Value<int?> userId;
  final Value<int?> roleId;
  final Value<int> createdAt;
  const MessageMentionCompanion({
    this.id = const Value.absent(),
    this.messageId = const Value.absent(),
    this.userId = const Value.absent(),
    this.roleId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MessageMentionCompanion.insert({
    this.id = const Value.absent(),
    required String messageId,
    this.userId = const Value.absent(),
    this.roleId = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : messageId = Value(messageId);
  static Insertable<MessageMentionData> custom({
    Expression<int>? id,
    Expression<String>? messageId,
    Expression<int>? userId,
    Expression<int>? roleId,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messageId != null) 'message_id': messageId,
      if (userId != null) 'user_id': userId,
      if (roleId != null) 'role_id': roleId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MessageMentionCompanion copyWith({
    Value<int>? id,
    Value<String>? messageId,
    Value<int?>? userId,
    Value<int?>? roleId,
    Value<int>? createdAt,
  }) {
    return MessageMentionCompanion(
      id: id ?? this.id,
      messageId: messageId ?? this.messageId,
      userId: userId ?? this.userId,
      roleId: roleId ?? this.roleId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (roleId.present) {
      map['role_id'] = Variable<int>(roleId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageMentionCompanion(')
          ..write('id: $id, ')
          ..write('messageId: $messageId, ')
          ..write('userId: $userId, ')
          ..write('roleId: $roleId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class MessageReaction extends Table
    with TableInfo<MessageReaction, MessageReactionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MessageReaction(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES message ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _emojiIdMeta = const VerificationMeta(
    'emojiId',
  );
  late final GeneratedColumn<String> emojiId = GeneratedColumn<String>(
    'emoji_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messageId,
    userId,
    emoji,
    emojiId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message_reaction';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageReactionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    } else if (isInserting) {
      context.missing(_emojiMeta);
    }
    if (data.containsKey('emoji_id')) {
      context.handle(
        _emojiIdMeta,
        emojiId.isAcceptableOrUnknown(data['emoji_id']!, _emojiIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {messageId, userId, emoji},
  ];
  @override
  MessageReactionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageReactionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      )!,
      emojiId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  MessageReaction createAlias(String alias) {
    return MessageReaction(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE(message_id, user_id, emoji)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class MessageReactionData extends DataClass
    implements Insertable<MessageReactionData> {
  final int id;
  final String messageId;
  final int userId;
  final String emoji;
  final String? emojiId;
  final int createdAt;
  const MessageReactionData({
    required this.id,
    required this.messageId,
    required this.userId,
    required this.emoji,
    this.emojiId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['message_id'] = Variable<String>(messageId);
    map['user_id'] = Variable<int>(userId);
    map['emoji'] = Variable<String>(emoji);
    if (!nullToAbsent || emojiId != null) {
      map['emoji_id'] = Variable<String>(emojiId);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MessageReactionCompanion toCompanion(bool nullToAbsent) {
    return MessageReactionCompanion(
      id: Value(id),
      messageId: Value(messageId),
      userId: Value(userId),
      emoji: Value(emoji),
      emojiId: emojiId == null && nullToAbsent
          ? const Value.absent()
          : Value(emojiId),
      createdAt: Value(createdAt),
    );
  }

  factory MessageReactionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageReactionData(
      id: serializer.fromJson<int>(json['id']),
      messageId: serializer.fromJson<String>(json['message_id']),
      userId: serializer.fromJson<int>(json['user_id']),
      emoji: serializer.fromJson<String>(json['emoji']),
      emojiId: serializer.fromJson<String?>(json['emoji_id']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'message_id': serializer.toJson<String>(messageId),
      'user_id': serializer.toJson<int>(userId),
      'emoji': serializer.toJson<String>(emoji),
      'emoji_id': serializer.toJson<String?>(emojiId),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  MessageReactionData copyWith({
    int? id,
    String? messageId,
    int? userId,
    String? emoji,
    Value<String?> emojiId = const Value.absent(),
    int? createdAt,
  }) => MessageReactionData(
    id: id ?? this.id,
    messageId: messageId ?? this.messageId,
    userId: userId ?? this.userId,
    emoji: emoji ?? this.emoji,
    emojiId: emojiId.present ? emojiId.value : this.emojiId,
    createdAt: createdAt ?? this.createdAt,
  );
  MessageReactionData copyWithCompanion(MessageReactionCompanion data) {
    return MessageReactionData(
      id: data.id.present ? data.id.value : this.id,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      userId: data.userId.present ? data.userId.value : this.userId,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      emojiId: data.emojiId.present ? data.emojiId.value : this.emojiId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageReactionData(')
          ..write('id: $id, ')
          ..write('messageId: $messageId, ')
          ..write('userId: $userId, ')
          ..write('emoji: $emoji, ')
          ..write('emojiId: $emojiId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, messageId, userId, emoji, emojiId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageReactionData &&
          other.id == this.id &&
          other.messageId == this.messageId &&
          other.userId == this.userId &&
          other.emoji == this.emoji &&
          other.emojiId == this.emojiId &&
          other.createdAt == this.createdAt);
}

class MessageReactionCompanion extends UpdateCompanion<MessageReactionData> {
  final Value<int> id;
  final Value<String> messageId;
  final Value<int> userId;
  final Value<String> emoji;
  final Value<String?> emojiId;
  final Value<int> createdAt;
  const MessageReactionCompanion({
    this.id = const Value.absent(),
    this.messageId = const Value.absent(),
    this.userId = const Value.absent(),
    this.emoji = const Value.absent(),
    this.emojiId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MessageReactionCompanion.insert({
    this.id = const Value.absent(),
    required String messageId,
    required int userId,
    required String emoji,
    this.emojiId = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : messageId = Value(messageId),
       userId = Value(userId),
       emoji = Value(emoji);
  static Insertable<MessageReactionData> custom({
    Expression<int>? id,
    Expression<String>? messageId,
    Expression<int>? userId,
    Expression<String>? emoji,
    Expression<String>? emojiId,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messageId != null) 'message_id': messageId,
      if (userId != null) 'user_id': userId,
      if (emoji != null) 'emoji': emoji,
      if (emojiId != null) 'emoji_id': emojiId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MessageReactionCompanion copyWith({
    Value<int>? id,
    Value<String>? messageId,
    Value<int>? userId,
    Value<String>? emoji,
    Value<String?>? emojiId,
    Value<int>? createdAt,
  }) {
    return MessageReactionCompanion(
      id: id ?? this.id,
      messageId: messageId ?? this.messageId,
      userId: userId ?? this.userId,
      emoji: emoji ?? this.emoji,
      emojiId: emojiId ?? this.emojiId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (emojiId.present) {
      map['emoji_id'] = Variable<String>(emojiId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageReactionCompanion(')
          ..write('id: $id, ')
          ..write('messageId: $messageId, ')
          ..write('userId: $userId, ')
          ..write('emoji: $emoji, ')
          ..write('emojiId: $emojiId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class MessageAttachment extends Table
    with TableInfo<MessageAttachment, MessageAttachmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MessageAttachment(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES message ON DELETE CASCADE',
  );
  static const VerificationMeta _fileUrlMeta = const VerificationMeta(
    'fileUrl',
  );
  late final GeneratedColumn<String> fileUrl = GeneratedColumn<String>(
    'file_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _fileTypeMeta = const VerificationMeta(
    'fileType',
  );
  late final GeneratedColumn<String> fileType = GeneratedColumn<String>(
    'file_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _fileSizeMeta = const VerificationMeta(
    'fileSize',
  );
  late final GeneratedColumn<int> fileSize = GeneratedColumn<int>(
    'file_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messageId,
    fileUrl,
    fileName,
    fileType,
    fileSize,
    width,
    height,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message_attachment';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageAttachmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('file_url')) {
      context.handle(
        _fileUrlMeta,
        fileUrl.isAcceptableOrUnknown(data['file_url']!, _fileUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_fileUrlMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('file_type')) {
      context.handle(
        _fileTypeMeta,
        fileType.isAcceptableOrUnknown(data['file_type']!, _fileTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fileTypeMeta);
    }
    if (data.containsKey('file_size')) {
      context.handle(
        _fileSizeMeta,
        fileSize.isAcceptableOrUnknown(data['file_size']!, _fileSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_fileSizeMeta);
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageAttachmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageAttachmentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      )!,
      fileUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_url'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      fileType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_type'],
      )!,
      fileSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size'],
      )!,
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  MessageAttachment createAlias(String alias) {
    return MessageAttachment(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class MessageAttachmentData extends DataClass
    implements Insertable<MessageAttachmentData> {
  final int id;
  final String messageId;
  final String fileUrl;
  final String fileName;
  final String fileType;
  final int fileSize;
  final int? width;
  final int? height;
  final bool? isDeleted;
  final int createdAt;
  const MessageAttachmentData({
    required this.id,
    required this.messageId,
    required this.fileUrl,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    this.width,
    this.height,
    this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['message_id'] = Variable<String>(messageId);
    map['file_url'] = Variable<String>(fileUrl);
    map['file_name'] = Variable<String>(fileName);
    map['file_type'] = Variable<String>(fileType);
    map['file_size'] = Variable<int>(fileSize);
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MessageAttachmentCompanion toCompanion(bool nullToAbsent) {
    return MessageAttachmentCompanion(
      id: Value(id),
      messageId: Value(messageId),
      fileUrl: Value(fileUrl),
      fileName: Value(fileName),
      fileType: Value(fileType),
      fileSize: Value(fileSize),
      width: width == null && nullToAbsent
          ? const Value.absent()
          : Value(width),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory MessageAttachmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageAttachmentData(
      id: serializer.fromJson<int>(json['id']),
      messageId: serializer.fromJson<String>(json['message_id']),
      fileUrl: serializer.fromJson<String>(json['file_url']),
      fileName: serializer.fromJson<String>(json['file_name']),
      fileType: serializer.fromJson<String>(json['file_type']),
      fileSize: serializer.fromJson<int>(json['file_size']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'message_id': serializer.toJson<String>(messageId),
      'file_url': serializer.toJson<String>(fileUrl),
      'file_name': serializer.toJson<String>(fileName),
      'file_type': serializer.toJson<String>(fileType),
      'file_size': serializer.toJson<int>(fileSize),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  MessageAttachmentData copyWith({
    int? id,
    String? messageId,
    String? fileUrl,
    String? fileName,
    String? fileType,
    int? fileSize,
    Value<int?> width = const Value.absent(),
    Value<int?> height = const Value.absent(),
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
  }) => MessageAttachmentData(
    id: id ?? this.id,
    messageId: messageId ?? this.messageId,
    fileUrl: fileUrl ?? this.fileUrl,
    fileName: fileName ?? this.fileName,
    fileType: fileType ?? this.fileType,
    fileSize: fileSize ?? this.fileSize,
    width: width.present ? width.value : this.width,
    height: height.present ? height.value : this.height,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  MessageAttachmentData copyWithCompanion(MessageAttachmentCompanion data) {
    return MessageAttachmentData(
      id: data.id.present ? data.id.value : this.id,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      fileUrl: data.fileUrl.present ? data.fileUrl.value : this.fileUrl,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      fileType: data.fileType.present ? data.fileType.value : this.fileType,
      fileSize: data.fileSize.present ? data.fileSize.value : this.fileSize,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageAttachmentData(')
          ..write('id: $id, ')
          ..write('messageId: $messageId, ')
          ..write('fileUrl: $fileUrl, ')
          ..write('fileName: $fileName, ')
          ..write('fileType: $fileType, ')
          ..write('fileSize: $fileSize, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messageId,
    fileUrl,
    fileName,
    fileType,
    fileSize,
    width,
    height,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageAttachmentData &&
          other.id == this.id &&
          other.messageId == this.messageId &&
          other.fileUrl == this.fileUrl &&
          other.fileName == this.fileName &&
          other.fileType == this.fileType &&
          other.fileSize == this.fileSize &&
          other.width == this.width &&
          other.height == this.height &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class MessageAttachmentCompanion
    extends UpdateCompanion<MessageAttachmentData> {
  final Value<int> id;
  final Value<String> messageId;
  final Value<String> fileUrl;
  final Value<String> fileName;
  final Value<String> fileType;
  final Value<int> fileSize;
  final Value<int?> width;
  final Value<int?> height;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  const MessageAttachmentCompanion({
    this.id = const Value.absent(),
    this.messageId = const Value.absent(),
    this.fileUrl = const Value.absent(),
    this.fileName = const Value.absent(),
    this.fileType = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MessageAttachmentCompanion.insert({
    this.id = const Value.absent(),
    required String messageId,
    required String fileUrl,
    required String fileName,
    required String fileType,
    required int fileSize,
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : messageId = Value(messageId),
       fileUrl = Value(fileUrl),
       fileName = Value(fileName),
       fileType = Value(fileType),
       fileSize = Value(fileSize);
  static Insertable<MessageAttachmentData> custom({
    Expression<int>? id,
    Expression<String>? messageId,
    Expression<String>? fileUrl,
    Expression<String>? fileName,
    Expression<String>? fileType,
    Expression<int>? fileSize,
    Expression<int>? width,
    Expression<int>? height,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messageId != null) 'message_id': messageId,
      if (fileUrl != null) 'file_url': fileUrl,
      if (fileName != null) 'file_name': fileName,
      if (fileType != null) 'file_type': fileType,
      if (fileSize != null) 'file_size': fileSize,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MessageAttachmentCompanion copyWith({
    Value<int>? id,
    Value<String>? messageId,
    Value<String>? fileUrl,
    Value<String>? fileName,
    Value<String>? fileType,
    Value<int>? fileSize,
    Value<int?>? width,
    Value<int?>? height,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
  }) {
    return MessageAttachmentCompanion(
      id: id ?? this.id,
      messageId: messageId ?? this.messageId,
      fileUrl: fileUrl ?? this.fileUrl,
      fileName: fileName ?? this.fileName,
      fileType: fileType ?? this.fileType,
      fileSize: fileSize ?? this.fileSize,
      width: width ?? this.width,
      height: height ?? this.height,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (fileUrl.present) {
      map['file_url'] = Variable<String>(fileUrl.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (fileType.present) {
      map['file_type'] = Variable<String>(fileType.value);
    }
    if (fileSize.present) {
      map['file_size'] = Variable<int>(fileSize.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageAttachmentCompanion(')
          ..write('id: $id, ')
          ..write('messageId: $messageId, ')
          ..write('fileUrl: $fileUrl, ')
          ..write('fileName: $fileName, ')
          ..write('fileType: $fileType, ')
          ..write('fileSize: $fileSize, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class ChannelPermission extends Table
    with TableInfo<ChannelPermission, ChannelPermissionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ChannelPermission(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES channel ON DELETE CASCADE',
  );
  static const VerificationMeta _roleIdMeta = const VerificationMeta('roleId');
  late final GeneratedColumn<int> roleId = GeneratedColumn<int>(
    'role_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES role ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _allowPermissionsMeta = const VerificationMeta(
    'allowPermissions',
  );
  late final GeneratedColumn<int> allowPermissions = GeneratedColumn<int>(
    'allow_permissions',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _denyPermissionsMeta = const VerificationMeta(
    'denyPermissions',
  );
  late final GeneratedColumn<int> denyPermissions = GeneratedColumn<int>(
    'deny_permissions',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    channelId,
    roleId,
    userId,
    allowPermissions,
    denyPermissions,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channel_permission';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChannelPermissionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    if (data.containsKey('role_id')) {
      context.handle(
        _roleIdMeta,
        roleId.isAcceptableOrUnknown(data['role_id']!, _roleIdMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('allow_permissions')) {
      context.handle(
        _allowPermissionsMeta,
        allowPermissions.isAcceptableOrUnknown(
          data['allow_permissions']!,
          _allowPermissionsMeta,
        ),
      );
    }
    if (data.containsKey('deny_permissions')) {
      context.handle(
        _denyPermissionsMeta,
        denyPermissions.isAcceptableOrUnknown(
          data['deny_permissions']!,
          _denyPermissionsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {channelId, roleId, userId},
  ];
  @override
  ChannelPermissionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChannelPermissionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      )!,
      roleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}role_id'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      ),
      allowPermissions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}allow_permissions'],
      ),
      denyPermissions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deny_permissions'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  ChannelPermission createAlias(String alias) {
    return ChannelPermission(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE(channel_id, role_id, user_id)',
    'CHECK((role_id IS NOT NULL AND user_id IS NULL)OR(role_id IS NULL AND user_id IS NOT NULL))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ChannelPermissionData extends DataClass
    implements Insertable<ChannelPermissionData> {
  final int id;
  final int channelId;
  final int? roleId;
  final int? userId;
  final int? allowPermissions;
  final int? denyPermissions;
  final int createdAt;
  final int updatedAt;
  const ChannelPermissionData({
    required this.id,
    required this.channelId,
    this.roleId,
    this.userId,
    this.allowPermissions,
    this.denyPermissions,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['channel_id'] = Variable<int>(channelId);
    if (!nullToAbsent || roleId != null) {
      map['role_id'] = Variable<int>(roleId);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    if (!nullToAbsent || allowPermissions != null) {
      map['allow_permissions'] = Variable<int>(allowPermissions);
    }
    if (!nullToAbsent || denyPermissions != null) {
      map['deny_permissions'] = Variable<int>(denyPermissions);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ChannelPermissionCompanion toCompanion(bool nullToAbsent) {
    return ChannelPermissionCompanion(
      id: Value(id),
      channelId: Value(channelId),
      roleId: roleId == null && nullToAbsent
          ? const Value.absent()
          : Value(roleId),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      allowPermissions: allowPermissions == null && nullToAbsent
          ? const Value.absent()
          : Value(allowPermissions),
      denyPermissions: denyPermissions == null && nullToAbsent
          ? const Value.absent()
          : Value(denyPermissions),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ChannelPermissionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChannelPermissionData(
      id: serializer.fromJson<int>(json['id']),
      channelId: serializer.fromJson<int>(json['channel_id']),
      roleId: serializer.fromJson<int?>(json['role_id']),
      userId: serializer.fromJson<int?>(json['user_id']),
      allowPermissions: serializer.fromJson<int?>(json['allow_permissions']),
      denyPermissions: serializer.fromJson<int?>(json['deny_permissions']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'channel_id': serializer.toJson<int>(channelId),
      'role_id': serializer.toJson<int?>(roleId),
      'user_id': serializer.toJson<int?>(userId),
      'allow_permissions': serializer.toJson<int?>(allowPermissions),
      'deny_permissions': serializer.toJson<int?>(denyPermissions),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  ChannelPermissionData copyWith({
    int? id,
    int? channelId,
    Value<int?> roleId = const Value.absent(),
    Value<int?> userId = const Value.absent(),
    Value<int?> allowPermissions = const Value.absent(),
    Value<int?> denyPermissions = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => ChannelPermissionData(
    id: id ?? this.id,
    channelId: channelId ?? this.channelId,
    roleId: roleId.present ? roleId.value : this.roleId,
    userId: userId.present ? userId.value : this.userId,
    allowPermissions: allowPermissions.present
        ? allowPermissions.value
        : this.allowPermissions,
    denyPermissions: denyPermissions.present
        ? denyPermissions.value
        : this.denyPermissions,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ChannelPermissionData copyWithCompanion(ChannelPermissionCompanion data) {
    return ChannelPermissionData(
      id: data.id.present ? data.id.value : this.id,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      roleId: data.roleId.present ? data.roleId.value : this.roleId,
      userId: data.userId.present ? data.userId.value : this.userId,
      allowPermissions: data.allowPermissions.present
          ? data.allowPermissions.value
          : this.allowPermissions,
      denyPermissions: data.denyPermissions.present
          ? data.denyPermissions.value
          : this.denyPermissions,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelPermissionData(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('roleId: $roleId, ')
          ..write('userId: $userId, ')
          ..write('allowPermissions: $allowPermissions, ')
          ..write('denyPermissions: $denyPermissions, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    channelId,
    roleId,
    userId,
    allowPermissions,
    denyPermissions,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelPermissionData &&
          other.id == this.id &&
          other.channelId == this.channelId &&
          other.roleId == this.roleId &&
          other.userId == this.userId &&
          other.allowPermissions == this.allowPermissions &&
          other.denyPermissions == this.denyPermissions &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ChannelPermissionCompanion
    extends UpdateCompanion<ChannelPermissionData> {
  final Value<int> id;
  final Value<int> channelId;
  final Value<int?> roleId;
  final Value<int?> userId;
  final Value<int?> allowPermissions;
  final Value<int?> denyPermissions;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const ChannelPermissionCompanion({
    this.id = const Value.absent(),
    this.channelId = const Value.absent(),
    this.roleId = const Value.absent(),
    this.userId = const Value.absent(),
    this.allowPermissions = const Value.absent(),
    this.denyPermissions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ChannelPermissionCompanion.insert({
    this.id = const Value.absent(),
    required int channelId,
    this.roleId = const Value.absent(),
    this.userId = const Value.absent(),
    this.allowPermissions = const Value.absent(),
    this.denyPermissions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : channelId = Value(channelId);
  static Insertable<ChannelPermissionData> custom({
    Expression<int>? id,
    Expression<int>? channelId,
    Expression<int>? roleId,
    Expression<int>? userId,
    Expression<int>? allowPermissions,
    Expression<int>? denyPermissions,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (channelId != null) 'channel_id': channelId,
      if (roleId != null) 'role_id': roleId,
      if (userId != null) 'user_id': userId,
      if (allowPermissions != null) 'allow_permissions': allowPermissions,
      if (denyPermissions != null) 'deny_permissions': denyPermissions,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ChannelPermissionCompanion copyWith({
    Value<int>? id,
    Value<int>? channelId,
    Value<int?>? roleId,
    Value<int?>? userId,
    Value<int?>? allowPermissions,
    Value<int?>? denyPermissions,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return ChannelPermissionCompanion(
      id: id ?? this.id,
      channelId: channelId ?? this.channelId,
      roleId: roleId ?? this.roleId,
      userId: userId ?? this.userId,
      allowPermissions: allowPermissions ?? this.allowPermissions,
      denyPermissions: denyPermissions ?? this.denyPermissions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (roleId.present) {
      map['role_id'] = Variable<int>(roleId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (allowPermissions.present) {
      map['allow_permissions'] = Variable<int>(allowPermissions.value);
    }
    if (denyPermissions.present) {
      map['deny_permissions'] = Variable<int>(denyPermissions.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelPermissionCompanion(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('roleId: $roleId, ')
          ..write('userId: $userId, ')
          ..write('allowPermissions: $allowPermissions, ')
          ..write('denyPermissions: $denyPermissions, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class ServerMember extends Table
    with TableInfo<ServerMember, ServerMemberData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ServerMember(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES server ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _nicknameMeta = const VerificationMeta(
    'nickname',
  );
  late final GeneratedColumn<String> nickname = GeneratedColumn<String>(
    'nickname',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  late final GeneratedColumn<int> joinedAt = GeneratedColumn<int>(
    'joined_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _isMutedMeta = const VerificationMeta(
    'isMuted',
  );
  late final GeneratedColumn<bool> isMuted = GeneratedColumn<bool>(
    'is_muted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isDeafenedMeta = const VerificationMeta(
    'isDeafened',
  );
  late final GeneratedColumn<bool> isDeafened = GeneratedColumn<bool>(
    'is_deafened',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    userId,
    nickname,
    joinedAt,
    isMuted,
    isDeafened,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'server_member';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerMemberData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('nickname')) {
      context.handle(
        _nicknameMeta,
        nickname.isAcceptableOrUnknown(data['nickname']!, _nicknameMeta),
      );
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    }
    if (data.containsKey('is_muted')) {
      context.handle(
        _isMutedMeta,
        isMuted.isAcceptableOrUnknown(data['is_muted']!, _isMutedMeta),
      );
    }
    if (data.containsKey('is_deafened')) {
      context.handle(
        _isDeafenedMeta,
        isDeafened.isAcceptableOrUnknown(data['is_deafened']!, _isDeafenedMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {serverId, userId},
  ];
  @override
  ServerMemberData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerMemberData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      nickname: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nickname'],
      ),
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}joined_at'],
      )!,
      isMuted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_muted'],
      ),
      isDeafened: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deafened'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  ServerMember createAlias(String alias) {
    return ServerMember(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(server_id, user_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class ServerMemberData extends DataClass
    implements Insertable<ServerMemberData> {
  final int id;
  final int serverId;
  final int userId;
  final String? nickname;
  final int joinedAt;
  final bool? isMuted;
  final bool? isDeafened;
  final int updatedAt;
  const ServerMemberData({
    required this.id,
    required this.serverId,
    required this.userId,
    this.nickname,
    required this.joinedAt,
    this.isMuted,
    this.isDeafened,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['server_id'] = Variable<int>(serverId);
    map['user_id'] = Variable<int>(userId);
    if (!nullToAbsent || nickname != null) {
      map['nickname'] = Variable<String>(nickname);
    }
    map['joined_at'] = Variable<int>(joinedAt);
    if (!nullToAbsent || isMuted != null) {
      map['is_muted'] = Variable<bool>(isMuted);
    }
    if (!nullToAbsent || isDeafened != null) {
      map['is_deafened'] = Variable<bool>(isDeafened);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ServerMemberCompanion toCompanion(bool nullToAbsent) {
    return ServerMemberCompanion(
      id: Value(id),
      serverId: Value(serverId),
      userId: Value(userId),
      nickname: nickname == null && nullToAbsent
          ? const Value.absent()
          : Value(nickname),
      joinedAt: Value(joinedAt),
      isMuted: isMuted == null && nullToAbsent
          ? const Value.absent()
          : Value(isMuted),
      isDeafened: isDeafened == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeafened),
      updatedAt: Value(updatedAt),
    );
  }

  factory ServerMemberData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerMemberData(
      id: serializer.fromJson<int>(json['id']),
      serverId: serializer.fromJson<int>(json['server_id']),
      userId: serializer.fromJson<int>(json['user_id']),
      nickname: serializer.fromJson<String?>(json['nickname']),
      joinedAt: serializer.fromJson<int>(json['joined_at']),
      isMuted: serializer.fromJson<bool?>(json['is_muted']),
      isDeafened: serializer.fromJson<bool?>(json['is_deafened']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'server_id': serializer.toJson<int>(serverId),
      'user_id': serializer.toJson<int>(userId),
      'nickname': serializer.toJson<String?>(nickname),
      'joined_at': serializer.toJson<int>(joinedAt),
      'is_muted': serializer.toJson<bool?>(isMuted),
      'is_deafened': serializer.toJson<bool?>(isDeafened),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  ServerMemberData copyWith({
    int? id,
    int? serverId,
    int? userId,
    Value<String?> nickname = const Value.absent(),
    int? joinedAt,
    Value<bool?> isMuted = const Value.absent(),
    Value<bool?> isDeafened = const Value.absent(),
    int? updatedAt,
  }) => ServerMemberData(
    id: id ?? this.id,
    serverId: serverId ?? this.serverId,
    userId: userId ?? this.userId,
    nickname: nickname.present ? nickname.value : this.nickname,
    joinedAt: joinedAt ?? this.joinedAt,
    isMuted: isMuted.present ? isMuted.value : this.isMuted,
    isDeafened: isDeafened.present ? isDeafened.value : this.isDeafened,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ServerMemberData copyWithCompanion(ServerMemberCompanion data) {
    return ServerMemberData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      userId: data.userId.present ? data.userId.value : this.userId,
      nickname: data.nickname.present ? data.nickname.value : this.nickname,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
      isMuted: data.isMuted.present ? data.isMuted.value : this.isMuted,
      isDeafened: data.isDeafened.present
          ? data.isDeafened.value
          : this.isDeafened,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerMemberData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('userId: $userId, ')
          ..write('nickname: $nickname, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('isMuted: $isMuted, ')
          ..write('isDeafened: $isDeafened, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    userId,
    nickname,
    joinedAt,
    isMuted,
    isDeafened,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerMemberData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.userId == this.userId &&
          other.nickname == this.nickname &&
          other.joinedAt == this.joinedAt &&
          other.isMuted == this.isMuted &&
          other.isDeafened == this.isDeafened &&
          other.updatedAt == this.updatedAt);
}

class ServerMemberCompanion extends UpdateCompanion<ServerMemberData> {
  final Value<int> id;
  final Value<int> serverId;
  final Value<int> userId;
  final Value<String?> nickname;
  final Value<int> joinedAt;
  final Value<bool?> isMuted;
  final Value<bool?> isDeafened;
  final Value<int> updatedAt;
  const ServerMemberCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.userId = const Value.absent(),
    this.nickname = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.isMuted = const Value.absent(),
    this.isDeafened = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ServerMemberCompanion.insert({
    this.id = const Value.absent(),
    required int serverId,
    required int userId,
    this.nickname = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.isMuted = const Value.absent(),
    this.isDeafened = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : serverId = Value(serverId),
       userId = Value(userId);
  static Insertable<ServerMemberData> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<int>? userId,
    Expression<String>? nickname,
    Expression<int>? joinedAt,
    Expression<bool>? isMuted,
    Expression<bool>? isDeafened,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (userId != null) 'user_id': userId,
      if (nickname != null) 'nickname': nickname,
      if (joinedAt != null) 'joined_at': joinedAt,
      if (isMuted != null) 'is_muted': isMuted,
      if (isDeafened != null) 'is_deafened': isDeafened,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ServerMemberCompanion copyWith({
    Value<int>? id,
    Value<int>? serverId,
    Value<int>? userId,
    Value<String?>? nickname,
    Value<int>? joinedAt,
    Value<bool?>? isMuted,
    Value<bool?>? isDeafened,
    Value<int>? updatedAt,
  }) {
    return ServerMemberCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      userId: userId ?? this.userId,
      nickname: nickname ?? this.nickname,
      joinedAt: joinedAt ?? this.joinedAt,
      isMuted: isMuted ?? this.isMuted,
      isDeafened: isDeafened ?? this.isDeafened,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (nickname.present) {
      map['nickname'] = Variable<String>(nickname.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<int>(joinedAt.value);
    }
    if (isMuted.present) {
      map['is_muted'] = Variable<bool>(isMuted.value);
    }
    if (isDeafened.present) {
      map['is_deafened'] = Variable<bool>(isDeafened.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServerMemberCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('userId: $userId, ')
          ..write('nickname: $nickname, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('isMuted: $isMuted, ')
          ..write('isDeafened: $isDeafened, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MemberRole extends Table with TableInfo<MemberRole, MemberRoleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MemberRole(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  late final GeneratedColumn<int> memberId = GeneratedColumn<int>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES server_member ON DELETE CASCADE',
  );
  static const VerificationMeta _roleIdMeta = const VerificationMeta('roleId');
  late final GeneratedColumn<int> roleId = GeneratedColumn<int>(
    'role_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES role ON DELETE CASCADE',
  );
  static const VerificationMeta _assignedAtMeta = const VerificationMeta(
    'assignedAt',
  );
  late final GeneratedColumn<int> assignedAt = GeneratedColumn<int>(
    'assigned_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    memberId,
    roleId,
    assignedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'member_role';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberRoleData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('role_id')) {
      context.handle(
        _roleIdMeta,
        roleId.isAcceptableOrUnknown(data['role_id']!, _roleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roleIdMeta);
    }
    if (data.containsKey('assigned_at')) {
      context.handle(
        _assignedAtMeta,
        assignedAt.isAcceptableOrUnknown(data['assigned_at']!, _assignedAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {memberId, roleId},
  ];
  @override
  MemberRoleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberRoleData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}member_id'],
      )!,
      roleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}role_id'],
      )!,
      assignedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assigned_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  MemberRole createAlias(String alias) {
    return MemberRole(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(member_id, role_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MemberRoleData extends DataClass implements Insertable<MemberRoleData> {
  final int id;
  final int memberId;
  final int roleId;
  final int assignedAt;
  final int updatedAt;
  const MemberRoleData({
    required this.id,
    required this.memberId,
    required this.roleId,
    required this.assignedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['member_id'] = Variable<int>(memberId);
    map['role_id'] = Variable<int>(roleId);
    map['assigned_at'] = Variable<int>(assignedAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  MemberRoleCompanion toCompanion(bool nullToAbsent) {
    return MemberRoleCompanion(
      id: Value(id),
      memberId: Value(memberId),
      roleId: Value(roleId),
      assignedAt: Value(assignedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MemberRoleData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberRoleData(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<int>(json['member_id']),
      roleId: serializer.fromJson<int>(json['role_id']),
      assignedAt: serializer.fromJson<int>(json['assigned_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'member_id': serializer.toJson<int>(memberId),
      'role_id': serializer.toJson<int>(roleId),
      'assigned_at': serializer.toJson<int>(assignedAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  MemberRoleData copyWith({
    int? id,
    int? memberId,
    int? roleId,
    int? assignedAt,
    int? updatedAt,
  }) => MemberRoleData(
    id: id ?? this.id,
    memberId: memberId ?? this.memberId,
    roleId: roleId ?? this.roleId,
    assignedAt: assignedAt ?? this.assignedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MemberRoleData copyWithCompanion(MemberRoleCompanion data) {
    return MemberRoleData(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      roleId: data.roleId.present ? data.roleId.value : this.roleId,
      assignedAt: data.assignedAt.present
          ? data.assignedAt.value
          : this.assignedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberRoleData(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('roleId: $roleId, ')
          ..write('assignedAt: $assignedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, memberId, roleId, assignedAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberRoleData &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.roleId == this.roleId &&
          other.assignedAt == this.assignedAt &&
          other.updatedAt == this.updatedAt);
}

class MemberRoleCompanion extends UpdateCompanion<MemberRoleData> {
  final Value<int> id;
  final Value<int> memberId;
  final Value<int> roleId;
  final Value<int> assignedAt;
  final Value<int> updatedAt;
  const MemberRoleCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.roleId = const Value.absent(),
    this.assignedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MemberRoleCompanion.insert({
    this.id = const Value.absent(),
    required int memberId,
    required int roleId,
    this.assignedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : memberId = Value(memberId),
       roleId = Value(roleId);
  static Insertable<MemberRoleData> custom({
    Expression<int>? id,
    Expression<int>? memberId,
    Expression<int>? roleId,
    Expression<int>? assignedAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (roleId != null) 'role_id': roleId,
      if (assignedAt != null) 'assigned_at': assignedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MemberRoleCompanion copyWith({
    Value<int>? id,
    Value<int>? memberId,
    Value<int>? roleId,
    Value<int>? assignedAt,
    Value<int>? updatedAt,
  }) {
    return MemberRoleCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      roleId: roleId ?? this.roleId,
      assignedAt: assignedAt ?? this.assignedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<int>(memberId.value);
    }
    if (roleId.present) {
      map['role_id'] = Variable<int>(roleId.value);
    }
    if (assignedAt.present) {
      map['assigned_at'] = Variable<int>(assignedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemberRoleCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('roleId: $roleId, ')
          ..write('assignedAt: $assignedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class Counter extends Table with TableInfo<Counter, CounterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Counter(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    true,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'counter';
  @override
  VerificationContext validateIntegrity(
    Insertable<CounterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CounterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CounterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      ),
    );
  }

  @override
  Counter createAlias(String alias) {
    return Counter(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class CounterData extends DataClass implements Insertable<CounterData> {
  final int? id;
  final int? value;
  const CounterData({this.id, this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<int>(id);
    }
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<int>(value);
    }
    return map;
  }

  CounterCompanion toCompanion(bool nullToAbsent) {
    return CounterCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
    );
  }

  factory CounterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CounterData(
      id: serializer.fromJson<int?>(json['id']),
      value: serializer.fromJson<int?>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int?>(id),
      'value': serializer.toJson<int?>(value),
    };
  }

  CounterData copyWith({
    Value<int?> id = const Value.absent(),
    Value<int?> value = const Value.absent(),
  }) => CounterData(
    id: id.present ? id.value : this.id,
    value: value.present ? value.value : this.value,
  );
  CounterData copyWithCompanion(CounterCompanion data) {
    return CounterData(
      id: data.id.present ? data.id.value : this.id,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CounterData(')
          ..write('id: $id, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CounterData &&
          other.id == this.id &&
          other.value == this.value);
}

class CounterCompanion extends UpdateCompanion<CounterData> {
  final Value<int?> id;
  final Value<int?> value;
  const CounterCompanion({
    this.id = const Value.absent(),
    this.value = const Value.absent(),
  });
  CounterCompanion.insert({
    this.id = const Value.absent(),
    this.value = const Value.absent(),
  });
  static Insertable<CounterData> custom({
    Expression<int>? id,
    Expression<int>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (value != null) 'value': value,
    });
  }

  CounterCompanion copyWith({Value<int?>? id, Value<int?>? value}) {
    return CounterCompanion(id: id ?? this.id, value: value ?? this.value);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CounterCompanion(')
          ..write('id: $id, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class Sync extends Table with TableInfo<Sync, SyncData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Sync(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _lastSyncMeta = const VerificationMeta(
    'lastSync',
  );
  late final GeneratedColumn<double> lastSync = GeneratedColumn<double>(
    'last_sync',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _isSynedMeta = const VerificationMeta(
    'isSyned',
  );
  late final GeneratedColumn<bool> isSyned = GeneratedColumn<bool>(
    'isSyned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, lastSync, isSyned, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('last_sync')) {
      context.handle(
        _lastSyncMeta,
        lastSync.isAcceptableOrUnknown(data['last_sync']!, _lastSyncMeta),
      );
    } else if (isInserting) {
      context.missing(_lastSyncMeta);
    }
    if (data.containsKey('isSyned')) {
      context.handle(
        _isSynedMeta,
        isSyned.isAcceptableOrUnknown(data['isSyned']!, _isSynedMeta),
      );
    } else if (isInserting) {
      context.missing(_isSynedMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      lastSync: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_sync'],
      )!,
      isSyned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isSyned'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  Sync createAlias(String alias) {
    return Sync(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SyncData extends DataClass implements Insertable<SyncData> {
  final int id;
  final String name;
  final double lastSync;
  final bool isSyned;
  final String status;
  const SyncData({
    required this.id,
    required this.name,
    required this.lastSync,
    required this.isSyned,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['last_sync'] = Variable<double>(lastSync);
    map['isSyned'] = Variable<bool>(isSyned);
    map['status'] = Variable<String>(status);
    return map;
  }

  SyncCompanion toCompanion(bool nullToAbsent) {
    return SyncCompanion(
      id: Value(id),
      name: Value(name),
      lastSync: Value(lastSync),
      isSyned: Value(isSyned),
      status: Value(status),
    );
  }

  factory SyncData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      lastSync: serializer.fromJson<double>(json['last_sync']),
      isSyned: serializer.fromJson<bool>(json['isSyned']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'last_sync': serializer.toJson<double>(lastSync),
      'isSyned': serializer.toJson<bool>(isSyned),
      'status': serializer.toJson<String>(status),
    };
  }

  SyncData copyWith({
    int? id,
    String? name,
    double? lastSync,
    bool? isSyned,
    String? status,
  }) => SyncData(
    id: id ?? this.id,
    name: name ?? this.name,
    lastSync: lastSync ?? this.lastSync,
    isSyned: isSyned ?? this.isSyned,
    status: status ?? this.status,
  );
  SyncData copyWithCompanion(SyncCompanion data) {
    return SyncData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      lastSync: data.lastSync.present ? data.lastSync.value : this.lastSync,
      isSyned: data.isSyned.present ? data.isSyned.value : this.isSyned,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lastSync: $lastSync, ')
          ..write('isSyned: $isSyned, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, lastSync, isSyned, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncData &&
          other.id == this.id &&
          other.name == this.name &&
          other.lastSync == this.lastSync &&
          other.isSyned == this.isSyned &&
          other.status == this.status);
}

class SyncCompanion extends UpdateCompanion<SyncData> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> lastSync;
  final Value<bool> isSyned;
  final Value<String> status;
  const SyncCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.lastSync = const Value.absent(),
    this.isSyned = const Value.absent(),
    this.status = const Value.absent(),
  });
  SyncCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double lastSync,
    required bool isSyned,
    required String status,
  }) : name = Value(name),
       lastSync = Value(lastSync),
       isSyned = Value(isSyned),
       status = Value(status);
  static Insertable<SyncData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? lastSync,
    Expression<bool>? isSyned,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (lastSync != null) 'last_sync': lastSync,
      if (isSyned != null) 'isSyned': isSyned,
      if (status != null) 'status': status,
    });
  }

  SyncCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? lastSync,
    Value<bool>? isSyned,
    Value<String>? status,
  }) {
    return SyncCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      lastSync: lastSync ?? this.lastSync,
      isSyned: isSyned ?? this.isSyned,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lastSync.present) {
      map['last_sync'] = Variable<double>(lastSync.value);
    }
    if (isSyned.present) {
      map['isSyned'] = Variable<bool>(isSyned.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lastSync: $lastSync, ')
          ..write('isSyned: $isSyned, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class TextGroup extends Table with TableInfo<TextGroup, TextGroupData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  TextGroup(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  late final GeneratedColumn<String> channelId = GeneratedColumn<String>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _topicMeta = const VerificationMeta('topic');
  late final GeneratedColumn<String> topic = GeneratedColumn<String>(
    'topic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\'))',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, channelId, topic, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'text_group';
  @override
  VerificationContext validateIntegrity(
    Insertable<TextGroupData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    if (data.containsKey('topic')) {
      context.handle(
        _topicMeta,
        topic.isAcceptableOrUnknown(data['topic']!, _topicMeta),
      );
    } else if (isInserting) {
      context.missing(_topicMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TextGroupData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TextGroupData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_id'],
      )!,
      topic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  TextGroup createAlias(String alias) {
    return TextGroup(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class TextGroupData extends DataClass implements Insertable<TextGroupData> {
  final int id;
  final String channelId;
  final String topic;
  final int? createdAt;
  const TextGroupData({
    required this.id,
    required this.channelId,
    required this.topic,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['channel_id'] = Variable<String>(channelId);
    map['topic'] = Variable<String>(topic);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<int>(createdAt);
    }
    return map;
  }

  TextGroupCompanion toCompanion(bool nullToAbsent) {
    return TextGroupCompanion(
      id: Value(id),
      channelId: Value(channelId),
      topic: Value(topic),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory TextGroupData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TextGroupData(
      id: serializer.fromJson<int>(json['id']),
      channelId: serializer.fromJson<String>(json['channel_id']),
      topic: serializer.fromJson<String>(json['topic']),
      createdAt: serializer.fromJson<int?>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'channel_id': serializer.toJson<String>(channelId),
      'topic': serializer.toJson<String>(topic),
      'created_at': serializer.toJson<int?>(createdAt),
    };
  }

  TextGroupData copyWith({
    int? id,
    String? channelId,
    String? topic,
    Value<int?> createdAt = const Value.absent(),
  }) => TextGroupData(
    id: id ?? this.id,
    channelId: channelId ?? this.channelId,
    topic: topic ?? this.topic,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  TextGroupData copyWithCompanion(TextGroupCompanion data) {
    return TextGroupData(
      id: data.id.present ? data.id.value : this.id,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      topic: data.topic.present ? data.topic.value : this.topic,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TextGroupData(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('topic: $topic, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, channelId, topic, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextGroupData &&
          other.id == this.id &&
          other.channelId == this.channelId &&
          other.topic == this.topic &&
          other.createdAt == this.createdAt);
}

class TextGroupCompanion extends UpdateCompanion<TextGroupData> {
  final Value<int> id;
  final Value<String> channelId;
  final Value<String> topic;
  final Value<int?> createdAt;
  const TextGroupCompanion({
    this.id = const Value.absent(),
    this.channelId = const Value.absent(),
    this.topic = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TextGroupCompanion.insert({
    this.id = const Value.absent(),
    required String channelId,
    required String topic,
    this.createdAt = const Value.absent(),
  }) : channelId = Value(channelId),
       topic = Value(topic);
  static Insertable<TextGroupData> custom({
    Expression<int>? id,
    Expression<String>? channelId,
    Expression<String>? topic,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (channelId != null) 'channel_id': channelId,
      if (topic != null) 'topic': topic,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TextGroupCompanion copyWith({
    Value<int>? id,
    Value<String>? channelId,
    Value<String>? topic,
    Value<int?>? createdAt,
  }) {
    return TextGroupCompanion(
      id: id ?? this.id,
      channelId: channelId ?? this.channelId,
      topic: topic ?? this.topic,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<String>(channelId.value);
    }
    if (topic.present) {
      map['topic'] = Variable<String>(topic.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TextGroupCompanion(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('topic: $topic, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class Permission extends Table with TableInfo<Permission, PermissionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Permission(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'permission';
  @override
  VerificationContext validateIntegrity(
    Insertable<PermissionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PermissionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PermissionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Permission createAlias(String alias) {
    return Permission(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class PermissionData extends DataClass implements Insertable<PermissionData> {
  final int id;
  final String name;
  final String? description;
  final int createdAt;
  final int updatedAt;
  const PermissionData({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  PermissionCompanion toCompanion(bool nullToAbsent) {
    return PermissionCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PermissionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PermissionData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  PermissionData copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => PermissionData(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PermissionData copyWithCompanion(PermissionCompanion data) {
    return PermissionData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PermissionData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PermissionData &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PermissionCompanion extends UpdateCompanion<PermissionData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const PermissionCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PermissionCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<PermissionData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PermissionCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return PermissionCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PermissionCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class ChannelMember extends Table
    with TableInfo<ChannelMember, ChannelMemberData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ChannelMember(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES channel ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  late final GeneratedColumn<int> joinedAt = GeneratedColumn<int>(
    'joined_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, channelId, userId, role, joinedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channel_member';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChannelMemberData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {channelId, userId},
  ];
  @override
  ChannelMemberData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChannelMemberData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}joined_at'],
      )!,
    );
  }

  @override
  ChannelMember createAlias(String alias) {
    return ChannelMember(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(channel_id, user_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class ChannelMemberData extends DataClass
    implements Insertable<ChannelMemberData> {
  final int id;
  final int channelId;
  final int userId;
  final String role;
  final int joinedAt;
  const ChannelMemberData({
    required this.id,
    required this.channelId,
    required this.userId,
    required this.role,
    required this.joinedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['channel_id'] = Variable<int>(channelId);
    map['user_id'] = Variable<int>(userId);
    map['role'] = Variable<String>(role);
    map['joined_at'] = Variable<int>(joinedAt);
    return map;
  }

  ChannelMemberCompanion toCompanion(bool nullToAbsent) {
    return ChannelMemberCompanion(
      id: Value(id),
      channelId: Value(channelId),
      userId: Value(userId),
      role: Value(role),
      joinedAt: Value(joinedAt),
    );
  }

  factory ChannelMemberData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChannelMemberData(
      id: serializer.fromJson<int>(json['id']),
      channelId: serializer.fromJson<int>(json['channel_id']),
      userId: serializer.fromJson<int>(json['user_id']),
      role: serializer.fromJson<String>(json['role']),
      joinedAt: serializer.fromJson<int>(json['joined_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'channel_id': serializer.toJson<int>(channelId),
      'user_id': serializer.toJson<int>(userId),
      'role': serializer.toJson<String>(role),
      'joined_at': serializer.toJson<int>(joinedAt),
    };
  }

  ChannelMemberData copyWith({
    int? id,
    int? channelId,
    int? userId,
    String? role,
    int? joinedAt,
  }) => ChannelMemberData(
    id: id ?? this.id,
    channelId: channelId ?? this.channelId,
    userId: userId ?? this.userId,
    role: role ?? this.role,
    joinedAt: joinedAt ?? this.joinedAt,
  );
  ChannelMemberData copyWithCompanion(ChannelMemberCompanion data) {
    return ChannelMemberData(
      id: data.id.present ? data.id.value : this.id,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      userId: data.userId.present ? data.userId.value : this.userId,
      role: data.role.present ? data.role.value : this.role,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelMemberData(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('userId: $userId, ')
          ..write('role: $role, ')
          ..write('joinedAt: $joinedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, channelId, userId, role, joinedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelMemberData &&
          other.id == this.id &&
          other.channelId == this.channelId &&
          other.userId == this.userId &&
          other.role == this.role &&
          other.joinedAt == this.joinedAt);
}

class ChannelMemberCompanion extends UpdateCompanion<ChannelMemberData> {
  final Value<int> id;
  final Value<int> channelId;
  final Value<int> userId;
  final Value<String> role;
  final Value<int> joinedAt;
  const ChannelMemberCompanion({
    this.id = const Value.absent(),
    this.channelId = const Value.absent(),
    this.userId = const Value.absent(),
    this.role = const Value.absent(),
    this.joinedAt = const Value.absent(),
  });
  ChannelMemberCompanion.insert({
    this.id = const Value.absent(),
    required int channelId,
    required int userId,
    required String role,
    this.joinedAt = const Value.absent(),
  }) : channelId = Value(channelId),
       userId = Value(userId),
       role = Value(role);
  static Insertable<ChannelMemberData> custom({
    Expression<int>? id,
    Expression<int>? channelId,
    Expression<int>? userId,
    Expression<String>? role,
    Expression<int>? joinedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (channelId != null) 'channel_id': channelId,
      if (userId != null) 'user_id': userId,
      if (role != null) 'role': role,
      if (joinedAt != null) 'joined_at': joinedAt,
    });
  }

  ChannelMemberCompanion copyWith({
    Value<int>? id,
    Value<int>? channelId,
    Value<int>? userId,
    Value<String>? role,
    Value<int>? joinedAt,
  }) {
    return ChannelMemberCompanion(
      id: id ?? this.id,
      channelId: channelId ?? this.channelId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<int>(joinedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelMemberCompanion(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('userId: $userId, ')
          ..write('role: $role, ')
          ..write('joinedAt: $joinedAt')
          ..write(')'))
        .toString();
  }
}

class VoiceChannel extends Table
    with TableInfo<VoiceChannel, VoiceChannelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  VoiceChannel(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES channel ON DELETE CASCADE',
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'isActive',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  late final GeneratedColumn<double> startedAt = GeneratedColumn<double>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  late final GeneratedColumn<double> endedAt = GeneratedColumn<double>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    channelId,
    isActive,
    startedAt,
    endedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voice_channel';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoiceChannelData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    if (data.containsKey('isActive')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['isActive']!, _isActiveMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoiceChannelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceChannelData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isActive'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}started_at'],
      ),
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ended_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  VoiceChannel createAlias(String alias) {
    return VoiceChannel(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class VoiceChannelData extends DataClass
    implements Insertable<VoiceChannelData> {
  final int id;
  final int channelId;
  final bool isActive;
  final double? startedAt;
  final double? endedAt;
  final int createdAt;
  const VoiceChannelData({
    required this.id,
    required this.channelId,
    required this.isActive,
    this.startedAt,
    this.endedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['channel_id'] = Variable<int>(channelId);
    map['isActive'] = Variable<bool>(isActive);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<double>(startedAt);
    }
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<double>(endedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  VoiceChannelCompanion toCompanion(bool nullToAbsent) {
    return VoiceChannelCompanion(
      id: Value(id),
      channelId: Value(channelId),
      isActive: Value(isActive),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      createdAt: Value(createdAt),
    );
  }

  factory VoiceChannelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceChannelData(
      id: serializer.fromJson<int>(json['id']),
      channelId: serializer.fromJson<int>(json['channel_id']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      startedAt: serializer.fromJson<double?>(json['started_at']),
      endedAt: serializer.fromJson<double?>(json['ended_at']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'channel_id': serializer.toJson<int>(channelId),
      'isActive': serializer.toJson<bool>(isActive),
      'started_at': serializer.toJson<double?>(startedAt),
      'ended_at': serializer.toJson<double?>(endedAt),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  VoiceChannelData copyWith({
    int? id,
    int? channelId,
    bool? isActive,
    Value<double?> startedAt = const Value.absent(),
    Value<double?> endedAt = const Value.absent(),
    int? createdAt,
  }) => VoiceChannelData(
    id: id ?? this.id,
    channelId: channelId ?? this.channelId,
    isActive: isActive ?? this.isActive,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  VoiceChannelData copyWithCompanion(VoiceChannelCompanion data) {
    return VoiceChannelData(
      id: data.id.present ? data.id.value : this.id,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceChannelData(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('isActive: $isActive, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, channelId, isActive, startedAt, endedAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceChannelData &&
          other.id == this.id &&
          other.channelId == this.channelId &&
          other.isActive == this.isActive &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.createdAt == this.createdAt);
}

class VoiceChannelCompanion extends UpdateCompanion<VoiceChannelData> {
  final Value<int> id;
  final Value<int> channelId;
  final Value<bool> isActive;
  final Value<double?> startedAt;
  final Value<double?> endedAt;
  final Value<int> createdAt;
  const VoiceChannelCompanion({
    this.id = const Value.absent(),
    this.channelId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VoiceChannelCompanion.insert({
    this.id = const Value.absent(),
    required int channelId,
    this.isActive = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : channelId = Value(channelId);
  static Insertable<VoiceChannelData> custom({
    Expression<int>? id,
    Expression<int>? channelId,
    Expression<bool>? isActive,
    Expression<double>? startedAt,
    Expression<double>? endedAt,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (channelId != null) 'channel_id': channelId,
      if (isActive != null) 'isActive': isActive,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VoiceChannelCompanion copyWith({
    Value<int>? id,
    Value<int>? channelId,
    Value<bool>? isActive,
    Value<double?>? startedAt,
    Value<double?>? endedAt,
    Value<int>? createdAt,
  }) {
    return VoiceChannelCompanion(
      id: id ?? this.id,
      channelId: channelId ?? this.channelId,
      isActive: isActive ?? this.isActive,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (isActive.present) {
      map['isActive'] = Variable<bool>(isActive.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<double>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<double>(endedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoiceChannelCompanion(')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('isActive: $isActive, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class VoiceChat extends Table with TableInfo<VoiceChat, VoiceChatData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  VoiceChat(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _voiceChannelIdMeta = const VerificationMeta(
    'voiceChannelId',
  );
  late final GeneratedColumn<int> voiceChannelId = GeneratedColumn<int>(
    'voice_channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES voice_channel ON DELETE CASCADE',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _chatMeta = const VerificationMeta('chat');
  late final GeneratedColumn<String> chat = GeneratedColumn<String>(
    'chat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _replayToMessageIdMeta = const VerificationMeta(
    'replayToMessageId',
  );
  late final GeneratedColumn<int> replayToMessageId = GeneratedColumn<int>(
    'replay_to_message_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES voice_chat ON DELETE SET NULL',
  );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  late final GeneratedColumn<int> joinedAt = GeneratedColumn<int>(
    'joined_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _leftAtMeta = const VerificationMeta('leftAt');
  late final GeneratedColumn<double> leftAt = GeneratedColumn<double>(
    'left_at',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    voiceChannelId,
    userId,
    chat,
    replayToMessageId,
    joinedAt,
    leftAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voice_chat';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoiceChatData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('voice_channel_id')) {
      context.handle(
        _voiceChannelIdMeta,
        voiceChannelId.isAcceptableOrUnknown(
          data['voice_channel_id']!,
          _voiceChannelIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_voiceChannelIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('chat')) {
      context.handle(
        _chatMeta,
        chat.isAcceptableOrUnknown(data['chat']!, _chatMeta),
      );
    } else if (isInserting) {
      context.missing(_chatMeta);
    }
    if (data.containsKey('replay_to_message_id')) {
      context.handle(
        _replayToMessageIdMeta,
        replayToMessageId.isAcceptableOrUnknown(
          data['replay_to_message_id']!,
          _replayToMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    }
    if (data.containsKey('left_at')) {
      context.handle(
        _leftAtMeta,
        leftAt.isAcceptableOrUnknown(data['left_at']!, _leftAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoiceChatData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceChatData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      voiceChannelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voice_channel_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      chat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat'],
      )!,
      replayToMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}replay_to_message_id'],
      ),
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}joined_at'],
      )!,
      leftAt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}left_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  VoiceChat createAlias(String alias) {
    return VoiceChat(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class VoiceChatData extends DataClass implements Insertable<VoiceChatData> {
  final int id;
  final int voiceChannelId;
  final int userId;
  final String chat;
  final int? replayToMessageId;
  final int joinedAt;
  final double? leftAt;
  final int createdAt;
  const VoiceChatData({
    required this.id,
    required this.voiceChannelId,
    required this.userId,
    required this.chat,
    this.replayToMessageId,
    required this.joinedAt,
    this.leftAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['voice_channel_id'] = Variable<int>(voiceChannelId);
    map['user_id'] = Variable<int>(userId);
    map['chat'] = Variable<String>(chat);
    if (!nullToAbsent || replayToMessageId != null) {
      map['replay_to_message_id'] = Variable<int>(replayToMessageId);
    }
    map['joined_at'] = Variable<int>(joinedAt);
    if (!nullToAbsent || leftAt != null) {
      map['left_at'] = Variable<double>(leftAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  VoiceChatCompanion toCompanion(bool nullToAbsent) {
    return VoiceChatCompanion(
      id: Value(id),
      voiceChannelId: Value(voiceChannelId),
      userId: Value(userId),
      chat: Value(chat),
      replayToMessageId: replayToMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(replayToMessageId),
      joinedAt: Value(joinedAt),
      leftAt: leftAt == null && nullToAbsent
          ? const Value.absent()
          : Value(leftAt),
      createdAt: Value(createdAt),
    );
  }

  factory VoiceChatData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceChatData(
      id: serializer.fromJson<int>(json['id']),
      voiceChannelId: serializer.fromJson<int>(json['voice_channel_id']),
      userId: serializer.fromJson<int>(json['user_id']),
      chat: serializer.fromJson<String>(json['chat']),
      replayToMessageId: serializer.fromJson<int?>(
        json['replay_to_message_id'],
      ),
      joinedAt: serializer.fromJson<int>(json['joined_at']),
      leftAt: serializer.fromJson<double?>(json['left_at']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'voice_channel_id': serializer.toJson<int>(voiceChannelId),
      'user_id': serializer.toJson<int>(userId),
      'chat': serializer.toJson<String>(chat),
      'replay_to_message_id': serializer.toJson<int?>(replayToMessageId),
      'joined_at': serializer.toJson<int>(joinedAt),
      'left_at': serializer.toJson<double?>(leftAt),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  VoiceChatData copyWith({
    int? id,
    int? voiceChannelId,
    int? userId,
    String? chat,
    Value<int?> replayToMessageId = const Value.absent(),
    int? joinedAt,
    Value<double?> leftAt = const Value.absent(),
    int? createdAt,
  }) => VoiceChatData(
    id: id ?? this.id,
    voiceChannelId: voiceChannelId ?? this.voiceChannelId,
    userId: userId ?? this.userId,
    chat: chat ?? this.chat,
    replayToMessageId: replayToMessageId.present
        ? replayToMessageId.value
        : this.replayToMessageId,
    joinedAt: joinedAt ?? this.joinedAt,
    leftAt: leftAt.present ? leftAt.value : this.leftAt,
    createdAt: createdAt ?? this.createdAt,
  );
  VoiceChatData copyWithCompanion(VoiceChatCompanion data) {
    return VoiceChatData(
      id: data.id.present ? data.id.value : this.id,
      voiceChannelId: data.voiceChannelId.present
          ? data.voiceChannelId.value
          : this.voiceChannelId,
      userId: data.userId.present ? data.userId.value : this.userId,
      chat: data.chat.present ? data.chat.value : this.chat,
      replayToMessageId: data.replayToMessageId.present
          ? data.replayToMessageId.value
          : this.replayToMessageId,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
      leftAt: data.leftAt.present ? data.leftAt.value : this.leftAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceChatData(')
          ..write('id: $id, ')
          ..write('voiceChannelId: $voiceChannelId, ')
          ..write('userId: $userId, ')
          ..write('chat: $chat, ')
          ..write('replayToMessageId: $replayToMessageId, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('leftAt: $leftAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    voiceChannelId,
    userId,
    chat,
    replayToMessageId,
    joinedAt,
    leftAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceChatData &&
          other.id == this.id &&
          other.voiceChannelId == this.voiceChannelId &&
          other.userId == this.userId &&
          other.chat == this.chat &&
          other.replayToMessageId == this.replayToMessageId &&
          other.joinedAt == this.joinedAt &&
          other.leftAt == this.leftAt &&
          other.createdAt == this.createdAt);
}

class VoiceChatCompanion extends UpdateCompanion<VoiceChatData> {
  final Value<int> id;
  final Value<int> voiceChannelId;
  final Value<int> userId;
  final Value<String> chat;
  final Value<int?> replayToMessageId;
  final Value<int> joinedAt;
  final Value<double?> leftAt;
  final Value<int> createdAt;
  const VoiceChatCompanion({
    this.id = const Value.absent(),
    this.voiceChannelId = const Value.absent(),
    this.userId = const Value.absent(),
    this.chat = const Value.absent(),
    this.replayToMessageId = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.leftAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VoiceChatCompanion.insert({
    this.id = const Value.absent(),
    required int voiceChannelId,
    required int userId,
    required String chat,
    this.replayToMessageId = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.leftAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : voiceChannelId = Value(voiceChannelId),
       userId = Value(userId),
       chat = Value(chat);
  static Insertable<VoiceChatData> custom({
    Expression<int>? id,
    Expression<int>? voiceChannelId,
    Expression<int>? userId,
    Expression<String>? chat,
    Expression<int>? replayToMessageId,
    Expression<int>? joinedAt,
    Expression<double>? leftAt,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (voiceChannelId != null) 'voice_channel_id': voiceChannelId,
      if (userId != null) 'user_id': userId,
      if (chat != null) 'chat': chat,
      if (replayToMessageId != null) 'replay_to_message_id': replayToMessageId,
      if (joinedAt != null) 'joined_at': joinedAt,
      if (leftAt != null) 'left_at': leftAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VoiceChatCompanion copyWith({
    Value<int>? id,
    Value<int>? voiceChannelId,
    Value<int>? userId,
    Value<String>? chat,
    Value<int?>? replayToMessageId,
    Value<int>? joinedAt,
    Value<double?>? leftAt,
    Value<int>? createdAt,
  }) {
    return VoiceChatCompanion(
      id: id ?? this.id,
      voiceChannelId: voiceChannelId ?? this.voiceChannelId,
      userId: userId ?? this.userId,
      chat: chat ?? this.chat,
      replayToMessageId: replayToMessageId ?? this.replayToMessageId,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt ?? this.leftAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (voiceChannelId.present) {
      map['voice_channel_id'] = Variable<int>(voiceChannelId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (chat.present) {
      map['chat'] = Variable<String>(chat.value);
    }
    if (replayToMessageId.present) {
      map['replay_to_message_id'] = Variable<int>(replayToMessageId.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<int>(joinedAt.value);
    }
    if (leftAt.present) {
      map['left_at'] = Variable<double>(leftAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoiceChatCompanion(')
          ..write('id: $id, ')
          ..write('voiceChannelId: $voiceChannelId, ')
          ..write('userId: $userId, ')
          ..write('chat: $chat, ')
          ..write('replayToMessageId: $replayToMessageId, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('leftAt: $leftAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class TextChannel extends Table with TableInfo<TextChannel, TextChannelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  TextChannel(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES text_group(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _topicMeta = const VerificationMeta('topic');
  late final GeneratedColumn<String> topic = GeneratedColumn<String>(
    'topic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'isArchived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  late final GeneratedColumn<double> archivedAt = GeneratedColumn<double>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    topic,
    isArchived,
    archivedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'text_channel';
  @override
  VerificationContext validateIntegrity(
    Insertable<TextChannelData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    }
    if (data.containsKey('topic')) {
      context.handle(
        _topicMeta,
        topic.isAcceptableOrUnknown(data['topic']!, _topicMeta),
      );
    }
    if (data.containsKey('isArchived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['isArchived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TextChannelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TextChannelData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      ),
      topic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic'],
      ),
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isArchived'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}archived_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  TextChannel createAlias(String alias) {
    return TextChannel(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class TextChannelData extends DataClass implements Insertable<TextChannelData> {
  final int id;
  final int? groupId;
  final String? topic;
  final bool isArchived;
  final double? archivedAt;
  final int createdAt;
  const TextChannelData({
    required this.id,
    this.groupId,
    this.topic,
    required this.isArchived,
    this.archivedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || groupId != null) {
      map['group_id'] = Variable<int>(groupId);
    }
    if (!nullToAbsent || topic != null) {
      map['topic'] = Variable<String>(topic);
    }
    map['isArchived'] = Variable<bool>(isArchived);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<double>(archivedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  TextChannelCompanion toCompanion(bool nullToAbsent) {
    return TextChannelCompanion(
      id: Value(id),
      groupId: groupId == null && nullToAbsent
          ? const Value.absent()
          : Value(groupId),
      topic: topic == null && nullToAbsent
          ? const Value.absent()
          : Value(topic),
      isArchived: Value(isArchived),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      createdAt: Value(createdAt),
    );
  }

  factory TextChannelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TextChannelData(
      id: serializer.fromJson<int>(json['id']),
      groupId: serializer.fromJson<int?>(json['group_id']),
      topic: serializer.fromJson<String?>(json['topic']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      archivedAt: serializer.fromJson<double?>(json['archived_at']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'group_id': serializer.toJson<int?>(groupId),
      'topic': serializer.toJson<String?>(topic),
      'isArchived': serializer.toJson<bool>(isArchived),
      'archived_at': serializer.toJson<double?>(archivedAt),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  TextChannelData copyWith({
    int? id,
    Value<int?> groupId = const Value.absent(),
    Value<String?> topic = const Value.absent(),
    bool? isArchived,
    Value<double?> archivedAt = const Value.absent(),
    int? createdAt,
  }) => TextChannelData(
    id: id ?? this.id,
    groupId: groupId.present ? groupId.value : this.groupId,
    topic: topic.present ? topic.value : this.topic,
    isArchived: isArchived ?? this.isArchived,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  TextChannelData copyWithCompanion(TextChannelCompanion data) {
    return TextChannelData(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      topic: data.topic.present ? data.topic.value : this.topic,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TextChannelData(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('topic: $topic, ')
          ..write('isArchived: $isArchived, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, groupId, topic, isArchived, archivedAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextChannelData &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.topic == this.topic &&
          other.isArchived == this.isArchived &&
          other.archivedAt == this.archivedAt &&
          other.createdAt == this.createdAt);
}

class TextChannelCompanion extends UpdateCompanion<TextChannelData> {
  final Value<int> id;
  final Value<int?> groupId;
  final Value<String?> topic;
  final Value<bool> isArchived;
  final Value<double?> archivedAt;
  final Value<int> createdAt;
  const TextChannelCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.topic = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TextChannelCompanion.insert({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.topic = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<TextChannelData> custom({
    Expression<int>? id,
    Expression<int>? groupId,
    Expression<String>? topic,
    Expression<bool>? isArchived,
    Expression<double>? archivedAt,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (topic != null) 'topic': topic,
      if (isArchived != null) 'isArchived': isArchived,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TextChannelCompanion copyWith({
    Value<int>? id,
    Value<int?>? groupId,
    Value<String?>? topic,
    Value<bool>? isArchived,
    Value<double?>? archivedAt,
    Value<int>? createdAt,
  }) {
    return TextChannelCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      topic: topic ?? this.topic,
      isArchived: isArchived ?? this.isArchived,
      archivedAt: archivedAt ?? this.archivedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (topic.present) {
      map['topic'] = Variable<String>(topic.value);
    }
    if (isArchived.present) {
      map['isArchived'] = Variable<bool>(isArchived.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<double>(archivedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TextChannelCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('topic: $topic, ')
          ..write('isArchived: $isArchived, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class TextMessage extends Table with TableInfo<TextMessage, TextMessageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  TextMessage(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _textChannelIdMeta = const VerificationMeta(
    'textChannelId',
  );
  late final GeneratedColumn<int> textChannelId = GeneratedColumn<int>(
    'text_channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES text_channel ON DELETE CASCADE',
  );
  static const VerificationMeta _senderIdMeta = const VerificationMeta(
    'senderId',
  );
  late final GeneratedColumn<int> senderId = GeneratedColumn<int>(
    'sender_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _replyToMessageIdMeta = const VerificationMeta(
    'replyToMessageId',
  );
  late final GeneratedColumn<int> replyToMessageId = GeneratedColumn<int>(
    'reply_to_message_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES text_message ON DELETE SET NULL',
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sentAtMeta = const VerificationMeta('sentAt');
  late final GeneratedColumn<int> sentAt = GeneratedColumn<int>(
    'sent_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _isEditedMeta = const VerificationMeta(
    'isEdited',
  );
  late final GeneratedColumn<bool> isEdited = GeneratedColumn<bool>(
    'isEdited',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    textChannelId,
    senderId,
    replyToMessageId,
    content,
    sentAt,
    isEdited,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'text_message';
  @override
  VerificationContext validateIntegrity(
    Insertable<TextMessageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('text_channel_id')) {
      context.handle(
        _textChannelIdMeta,
        textChannelId.isAcceptableOrUnknown(
          data['text_channel_id']!,
          _textChannelIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_textChannelIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(
        _senderIdMeta,
        senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('reply_to_message_id')) {
      context.handle(
        _replyToMessageIdMeta,
        replyToMessageId.isAcceptableOrUnknown(
          data['reply_to_message_id']!,
          _replyToMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('sent_at')) {
      context.handle(
        _sentAtMeta,
        sentAt.isAcceptableOrUnknown(data['sent_at']!, _sentAtMeta),
      );
    }
    if (data.containsKey('isEdited')) {
      context.handle(
        _isEditedMeta,
        isEdited.isAcceptableOrUnknown(data['isEdited']!, _isEditedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TextMessageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TextMessageData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      textChannelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}text_channel_id'],
      )!,
      senderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sender_id'],
      )!,
      replyToMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reply_to_message_id'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      sentAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_at'],
      )!,
      isEdited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isEdited'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  TextMessage createAlias(String alias) {
    return TextMessage(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class TextMessageData extends DataClass implements Insertable<TextMessageData> {
  final int id;
  final int textChannelId;
  final int senderId;
  final int? replyToMessageId;
  final String content;
  final int sentAt;
  final bool isEdited;
  final int createdAt;
  const TextMessageData({
    required this.id,
    required this.textChannelId,
    required this.senderId,
    this.replyToMessageId,
    required this.content,
    required this.sentAt,
    required this.isEdited,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['text_channel_id'] = Variable<int>(textChannelId);
    map['sender_id'] = Variable<int>(senderId);
    if (!nullToAbsent || replyToMessageId != null) {
      map['reply_to_message_id'] = Variable<int>(replyToMessageId);
    }
    map['content'] = Variable<String>(content);
    map['sent_at'] = Variable<int>(sentAt);
    map['isEdited'] = Variable<bool>(isEdited);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  TextMessageCompanion toCompanion(bool nullToAbsent) {
    return TextMessageCompanion(
      id: Value(id),
      textChannelId: Value(textChannelId),
      senderId: Value(senderId),
      replyToMessageId: replyToMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(replyToMessageId),
      content: Value(content),
      sentAt: Value(sentAt),
      isEdited: Value(isEdited),
      createdAt: Value(createdAt),
    );
  }

  factory TextMessageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TextMessageData(
      id: serializer.fromJson<int>(json['id']),
      textChannelId: serializer.fromJson<int>(json['text_channel_id']),
      senderId: serializer.fromJson<int>(json['sender_id']),
      replyToMessageId: serializer.fromJson<int?>(json['reply_to_message_id']),
      content: serializer.fromJson<String>(json['content']),
      sentAt: serializer.fromJson<int>(json['sent_at']),
      isEdited: serializer.fromJson<bool>(json['isEdited']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'text_channel_id': serializer.toJson<int>(textChannelId),
      'sender_id': serializer.toJson<int>(senderId),
      'reply_to_message_id': serializer.toJson<int?>(replyToMessageId),
      'content': serializer.toJson<String>(content),
      'sent_at': serializer.toJson<int>(sentAt),
      'isEdited': serializer.toJson<bool>(isEdited),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  TextMessageData copyWith({
    int? id,
    int? textChannelId,
    int? senderId,
    Value<int?> replyToMessageId = const Value.absent(),
    String? content,
    int? sentAt,
    bool? isEdited,
    int? createdAt,
  }) => TextMessageData(
    id: id ?? this.id,
    textChannelId: textChannelId ?? this.textChannelId,
    senderId: senderId ?? this.senderId,
    replyToMessageId: replyToMessageId.present
        ? replyToMessageId.value
        : this.replyToMessageId,
    content: content ?? this.content,
    sentAt: sentAt ?? this.sentAt,
    isEdited: isEdited ?? this.isEdited,
    createdAt: createdAt ?? this.createdAt,
  );
  TextMessageData copyWithCompanion(TextMessageCompanion data) {
    return TextMessageData(
      id: data.id.present ? data.id.value : this.id,
      textChannelId: data.textChannelId.present
          ? data.textChannelId.value
          : this.textChannelId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      replyToMessageId: data.replyToMessageId.present
          ? data.replyToMessageId.value
          : this.replyToMessageId,
      content: data.content.present ? data.content.value : this.content,
      sentAt: data.sentAt.present ? data.sentAt.value : this.sentAt,
      isEdited: data.isEdited.present ? data.isEdited.value : this.isEdited,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TextMessageData(')
          ..write('id: $id, ')
          ..write('textChannelId: $textChannelId, ')
          ..write('senderId: $senderId, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('content: $content, ')
          ..write('sentAt: $sentAt, ')
          ..write('isEdited: $isEdited, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    textChannelId,
    senderId,
    replyToMessageId,
    content,
    sentAt,
    isEdited,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextMessageData &&
          other.id == this.id &&
          other.textChannelId == this.textChannelId &&
          other.senderId == this.senderId &&
          other.replyToMessageId == this.replyToMessageId &&
          other.content == this.content &&
          other.sentAt == this.sentAt &&
          other.isEdited == this.isEdited &&
          other.createdAt == this.createdAt);
}

class TextMessageCompanion extends UpdateCompanion<TextMessageData> {
  final Value<int> id;
  final Value<int> textChannelId;
  final Value<int> senderId;
  final Value<int?> replyToMessageId;
  final Value<String> content;
  final Value<int> sentAt;
  final Value<bool> isEdited;
  final Value<int> createdAt;
  const TextMessageCompanion({
    this.id = const Value.absent(),
    this.textChannelId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.replyToMessageId = const Value.absent(),
    this.content = const Value.absent(),
    this.sentAt = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TextMessageCompanion.insert({
    this.id = const Value.absent(),
    required int textChannelId,
    required int senderId,
    this.replyToMessageId = const Value.absent(),
    required String content,
    this.sentAt = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : textChannelId = Value(textChannelId),
       senderId = Value(senderId),
       content = Value(content);
  static Insertable<TextMessageData> custom({
    Expression<int>? id,
    Expression<int>? textChannelId,
    Expression<int>? senderId,
    Expression<int>? replyToMessageId,
    Expression<String>? content,
    Expression<int>? sentAt,
    Expression<bool>? isEdited,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (textChannelId != null) 'text_channel_id': textChannelId,
      if (senderId != null) 'sender_id': senderId,
      if (replyToMessageId != null) 'reply_to_message_id': replyToMessageId,
      if (content != null) 'content': content,
      if (sentAt != null) 'sent_at': sentAt,
      if (isEdited != null) 'isEdited': isEdited,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TextMessageCompanion copyWith({
    Value<int>? id,
    Value<int>? textChannelId,
    Value<int>? senderId,
    Value<int?>? replyToMessageId,
    Value<String>? content,
    Value<int>? sentAt,
    Value<bool>? isEdited,
    Value<int>? createdAt,
  }) {
    return TextMessageCompanion(
      id: id ?? this.id,
      textChannelId: textChannelId ?? this.textChannelId,
      senderId: senderId ?? this.senderId,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      content: content ?? this.content,
      sentAt: sentAt ?? this.sentAt,
      isEdited: isEdited ?? this.isEdited,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (textChannelId.present) {
      map['text_channel_id'] = Variable<int>(textChannelId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<int>(senderId.value);
    }
    if (replyToMessageId.present) {
      map['reply_to_message_id'] = Variable<int>(replyToMessageId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (sentAt.present) {
      map['sent_at'] = Variable<int>(sentAt.value);
    }
    if (isEdited.present) {
      map['isEdited'] = Variable<bool>(isEdited.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TextMessageCompanion(')
          ..write('id: $id, ')
          ..write('textChannelId: $textChannelId, ')
          ..write('senderId: $senderId, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('content: $content, ')
          ..write('sentAt: $sentAt, ')
          ..write('isEdited: $isEdited, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class Freind extends Table with TableInfo<Freind, FreindData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Freind(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _friendIdMeta = const VerificationMeta(
    'friendId',
  );
  late final GeneratedColumn<int> friendId = GeneratedColumn<int>(
    'friend_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'DEFAULT \'pending\' NOT NULL CHECK (status IN (\'pending\', \'accepted\', \'rejected\', \'blocked\'))',
    defaultValue: const CustomExpression('\'pending\''),
  );
  static const VerificationMeta _aliasNameMeta = const VerificationMeta(
    'aliasName',
  );
  late final GeneratedColumn<String> aliasName = GeneratedColumn<String>(
    'alias_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isAcceptedMeta = const VerificationMeta(
    'isAccepted',
  );
  late final GeneratedColumn<bool> isAccepted = GeneratedColumn<bool>(
    'is_accepted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isBlockedMeta = const VerificationMeta(
    'isBlocked',
  );
  late final GeneratedColumn<bool> isBlocked = GeneratedColumn<bool>(
    'is_blocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isRejectedMeta = const VerificationMeta(
    'isRejected',
  );
  late final GeneratedColumn<bool> isRejected = GeneratedColumn<bool>(
    'is_rejected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE NOT NULL',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _isPendingMeta = const VerificationMeta(
    'isPending',
  );
  late final GeneratedColumn<bool> isPending = GeneratedColumn<bool>(
    'is_pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT TRUE NOT NULL',
    defaultValue: const CustomExpression('TRUE'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT FALSE',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT (strftime(\'%s\', \'now\')) NOT NULL',
    defaultValue: const CustomExpression('strftime(\'%s\', \'now\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    friendId,
    status,
    aliasName,
    isAccepted,
    isBlocked,
    isFavorite,
    isRejected,
    isPending,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'freind';
  @override
  VerificationContext validateIntegrity(
    Insertable<FreindData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('friend_id')) {
      context.handle(
        _friendIdMeta,
        friendId.isAcceptableOrUnknown(data['friend_id']!, _friendIdMeta),
      );
    } else if (isInserting) {
      context.missing(_friendIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('alias_name')) {
      context.handle(
        _aliasNameMeta,
        aliasName.isAcceptableOrUnknown(data['alias_name']!, _aliasNameMeta),
      );
    }
    if (data.containsKey('is_accepted')) {
      context.handle(
        _isAcceptedMeta,
        isAccepted.isAcceptableOrUnknown(data['is_accepted']!, _isAcceptedMeta),
      );
    }
    if (data.containsKey('is_blocked')) {
      context.handle(
        _isBlockedMeta,
        isBlocked.isAcceptableOrUnknown(data['is_blocked']!, _isBlockedMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('is_rejected')) {
      context.handle(
        _isRejectedMeta,
        isRejected.isAcceptableOrUnknown(data['is_rejected']!, _isRejectedMeta),
      );
    }
    if (data.containsKey('is_pending')) {
      context.handle(
        _isPendingMeta,
        isPending.isAcceptableOrUnknown(data['is_pending']!, _isPendingMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {userId, friendId},
  ];
  @override
  FreindData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FreindData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      ),
      friendId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friend_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      aliasName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alias_name'],
      ),
      isAccepted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_accepted'],
      )!,
      isBlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blocked'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      isRejected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_rejected'],
      )!,
      isPending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_pending'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Freind createAlias(String alias) {
    return Freind(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE(user_id, friend_id)',
    'CHECK(user_id != friend_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class FreindData extends DataClass implements Insertable<FreindData> {
  final int id;
  final int? userId;
  final int friendId;
  final String status;
  final String? aliasName;
  final bool isAccepted;
  final bool isBlocked;
  final bool isFavorite;
  final bool isRejected;
  final bool isPending;
  final bool? isDeleted;
  final int createdAt;
  final int updatedAt;
  const FreindData({
    required this.id,
    this.userId,
    required this.friendId,
    required this.status,
    this.aliasName,
    required this.isAccepted,
    required this.isBlocked,
    required this.isFavorite,
    required this.isRejected,
    required this.isPending,
    this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    map['friend_id'] = Variable<int>(friendId);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || aliasName != null) {
      map['alias_name'] = Variable<String>(aliasName);
    }
    map['is_accepted'] = Variable<bool>(isAccepted);
    map['is_blocked'] = Variable<bool>(isBlocked);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['is_rejected'] = Variable<bool>(isRejected);
    map['is_pending'] = Variable<bool>(isPending);
    if (!nullToAbsent || isDeleted != null) {
      map['is_deleted'] = Variable<bool>(isDeleted);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FreindCompanion toCompanion(bool nullToAbsent) {
    return FreindCompanion(
      id: Value(id),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      friendId: Value(friendId),
      status: Value(status),
      aliasName: aliasName == null && nullToAbsent
          ? const Value.absent()
          : Value(aliasName),
      isAccepted: Value(isAccepted),
      isBlocked: Value(isBlocked),
      isFavorite: Value(isFavorite),
      isRejected: Value(isRejected),
      isPending: Value(isPending),
      isDeleted: isDeleted == null && nullToAbsent
          ? const Value.absent()
          : Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FreindData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FreindData(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int?>(json['user_id']),
      friendId: serializer.fromJson<int>(json['friend_id']),
      status: serializer.fromJson<String>(json['status']),
      aliasName: serializer.fromJson<String?>(json['alias_name']),
      isAccepted: serializer.fromJson<bool>(json['is_accepted']),
      isBlocked: serializer.fromJson<bool>(json['is_blocked']),
      isFavorite: serializer.fromJson<bool>(json['is_favorite']),
      isRejected: serializer.fromJson<bool>(json['is_rejected']),
      isPending: serializer.fromJson<bool>(json['is_pending']),
      isDeleted: serializer.fromJson<bool?>(json['is_deleted']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'user_id': serializer.toJson<int?>(userId),
      'friend_id': serializer.toJson<int>(friendId),
      'status': serializer.toJson<String>(status),
      'alias_name': serializer.toJson<String?>(aliasName),
      'is_accepted': serializer.toJson<bool>(isAccepted),
      'is_blocked': serializer.toJson<bool>(isBlocked),
      'is_favorite': serializer.toJson<bool>(isFavorite),
      'is_rejected': serializer.toJson<bool>(isRejected),
      'is_pending': serializer.toJson<bool>(isPending),
      'is_deleted': serializer.toJson<bool?>(isDeleted),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  FreindData copyWith({
    int? id,
    Value<int?> userId = const Value.absent(),
    int? friendId,
    String? status,
    Value<String?> aliasName = const Value.absent(),
    bool? isAccepted,
    bool? isBlocked,
    bool? isFavorite,
    bool? isRejected,
    bool? isPending,
    Value<bool?> isDeleted = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => FreindData(
    id: id ?? this.id,
    userId: userId.present ? userId.value : this.userId,
    friendId: friendId ?? this.friendId,
    status: status ?? this.status,
    aliasName: aliasName.present ? aliasName.value : this.aliasName,
    isAccepted: isAccepted ?? this.isAccepted,
    isBlocked: isBlocked ?? this.isBlocked,
    isFavorite: isFavorite ?? this.isFavorite,
    isRejected: isRejected ?? this.isRejected,
    isPending: isPending ?? this.isPending,
    isDeleted: isDeleted.present ? isDeleted.value : this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FreindData copyWithCompanion(FreindCompanion data) {
    return FreindData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      friendId: data.friendId.present ? data.friendId.value : this.friendId,
      status: data.status.present ? data.status.value : this.status,
      aliasName: data.aliasName.present ? data.aliasName.value : this.aliasName,
      isAccepted: data.isAccepted.present
          ? data.isAccepted.value
          : this.isAccepted,
      isBlocked: data.isBlocked.present ? data.isBlocked.value : this.isBlocked,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      isRejected: data.isRejected.present
          ? data.isRejected.value
          : this.isRejected,
      isPending: data.isPending.present ? data.isPending.value : this.isPending,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FreindData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('friendId: $friendId, ')
          ..write('status: $status, ')
          ..write('aliasName: $aliasName, ')
          ..write('isAccepted: $isAccepted, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isRejected: $isRejected, ')
          ..write('isPending: $isPending, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    friendId,
    status,
    aliasName,
    isAccepted,
    isBlocked,
    isFavorite,
    isRejected,
    isPending,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FreindData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.friendId == this.friendId &&
          other.status == this.status &&
          other.aliasName == this.aliasName &&
          other.isAccepted == this.isAccepted &&
          other.isBlocked == this.isBlocked &&
          other.isFavorite == this.isFavorite &&
          other.isRejected == this.isRejected &&
          other.isPending == this.isPending &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FreindCompanion extends UpdateCompanion<FreindData> {
  final Value<int> id;
  final Value<int?> userId;
  final Value<int> friendId;
  final Value<String> status;
  final Value<String?> aliasName;
  final Value<bool> isAccepted;
  final Value<bool> isBlocked;
  final Value<bool> isFavorite;
  final Value<bool> isRejected;
  final Value<bool> isPending;
  final Value<bool?> isDeleted;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const FreindCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.friendId = const Value.absent(),
    this.status = const Value.absent(),
    this.aliasName = const Value.absent(),
    this.isAccepted = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isRejected = const Value.absent(),
    this.isPending = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FreindCompanion.insert({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    required int friendId,
    this.status = const Value.absent(),
    this.aliasName = const Value.absent(),
    this.isAccepted = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isRejected = const Value.absent(),
    this.isPending = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : friendId = Value(friendId);
  static Insertable<FreindData> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<int>? friendId,
    Expression<String>? status,
    Expression<String>? aliasName,
    Expression<bool>? isAccepted,
    Expression<bool>? isBlocked,
    Expression<bool>? isFavorite,
    Expression<bool>? isRejected,
    Expression<bool>? isPending,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (friendId != null) 'friend_id': friendId,
      if (status != null) 'status': status,
      if (aliasName != null) 'alias_name': aliasName,
      if (isAccepted != null) 'is_accepted': isAccepted,
      if (isBlocked != null) 'is_blocked': isBlocked,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (isRejected != null) 'is_rejected': isRejected,
      if (isPending != null) 'is_pending': isPending,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FreindCompanion copyWith({
    Value<int>? id,
    Value<int?>? userId,
    Value<int>? friendId,
    Value<String>? status,
    Value<String?>? aliasName,
    Value<bool>? isAccepted,
    Value<bool>? isBlocked,
    Value<bool>? isFavorite,
    Value<bool>? isRejected,
    Value<bool>? isPending,
    Value<bool?>? isDeleted,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return FreindCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      friendId: friendId ?? this.friendId,
      status: status ?? this.status,
      aliasName: aliasName ?? this.aliasName,
      isAccepted: isAccepted ?? this.isAccepted,
      isBlocked: isBlocked ?? this.isBlocked,
      isFavorite: isFavorite ?? this.isFavorite,
      isRejected: isRejected ?? this.isRejected,
      isPending: isPending ?? this.isPending,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (friendId.present) {
      map['friend_id'] = Variable<int>(friendId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (aliasName.present) {
      map['alias_name'] = Variable<String>(aliasName.value);
    }
    if (isAccepted.present) {
      map['is_accepted'] = Variable<bool>(isAccepted.value);
    }
    if (isBlocked.present) {
      map['is_blocked'] = Variable<bool>(isBlocked.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (isRejected.present) {
      map['is_rejected'] = Variable<bool>(isRejected.value);
    }
    if (isPending.present) {
      map['is_pending'] = Variable<bool>(isPending.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FreindCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('friendId: $friendId, ')
          ..write('status: $status, ')
          ..write('aliasName: $aliasName, ')
          ..write('isAccepted: $isAccepted, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isRejected: $isRejected, ')
          ..write('isPending: $isPending, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final User user = User(this);
  late final Server server = Server(this);
  late final AuditLog auditLog = AuditLog(this);
  late final UserPresence userPresence = UserPresence(this);
  late final Channel channel = Channel(this);
  late final VoiceState voiceState = VoiceState(this);
  late final Emoji emoji = Emoji(this);
  late final Ban ban = Ban(this);
  late final Invite invite = Invite(this);
  late final DmChannel dmChannel = DmChannel(this);
  late final DmParticipant dmParticipant = DmParticipant(this);
  late final Message message = Message(this);
  late final Role role = Role(this);
  late final MessageMention messageMention = MessageMention(this);
  late final MessageReaction messageReaction = MessageReaction(this);
  late final MessageAttachment messageAttachment = MessageAttachment(this);
  late final ChannelPermission channelPermission = ChannelPermission(this);
  late final ServerMember serverMember = ServerMember(this);
  late final MemberRole memberRole = MemberRole(this);
  late final Counter counter = Counter(this);
  late final Sync sync = Sync(this);
  late final TextGroup textGroup = TextGroup(this);
  late final Permission permission = Permission(this);
  late final ChannelMember channelMember = ChannelMember(this);
  late final VoiceChannel voiceChannel = VoiceChannel(this);
  late final VoiceChat voiceChat = VoiceChat(this);
  late final TextChannel textChannel = TextChannel(this);
  late final TextMessage textMessage = TextMessage(this);
  late final Freind freind = Freind(this);
  Future<List<AuditLogData>> createAuditLog(
    int serverId,
    int? userId,
    String actions,
    int? targetId,
    String? targetType,
    String? changess,
    String? reason,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO audit_log (server_id, user_id, actions, target_id, target_type, changess, reason) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7) RETURNING *',
      variables: [
        Variable<int>(serverId),
        Variable<int>(userId),
        Variable<String>(actions),
        Variable<int>(targetId),
        Variable<String>(targetType),
        Variable<String>(changess),
        Variable<String>(reason),
      ],
      updates: {auditLog},
    ).then((rows) => Future.wait(rows.map(auditLog.mapFromRow)));
  }

  Selectable<AuditLogData> getAllAuditLogs() {
    return customSelect(
      'SELECT * FROM audit_log',
      variables: [],
      readsFrom: {auditLog},
    ).asyncMap(auditLog.mapFromRow);
  }

  Selectable<AuditLogData> getAuditLogsByServerId(int serverId) {
    return customSelect(
      'SELECT * FROM audit_log WHERE server_id = ?1 ORDER BY created_at DESC',
      variables: [Variable<int>(serverId)],
      readsFrom: {auditLog},
    ).asyncMap(auditLog.mapFromRow);
  }

  Selectable<AuditLogData> getAuditLogsByUserId(int? userId) {
    return customSelect(
      'SELECT * FROM audit_log WHERE user_id = ?1 ORDER BY created_at DESC',
      variables: [Variable<int>(userId)],
      readsFrom: {auditLog},
    ).asyncMap(auditLog.mapFromRow);
  }

  Selectable<AuditLogData> getAuditLogsByServerAndAction(
    int serverId,
    String actions,
  ) {
    return customSelect(
      'SELECT * FROM audit_log WHERE server_id = ?1 AND actions = ?2 ORDER BY created_at DESC',
      variables: [Variable<int>(serverId), Variable<String>(actions)],
      readsFrom: {auditLog},
    ).asyncMap(auditLog.mapFromRow);
  }

  Future<int> deleteAuditLog(int id) {
    return customUpdate(
      'DELETE FROM audit_log WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {auditLog},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<AuditLogData> getAuditLogsByAction(String actions) {
    return customSelect(
      'SELECT * FROM audit_log WHERE actions = ?1 ORDER BY created_at DESC',
      variables: [Variable<String>(actions)],
      readsFrom: {auditLog},
    ).asyncMap(auditLog.mapFromRow);
  }

  Future<List<UserPresenceData>> createUserPresence(
    int userId,
    String? status,
    String? customStatus,
    String? customStatusEmoji,
    int? customStatusExpiresAt,
    String? activity,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO user_presence (user_id, status, custom_status, custom_status_emoji, custom_status_expires_at, activity) VALUES (?1, ?2, ?3, ?4, ?5, ?6) RETURNING *',
      variables: [
        Variable<int>(userId),
        Variable<String>(status),
        Variable<String>(customStatus),
        Variable<String>(customStatusEmoji),
        Variable<int>(customStatusExpiresAt),
        Variable<String>(activity),
      ],
      updates: {userPresence},
    ).then((rows) => Future.wait(rows.map(userPresence.mapFromRow)));
  }

  Selectable<UserPresenceData> getAllUserPresences() {
    return customSelect(
      'SELECT * FROM user_presence',
      variables: [],
      readsFrom: {userPresence},
    ).asyncMap(userPresence.mapFromRow);
  }

  Selectable<UserPresenceData> getUserPresenceByUserId(int userId) {
    return customSelect(
      'SELECT * FROM user_presence WHERE user_id = ?1',
      variables: [Variable<int>(userId)],
      readsFrom: {userPresence},
    ).asyncMap(userPresence.mapFromRow);
  }

  Selectable<UserPresenceData> getUserPresencesByStatus(String? status) {
    return customSelect(
      'SELECT * FROM user_presence WHERE status = ?1',
      variables: [Variable<String>(status)],
      readsFrom: {userPresence},
    ).asyncMap(userPresence.mapFromRow);
  }

  Future<int> updateUserPresence(
    String? status,
    String? customStatus,
    String? customStatusEmoji,
    int? customStatusExpiresAt,
    String? activity,
    int userId,
  ) {
    return customUpdate(
      'UPDATE user_presence SET status = ?1, custom_status = ?2, custom_status_emoji = ?3, custom_status_expires_at = ?4, activity = ?5, last_seen = strftime(\'%s\', \'now\'), updated_at = strftime(\'%s\', \'now\') WHERE user_id = ?6',
      variables: [
        Variable<String>(status),
        Variable<String>(customStatus),
        Variable<String>(customStatusEmoji),
        Variable<int>(customStatusExpiresAt),
        Variable<String>(activity),
        Variable<int>(userId),
      ],
      updates: {userPresence},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateUserPresenceStatus(String? status, int userId) {
    return customUpdate(
      'UPDATE user_presence SET status = ?1, last_seen = strftime(\'%s\', \'now\'), updated_at = strftime(\'%s\', \'now\') WHERE user_id = ?2',
      variables: [Variable<String>(status), Variable<int>(userId)],
      updates: {userPresence},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteUserPresence(int userId) {
    return customUpdate(
      'DELETE FROM user_presence WHERE user_id = ?1',
      variables: [Variable<int>(userId)],
      updates: {userPresence},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<VoiceStateData>> createVoiceState(
    int userId,
    int channelId,
    int? serverId,
    String sessionId,
    bool? isMuted,
    bool? isDeafened,
    bool? selfMute,
    bool? selfDeaf,
    bool? selfVideo,
    bool? selfStream,
    bool? suppress,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO voice_state (user_id, channel_id, server_id, session_id, is_muted, is_deafened, self_mute, self_deaf, self_video, self_stream, suppress) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11) RETURNING *',
      variables: [
        Variable<int>(userId),
        Variable<int>(channelId),
        Variable<int>(serverId),
        Variable<String>(sessionId),
        Variable<bool>(isMuted),
        Variable<bool>(isDeafened),
        Variable<bool>(selfMute),
        Variable<bool>(selfDeaf),
        Variable<bool>(selfVideo),
        Variable<bool>(selfStream),
        Variable<bool>(suppress),
      ],
      updates: {voiceState},
    ).then((rows) => Future.wait(rows.map(voiceState.mapFromRow)));
  }

  Selectable<VoiceStateData> getAllVoiceStates() {
    return customSelect(
      'SELECT * FROM voice_state',
      variables: [],
      readsFrom: {voiceState},
    ).asyncMap(voiceState.mapFromRow);
  }

  Selectable<VoiceStateData> getVoiceStatesByUserId(int userId) {
    return customSelect(
      'SELECT * FROM voice_state WHERE user_id = ?1',
      variables: [Variable<int>(userId)],
      readsFrom: {voiceState},
    ).asyncMap(voiceState.mapFromRow);
  }

  Selectable<VoiceStateData> getVoiceStatesByChannelId(int channelId) {
    return customSelect(
      'SELECT * FROM voice_state WHERE channel_id = ?1',
      variables: [Variable<int>(channelId)],
      readsFrom: {voiceState},
    ).asyncMap(voiceState.mapFromRow);
  }

  Selectable<VoiceStateData> getVoiceStateBySessionId(String sessionId) {
    return customSelect(
      'SELECT * FROM voice_state WHERE session_id = ?1',
      variables: [Variable<String>(sessionId)],
      readsFrom: {voiceState},
    ).asyncMap(voiceState.mapFromRow);
  }

  Future<int> updateVoiceState(
    bool? isMuted,
    bool? isDeafened,
    bool? selfMute,
    bool? selfDeaf,
    bool? selfVideo,
    bool? selfStream,
    bool? suppress,
    int id,
  ) {
    return customUpdate(
      'UPDATE voice_state SET is_muted = ?1, is_deafened = ?2, self_mute = ?3, self_deaf = ?4, self_video = ?5, self_stream = ?6, suppress = ?7, updated_at = strftime(\'%s\', \'now\') WHERE id = ?8',
      variables: [
        Variable<bool>(isMuted),
        Variable<bool>(isDeafened),
        Variable<bool>(selfMute),
        Variable<bool>(selfDeaf),
        Variable<bool>(selfVideo),
        Variable<bool>(selfStream),
        Variable<bool>(suppress),
        Variable<int>(id),
      ],
      updates: {voiceState},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteVoiceState(int id) {
    return customUpdate(
      'DELETE FROM voice_state WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {voiceState},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteVoiceStateByUserAndChannel(int userId, int channelId) {
    return customUpdate(
      'DELETE FROM voice_state WHERE user_id = ?1 AND channel_id = ?2',
      variables: [Variable<int>(userId), Variable<int>(channelId)],
      updates: {voiceState},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<EmojiData>> createEmoji(
    int serverId,
    String name,
    String imageUrl,
    int? creatorId,
    bool? requireColons,
    bool? managed,
    bool? animated,
    bool? available,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO emoji (server_id, name, image_url, creator_id, require_colons, managed, animated, available) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8) RETURNING *',
      variables: [
        Variable<int>(serverId),
        Variable<String>(name),
        Variable<String>(imageUrl),
        Variable<int>(creatorId),
        Variable<bool>(requireColons),
        Variable<bool>(managed),
        Variable<bool>(animated),
        Variable<bool>(available),
      ],
      updates: {emoji},
    ).then((rows) => Future.wait(rows.map(emoji.mapFromRow)));
  }

  Selectable<EmojiData> getAllEmojis() {
    return customSelect(
      'SELECT * FROM emoji WHERE is_deleted = FALSE AND available = TRUE',
      variables: [],
      readsFrom: {emoji},
    ).asyncMap(emoji.mapFromRow);
  }

  Selectable<EmojiData> getEmojisByServerId(int serverId) {
    return customSelect(
      'SELECT * FROM emoji WHERE server_id = ?1 AND is_deleted = FALSE AND available = TRUE',
      variables: [Variable<int>(serverId)],
      readsFrom: {emoji},
    ).asyncMap(emoji.mapFromRow);
  }

  Selectable<EmojiData> getEmojiById(int id) {
    return customSelect(
      'SELECT * FROM emoji WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {emoji},
    ).asyncMap(emoji.mapFromRow);
  }

  Selectable<EmojiData> getEmojiByName(String name, int serverId) {
    return customSelect(
      'SELECT * FROM emoji WHERE name = ?1 AND server_id = ?2',
      variables: [Variable<String>(name), Variable<int>(serverId)],
      readsFrom: {emoji},
    ).asyncMap(emoji.mapFromRow);
  }

  Future<int> updateEmoji(
    String name,
    String imageUrl,
    bool? requireColons,
    bool? available,
    int id,
  ) {
    return customUpdate(
      'UPDATE emoji SET name = ?1, image_url = ?2, require_colons = ?3, available = ?4 WHERE id = ?5',
      variables: [
        Variable<String>(name),
        Variable<String>(imageUrl),
        Variable<bool>(requireColons),
        Variable<bool>(available),
        Variable<int>(id),
      ],
      updates: {emoji},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteEmoji(int id) {
    return customUpdate(
      'DELETE FROM emoji WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {emoji},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> softDeleteEmoji(int id) {
    return customUpdate(
      'UPDATE emoji SET is_deleted = TRUE WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {emoji},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<BanData>> createBan(
    int serverId,
    int userId,
    int moderatorId,
    String? reason,
    int? expiresAt,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO ban (server_id, user_id, moderator_id, reason, expires_at) VALUES (?1, ?2, ?3, ?4, ?5) RETURNING *',
      variables: [
        Variable<int>(serverId),
        Variable<int>(userId),
        Variable<int>(moderatorId),
        Variable<String>(reason),
        Variable<int>(expiresAt),
      ],
      updates: {ban},
    ).then((rows) => Future.wait(rows.map(ban.mapFromRow)));
  }

  Selectable<BanData> getAllBans() {
    return customSelect(
      'SELECT * FROM ban WHERE is_deleted = FALSE',
      variables: [],
      readsFrom: {ban},
    ).asyncMap(ban.mapFromRow);
  }

  Selectable<BanData> getBansByServerId(int serverId) {
    return customSelect(
      'SELECT * FROM ban WHERE server_id = ?1 AND is_deleted = FALSE',
      variables: [Variable<int>(serverId)],
      readsFrom: {ban},
    ).asyncMap(ban.mapFromRow);
  }

  Selectable<BanData> getBansByUserId(int userId) {
    return customSelect(
      'SELECT * FROM ban WHERE user_id = ?1 AND is_deleted = FALSE',
      variables: [Variable<int>(userId)],
      readsFrom: {ban},
    ).asyncMap(ban.mapFromRow);
  }

  Selectable<BanData> getBanByServerAndUser(int serverId, int userId) {
    return customSelect(
      'SELECT * FROM ban WHERE server_id = ?1 AND user_id = ?2 AND is_deleted = FALSE',
      variables: [Variable<int>(serverId), Variable<int>(userId)],
      readsFrom: {ban},
    ).asyncMap(ban.mapFromRow);
  }

  Future<int> deleteBan(int id) {
    return customUpdate(
      'DELETE FROM ban WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {ban},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> softDeleteBan(int id) {
    return customUpdate(
      'UPDATE ban SET is_deleted = TRUE WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {ban},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<InviteData>> createInvite(
    String code,
    int serverId,
    int? channelId,
    int inviterId,
    int? maxUses,
    int? uses,
    int? maxAge,
    int? temporary,
    int? expiresAt,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO invite (code, server_id, channel_id, inviter_id, max_uses, uses, max_age, "temporary", expires_at) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9) RETURNING *',
      variables: [
        Variable<String>(code),
        Variable<int>(serverId),
        Variable<int>(channelId),
        Variable<int>(inviterId),
        Variable<int>(maxUses),
        Variable<int>(uses),
        Variable<int>(maxAge),
        Variable<int>(temporary),
        Variable<int>(expiresAt),
      ],
      updates: {invite},
    ).then((rows) => Future.wait(rows.map(invite.mapFromRow)));
  }

  Selectable<InviteData> getAllInvites() {
    return customSelect(
      'SELECT * FROM invite WHERE is_deleted = 0',
      variables: [],
      readsFrom: {invite},
    ).asyncMap(invite.mapFromRow);
  }

  Selectable<InviteData> getInviteByCode(String code) {
    return customSelect(
      'SELECT * FROM invite WHERE code = ?1 AND is_deleted = 0',
      variables: [Variable<String>(code)],
      readsFrom: {invite},
    ).asyncMap(invite.mapFromRow);
  }

  Selectable<InviteData> getInvitesByServerId(int serverId) {
    return customSelect(
      'SELECT * FROM invite WHERE server_id = ?1 AND is_deleted = 0',
      variables: [Variable<int>(serverId)],
      readsFrom: {invite},
    ).asyncMap(invite.mapFromRow);
  }

  Selectable<InviteData> getInvitesByInviterId(int inviterId) {
    return customSelect(
      'SELECT * FROM invite WHERE inviter_id = ?1 AND is_deleted = 0',
      variables: [Variable<int>(inviterId)],
      readsFrom: {invite},
    ).asyncMap(invite.mapFromRow);
  }

  Future<int> updateInviteUses(int? uses, int id) {
    return customUpdate(
      'UPDATE invite SET uses = ?1 WHERE id = ?2',
      variables: [Variable<int>(uses), Variable<int>(id)],
      updates: {invite},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteInvite(int id) {
    return customUpdate(
      'DELETE FROM invite WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {invite},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> softDeleteInvite(int id) {
    return customUpdate(
      'UPDATE invite SET is_deleted = 1 WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {invite},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<DmParticipantData>> createDmParticipant(
    int dmChannelId,
    int userId,
    String? lastReadMessageId,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO dm_participant (dm_channel_id, user_id, last_read_message_id) VALUES (?1, ?2, ?3) RETURNING *',
      variables: [
        Variable<int>(dmChannelId),
        Variable<int>(userId),
        Variable<String>(lastReadMessageId),
      ],
      updates: {dmParticipant},
    ).then((rows) => Future.wait(rows.map(dmParticipant.mapFromRow)));
  }

  Selectable<DmParticipantData> getAllDmParticipants() {
    return customSelect(
      'SELECT * FROM dm_participant',
      variables: [],
      readsFrom: {dmParticipant},
    ).asyncMap(dmParticipant.mapFromRow);
  }

  Selectable<DmParticipantData> getDmParticipantsByChannelId(int dmChannelId) {
    return customSelect(
      'SELECT * FROM dm_participant WHERE dm_channel_id = ?1',
      variables: [Variable<int>(dmChannelId)],
      readsFrom: {dmParticipant},
    ).asyncMap(dmParticipant.mapFromRow);
  }

  Selectable<DmParticipantData> getDmParticipantsByUserId(int userId) {
    return customSelect(
      'SELECT * FROM dm_participant WHERE user_id = ?1',
      variables: [Variable<int>(userId)],
      readsFrom: {dmParticipant},
    ).asyncMap(dmParticipant.mapFromRow);
  }

  Future<int> updateDmParticipant(String? lastReadMessageId, int id) {
    return customUpdate(
      'UPDATE dm_participant SET last_read_message_id = ?1, updated_at = strftime(\'%s\', \'now\') WHERE id = ?2',
      variables: [Variable<String>(lastReadMessageId), Variable<int>(id)],
      updates: {dmParticipant},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteDmParticipant(int id) {
    return customUpdate(
      'DELETE FROM dm_participant WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {dmParticipant},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<DmChannelData>> createDmChannel(
    String? name,
    String? icon,
    int? ownerId,
    bool? isGroup,
    String? lastMessageId,
    int? lastMessageAt,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO dm_channel (name, icon, owner_id, is_group, last_message_id, last_message_at) VALUES (?1, ?2, ?3, ?4, ?5, ?6) RETURNING *',
      variables: [
        Variable<String>(name),
        Variable<String>(icon),
        Variable<int>(ownerId),
        Variable<bool>(isGroup),
        Variable<String>(lastMessageId),
        Variable<int>(lastMessageAt),
      ],
      updates: {dmChannel},
    ).then((rows) => Future.wait(rows.map(dmChannel.mapFromRow)));
  }

  Selectable<DmChannelData> getAllDmChannels() {
    return customSelect(
      'SELECT * FROM dm_channel WHERE is_deleted = FALSE ORDER BY last_message_at DESC',
      variables: [],
      readsFrom: {dmChannel},
    ).asyncMap(dmChannel.mapFromRow);
  }

  Selectable<DmChannelData> getDmChannelById(int id) {
    return customSelect(
      'SELECT * FROM dm_channel WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {dmChannel},
    ).asyncMap(dmChannel.mapFromRow);
  }

  Selectable<DmChannelData> getDmChannelsByOwnerId(int? ownerId) {
    return customSelect(
      'SELECT * FROM dm_channel WHERE owner_id = ?1 AND is_deleted = FALSE ORDER BY last_message_at DESC',
      variables: [Variable<int>(ownerId)],
      readsFrom: {dmChannel},
    ).asyncMap(dmChannel.mapFromRow);
  }

  Future<int> updateDmChannel(
    String? name,
    String? icon,
    String? lastMessageId,
    int? lastMessageAt,
    int id,
  ) {
    return customUpdate(
      'UPDATE dm_channel SET name = ?1, icon = ?2, last_message_id = ?3, last_message_at = ?4 WHERE id = ?5',
      variables: [
        Variable<String>(name),
        Variable<String>(icon),
        Variable<String>(lastMessageId),
        Variable<int>(lastMessageAt),
        Variable<int>(id),
      ],
      updates: {dmChannel},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteDmChannel(int id) {
    return customUpdate(
      'DELETE FROM dm_channel WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {dmChannel},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> softDeleteDmChannel(int id) {
    return customUpdate(
      'UPDATE dm_channel SET is_deleted = TRUE WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {dmChannel},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<MessageMentionData>> createMessageMention(
    String messageId,
    int? userId,
    int? roleId,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO message_mention (message_id, user_id, role_id) VALUES (?1, ?2, ?3) RETURNING *',
      variables: [
        Variable<String>(messageId),
        Variable<int>(userId),
        Variable<int>(roleId),
      ],
      updates: {messageMention},
    ).then((rows) => Future.wait(rows.map(messageMention.mapFromRow)));
  }

  Selectable<MessageMentionData> getAllMessageMentions() {
    return customSelect(
      'SELECT * FROM message_mention',
      variables: [],
      readsFrom: {messageMention},
    ).asyncMap(messageMention.mapFromRow);
  }

  Selectable<MessageMentionData> getMessageMentionsByMessageId(
    String messageId,
  ) {
    return customSelect(
      'SELECT * FROM message_mention WHERE message_id = ?1',
      variables: [Variable<String>(messageId)],
      readsFrom: {messageMention},
    ).asyncMap(messageMention.mapFromRow);
  }

  Selectable<MessageMentionData> getMessageMentionsByUserId(int? userId) {
    return customSelect(
      'SELECT * FROM message_mention WHERE user_id = ?1',
      variables: [Variable<int>(userId)],
      readsFrom: {messageMention},
    ).asyncMap(messageMention.mapFromRow);
  }

  Selectable<MessageMentionData> getMessageMentionsByRoleId(int? roleId) {
    return customSelect(
      'SELECT * FROM message_mention WHERE role_id = ?1',
      variables: [Variable<int>(roleId)],
      readsFrom: {messageMention},
    ).asyncMap(messageMention.mapFromRow);
  }

  Future<int> deleteMessageMention(int id) {
    return customUpdate(
      'DELETE FROM message_mention WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {messageMention},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<MessageReactionData>> createMessageReaction(
    String messageId,
    int userId,
    String emoji,
    String? emojiId,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO message_reaction (message_id, user_id, emoji, emoji_id) VALUES (?1, ?2, ?3, ?4) RETURNING *',
      variables: [
        Variable<String>(messageId),
        Variable<int>(userId),
        Variable<String>(emoji),
        Variable<String>(emojiId),
      ],
      updates: {messageReaction},
    ).then((rows) => Future.wait(rows.map(messageReaction.mapFromRow)));
  }

  Selectable<MessageReactionData> getAllMessageReactions() {
    return customSelect(
      'SELECT * FROM message_reaction',
      variables: [],
      readsFrom: {messageReaction},
    ).asyncMap(messageReaction.mapFromRow);
  }

  Selectable<MessageReactionData> getMessageReactionsByMessageId(
    String messageId,
  ) {
    return customSelect(
      'SELECT * FROM message_reaction WHERE message_id = ?1',
      variables: [Variable<String>(messageId)],
      readsFrom: {messageReaction},
    ).asyncMap(messageReaction.mapFromRow);
  }

  Selectable<MessageReactionData> getMessageReactionsByUserId(int userId) {
    return customSelect(
      'SELECT * FROM message_reaction WHERE user_id = ?1',
      variables: [Variable<int>(userId)],
      readsFrom: {messageReaction},
    ).asyncMap(messageReaction.mapFromRow);
  }

  Future<int> deleteMessageReaction(int id) {
    return customUpdate(
      'DELETE FROM message_reaction WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {messageReaction},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteMessageReactionByUserAndEmoji(
    String messageId,
    int userId,
    String emoji,
  ) {
    return customUpdate(
      'DELETE FROM message_reaction WHERE message_id = ?1 AND user_id = ?2 AND emoji = ?3',
      variables: [
        Variable<String>(messageId),
        Variable<int>(userId),
        Variable<String>(emoji),
      ],
      updates: {messageReaction},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<MessageAttachmentData>> createMessageAttachment(
    String messageId,
    String fileUrl,
    String fileName,
    String fileType,
    int fileSize,
    int? width,
    int? height,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO message_attachment (message_id, file_url, file_name, file_type, file_size, width, height) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7) RETURNING *',
      variables: [
        Variable<String>(messageId),
        Variable<String>(fileUrl),
        Variable<String>(fileName),
        Variable<String>(fileType),
        Variable<int>(fileSize),
        Variable<int>(width),
        Variable<int>(height),
      ],
      updates: {messageAttachment},
    ).then((rows) => Future.wait(rows.map(messageAttachment.mapFromRow)));
  }

  Selectable<MessageAttachmentData> getAllMessageAttachments() {
    return customSelect(
      'SELECT * FROM message_attachment WHERE is_deleted = FALSE',
      variables: [],
      readsFrom: {messageAttachment},
    ).asyncMap(messageAttachment.mapFromRow);
  }

  Selectable<MessageAttachmentData> getMessageAttachmentsByMessageId(
    String messageId,
  ) {
    return customSelect(
      'SELECT * FROM message_attachment WHERE message_id = ?1 AND is_deleted = FALSE',
      variables: [Variable<String>(messageId)],
      readsFrom: {messageAttachment},
    ).asyncMap(messageAttachment.mapFromRow);
  }

  Selectable<MessageAttachmentData> getMessageAttachmentById(int id) {
    return customSelect(
      'SELECT * FROM message_attachment WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {messageAttachment},
    ).asyncMap(messageAttachment.mapFromRow);
  }

  Future<int> deleteMessageAttachment(int id) {
    return customUpdate(
      'DELETE FROM message_attachment WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {messageAttachment},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> softDeleteMessageAttachment(int id) {
    return customUpdate(
      'UPDATE message_attachment SET is_deleted = TRUE WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {messageAttachment},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<ChannelPermissionData>> createChannelPermission(
    int channelId,
    int? roleId,
    int? userId,
    int? allowPermissions,
    int? denyPermissions,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO channel_permission (channel_id, role_id, user_id, allow_permissions, deny_permissions) VALUES (?1, ?2, ?3, ?4, ?5) RETURNING *',
      variables: [
        Variable<int>(channelId),
        Variable<int>(roleId),
        Variable<int>(userId),
        Variable<int>(allowPermissions),
        Variable<int>(denyPermissions),
      ],
      updates: {channelPermission},
    ).then((rows) => Future.wait(rows.map(channelPermission.mapFromRow)));
  }

  Selectable<ChannelPermissionData> getAllChannelPermissions() {
    return customSelect(
      'SELECT * FROM channel_permission',
      variables: [],
      readsFrom: {channelPermission},
    ).asyncMap(channelPermission.mapFromRow);
  }

  Selectable<ChannelPermissionData> getChannelPermissionsByChannelId(
    int channelId,
  ) {
    return customSelect(
      'SELECT * FROM channel_permission WHERE channel_id = ?1',
      variables: [Variable<int>(channelId)],
      readsFrom: {channelPermission},
    ).asyncMap(channelPermission.mapFromRow);
  }

  Selectable<ChannelPermissionData> getChannelPermissionsByRoleId(int? roleId) {
    return customSelect(
      'SELECT * FROM channel_permission WHERE role_id = ?1',
      variables: [Variable<int>(roleId)],
      readsFrom: {channelPermission},
    ).asyncMap(channelPermission.mapFromRow);
  }

  Selectable<ChannelPermissionData> getChannelPermissionsByUserId(int? userId) {
    return customSelect(
      'SELECT * FROM channel_permission WHERE user_id = ?1',
      variables: [Variable<int>(userId)],
      readsFrom: {channelPermission},
    ).asyncMap(channelPermission.mapFromRow);
  }

  Future<int> updateChannelPermission(
    int? allowPermissions,
    int? denyPermissions,
    int id,
  ) {
    return customUpdate(
      'UPDATE channel_permission SET allow_permissions = ?1, deny_permissions = ?2, updated_at = strftime(\'%s\', \'now\') WHERE id = ?3',
      variables: [
        Variable<int>(allowPermissions),
        Variable<int>(denyPermissions),
        Variable<int>(id),
      ],
      updates: {channelPermission},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteChannelPermission(int id) {
    return customUpdate(
      'DELETE FROM channel_permission WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {channelPermission},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<MemberRoleData>> createMemberRole(int memberId, int roleId) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO member_role (member_id, role_id) VALUES (?1, ?2) RETURNING *',
      variables: [Variable<int>(memberId), Variable<int>(roleId)],
      updates: {memberRole},
    ).then((rows) => Future.wait(rows.map(memberRole.mapFromRow)));
  }

  Selectable<MemberRoleData> getAllMemberRoles() {
    return customSelect(
      'SELECT * FROM member_role',
      variables: [],
      readsFrom: {memberRole},
    ).asyncMap(memberRole.mapFromRow);
  }

  Selectable<MemberRoleData> getMemberRolesByMemberId(int memberId) {
    return customSelect(
      'SELECT * FROM member_role WHERE member_id = ?1',
      variables: [Variable<int>(memberId)],
      readsFrom: {memberRole},
    ).asyncMap(memberRole.mapFromRow);
  }

  Selectable<MemberRoleData> getMemberRolesByRoleId(int roleId) {
    return customSelect(
      'SELECT * FROM member_role WHERE role_id = ?1',
      variables: [Variable<int>(roleId)],
      readsFrom: {memberRole},
    ).asyncMap(memberRole.mapFromRow);
  }

  Future<int> deleteMemberRole(int id) {
    return customUpdate(
      'DELETE FROM member_role WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {memberRole},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteMemberRoleByMemberAndRole(int memberId, int roleId) {
    return customUpdate(
      'DELETE FROM member_role WHERE member_id = ?1 AND role_id = ?2',
      variables: [Variable<int>(memberId), Variable<int>(roleId)],
      updates: {memberRole},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<ServerMemberData>> createServerMember(
    int serverId,
    int userId,
    String? nickname,
    bool? isMuted,
    bool? isDeafened,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO server_member (server_id, user_id, nickname, is_muted, is_deafened) VALUES (?1, ?2, ?3, ?4, ?5) RETURNING *',
      variables: [
        Variable<int>(serverId),
        Variable<int>(userId),
        Variable<String>(nickname),
        Variable<bool>(isMuted),
        Variable<bool>(isDeafened),
      ],
      updates: {serverMember},
    ).then((rows) => Future.wait(rows.map(serverMember.mapFromRow)));
  }

  Selectable<ServerMemberData> getAllServerMembers() {
    return customSelect(
      'SELECT * FROM server_member',
      variables: [],
      readsFrom: {serverMember},
    ).asyncMap(serverMember.mapFromRow);
  }

  Selectable<ServerMemberData> getServerMembersByServerId(int serverId) {
    return customSelect(
      'SELECT * FROM server_member WHERE server_id = ?1',
      variables: [Variable<int>(serverId)],
      readsFrom: {serverMember},
    ).asyncMap(serverMember.mapFromRow);
  }

  Selectable<ServerMemberData> getServerMemberById(int id) {
    return customSelect(
      'SELECT * FROM server_member WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {serverMember},
    ).asyncMap(serverMember.mapFromRow);
  }

  Selectable<ServerMemberData> getServerMemberByUserAndServer(
    int serverId,
    int userId,
  ) {
    return customSelect(
      'SELECT * FROM server_member WHERE server_id = ?1 AND user_id = ?2',
      variables: [Variable<int>(serverId), Variable<int>(userId)],
      readsFrom: {serverMember},
    ).asyncMap(serverMember.mapFromRow);
  }

  Future<int> updateServerMember(
    String? nickname,
    bool? isMuted,
    bool? isDeafened,
    int id,
  ) {
    return customUpdate(
      'UPDATE server_member SET nickname = ?1, is_muted = ?2, is_deafened = ?3, updated_at = strftime(\'%s\', \'now\') WHERE id = ?4',
      variables: [
        Variable<String>(nickname),
        Variable<bool>(isMuted),
        Variable<bool>(isDeafened),
        Variable<int>(id),
      ],
      updates: {serverMember},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteServerMember(int id) {
    return customUpdate(
      'DELETE FROM server_member WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {serverMember},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteServerMemberByUserAndServer(int serverId, int userId) {
    return customUpdate(
      'DELETE FROM server_member WHERE server_id = ?1 AND user_id = ?2',
      variables: [Variable<int>(serverId), Variable<int>(userId)],
      updates: {serverMember},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<ServerData>> createServer(
    int id,
    String name,
    String? icon,
    String? banner,
    String? description,
    int ownerId,
    String? region,
    int? memberCount,
    bool? isVerified,
    String? vanityUrl,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO server (id, name, icon, banner, description, owner_id, region, member_count, is_verified, vanity_url) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10) RETURNING *',
      variables: [
        Variable<int>(id),
        Variable<String>(name),
        Variable<String>(icon),
        Variable<String>(banner),
        Variable<String>(description),
        Variable<int>(ownerId),
        Variable<String>(region),
        Variable<int>(memberCount),
        Variable<bool>(isVerified),
        Variable<String>(vanityUrl),
      ],
      updates: {server},
    ).then((rows) => Future.wait(rows.map(server.mapFromRow)));
  }

  Selectable<ServerData> getAllServers() {
    return customSelect(
      'SELECT * FROM server WHERE is_deleted = FALSE',
      variables: [],
      readsFrom: {server},
    ).asyncMap(server.mapFromRow);
  }

  Selectable<ServerData> getServerById(int id) {
    return customSelect(
      'SELECT * FROM server WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {server},
    ).asyncMap(server.mapFromRow);
  }

  Selectable<ServerData> getServerByOwnerId(int ownerId) {
    return customSelect(
      'SELECT * FROM server WHERE owner_id = ?1 AND is_deleted = FALSE',
      variables: [Variable<int>(ownerId)],
      readsFrom: {server},
    ).asyncMap(server.mapFromRow);
  }

  Future<int> updateServer(
    String name,
    String? icon,
    String? banner,
    String? description,
    String? region,
    String? vanityUrl,
    int id,
  ) {
    return customUpdate(
      'UPDATE server SET name = ?1, icon = ?2, banner = ?3, description = ?4, region = ?5, vanity_url = ?6, updated_at = strftime(\'%s\', \'now\') WHERE id = ?7',
      variables: [
        Variable<String>(name),
        Variable<String>(icon),
        Variable<String>(banner),
        Variable<String>(description),
        Variable<String>(region),
        Variable<String>(vanityUrl),
        Variable<int>(id),
      ],
      updates: {server},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateServerMemberCount(int? memberCount, int id) {
    return customUpdate(
      'UPDATE server SET member_count = ?1, updated_at = strftime(\'%s\', \'now\') WHERE id = ?2',
      variables: [Variable<int>(memberCount), Variable<int>(id)],
      updates: {server},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteServer(int id) {
    return customUpdate(
      'DELETE FROM server WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {server},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> softDeleteServer(int id) {
    return customUpdate(
      'UPDATE server SET is_deleted = TRUE, updated_at = strftime(\'%s\', \'now\') WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {server},
      updateKind: UpdateKind.update,
    );
  }

  Selectable<CounterData> getAllCounters() {
    return customSelect(
      'SELECT * FROM counter WHERE id = 1 LIMIT 1',
      variables: [],
      readsFrom: {counter},
    ).asyncMap(counter.mapFromRow);
  }

  Future<int> resetCounter() {
    return customUpdate(
      'UPDATE counter SET value = 0 WHERE id = 1',
      variables: [],
      updates: {counter},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> incrementCounter() {
    return customUpdate(
      'UPDATE counter SET value = value + 1 WHERE id = 1',
      variables: [],
      updates: {counter},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> decrementCounter() {
    return customUpdate(
      'UPDATE counter SET value = value - 1 WHERE id = 1',
      variables: [],
      updates: {counter},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<CounterData>> createCounter(int? value) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO counter (value) VALUES (?1) RETURNING *',
      variables: [Variable<int>(value)],
      updates: {counter},
    ).then((rows) => Future.wait(rows.map(counter.mapFromRow)));
  }

  Future<int> updateCounter(int? value, int? id) {
    return customUpdate(
      'UPDATE counter SET value = ?1 WHERE id = ?2',
      variables: [Variable<int>(value), Variable<int>(id)],
      updates: {counter},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteCounter(int? id) {
    return customUpdate(
      'DELETE FROM counter WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {counter},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<SyncData>> createSync(
    String name,
    double lastSync,
    bool isSyned,
    String status,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO sync (name, last_sync, isSyned, status) VALUES (?1, ?2, ?3, ?4) RETURNING *',
      variables: [
        Variable<String>(name),
        Variable<double>(lastSync),
        Variable<bool>(isSyned),
        Variable<String>(status),
      ],
      updates: {sync},
    ).then((rows) => Future.wait(rows.map(sync.mapFromRow)));
  }

  Selectable<SyncData> getAllSyncs() {
    return customSelect(
      'SELECT * FROM sync',
      variables: [],
      readsFrom: {sync},
    ).asyncMap(sync.mapFromRow);
  }

  Selectable<SyncData> getSyncById(int id) {
    return customSelect(
      'SELECT * FROM sync WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {sync},
    ).asyncMap(sync.mapFromRow);
  }

  Future<int> updateSync(
    String name,
    double lastSync,
    bool isSyned,
    String status,
    int id,
  ) {
    return customUpdate(
      'UPDATE sync SET name = ?1, last_sync = ?2, isSyned = ?3, status = ?4 WHERE id = ?5',
      variables: [
        Variable<String>(name),
        Variable<double>(lastSync),
        Variable<bool>(isSyned),
        Variable<String>(status),
        Variable<int>(id),
      ],
      updates: {sync},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteSync(int id) {
    return customUpdate(
      'DELETE FROM sync WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {sync},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<TextGroupData> getTextGroupsAll() {
    return customSelect(
      'SELECT * FROM text_group',
      variables: [],
      readsFrom: {textGroup},
    ).asyncMap(textGroup.mapFromRow);
  }

  Selectable<TextGroupData> getTextGroupById(int id) {
    return customSelect(
      'SELECT * FROM text_group WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {textGroup},
    ).asyncMap(textGroup.mapFromRow);
  }

  Selectable<TextGroupData> getTextGroupByChannelId(String channelId) {
    return customSelect(
      'SELECT * FROM text_group WHERE channel_id = ?1',
      variables: [Variable<String>(channelId)],
      readsFrom: {textGroup},
    ).asyncMap(textGroup.mapFromRow);
  }

  Future<int> deleteTextGroupById(int id) {
    return customUpdate(
      'DELETE FROM text_group WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {textGroup},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteTextGroupByChannelId(String channelId) {
    return customUpdate(
      'DELETE FROM text_group WHERE channel_id = ?1',
      variables: [Variable<String>(channelId)],
      updates: {textGroup},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteTextGroupAll() {
    return customUpdate(
      'DELETE FROM text_group',
      variables: [],
      updates: {textGroup},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<TextGroupData>> createTextGroup(String channelId, String topic) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO text_group (channel_id, topic) VALUES (?1, ?2) RETURNING *',
      variables: [Variable<String>(channelId), Variable<String>(topic)],
      updates: {textGroup},
    ).then((rows) => Future.wait(rows.map(textGroup.mapFromRow)));
  }

  Future<int> updateTextGroup(String channelId, String topic, int id) {
    return customUpdate(
      'UPDATE text_group SET channel_id = ?1, topic = ?2 WHERE id = ?3',
      variables: [
        Variable<String>(channelId),
        Variable<String>(topic),
        Variable<int>(id),
      ],
      updates: {textGroup},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<RoleData>> createRole(
    int id,
    int? serverId,
    String name,
    String? color,
    bool? hoist,
    int? position,
    int? permissions,
    bool? mentionable,
    String? icon,
    String? description,
    bool? isDefault,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO role (id, server_id, name, color, hoist, position, permissions, mentionable, icon, description, is_default) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11) RETURNING *',
      variables: [
        Variable<int>(id),
        Variable<int>(serverId),
        Variable<String>(name),
        Variable<String>(color),
        Variable<bool>(hoist),
        Variable<int>(position),
        Variable<int>(permissions),
        Variable<bool>(mentionable),
        Variable<String>(icon),
        Variable<String>(description),
        Variable<bool>(isDefault),
      ],
      updates: {role},
    ).then((rows) => Future.wait(rows.map(role.mapFromRow)));
  }

  Selectable<RoleData> getAllRoles() {
    return customSelect(
      'SELECT * FROM role WHERE is_deleted = FALSE ORDER BY position',
      variables: [],
      readsFrom: {role},
    ).asyncMap(role.mapFromRow);
  }

  Selectable<RoleData> getRoleById(int id) {
    return customSelect(
      'SELECT * FROM role WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {role},
    ).asyncMap(role.mapFromRow);
  }

  Selectable<RoleData> getRolesByServerId(int? serverId) {
    return customSelect(
      'SELECT * FROM role WHERE server_id = ?1 AND is_deleted = FALSE ORDER BY position',
      variables: [Variable<int>(serverId)],
      readsFrom: {role},
    ).asyncMap(role.mapFromRow);
  }

  Future<int> updateRole(
    String name,
    String? color,
    bool? hoist,
    int? position,
    int? permissions,
    bool? mentionable,
    String? icon,
    String? description,
    int id,
  ) {
    return customUpdate(
      'UPDATE role SET name = ?1, color = ?2, hoist = ?3, position = ?4, permissions = ?5, mentionable = ?6, icon = ?7, description = ?8, updated_at = strftime(\'%s\', \'now\') WHERE id = ?9',
      variables: [
        Variable<String>(name),
        Variable<String>(color),
        Variable<bool>(hoist),
        Variable<int>(position),
        Variable<int>(permissions),
        Variable<bool>(mentionable),
        Variable<String>(icon),
        Variable<String>(description),
        Variable<int>(id),
      ],
      updates: {role},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteRole(int id) {
    return customUpdate(
      'DELETE FROM role WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {role},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<PermissionData>> createPermission(
    String name,
    String? description,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO permission (name, description) VALUES (?1, ?2) RETURNING *',
      variables: [Variable<String>(name), Variable<String>(description)],
      updates: {permission},
    ).then((rows) => Future.wait(rows.map(permission.mapFromRow)));
  }

  Selectable<PermissionData> getAllPermissions() {
    return customSelect(
      'SELECT * FROM permission',
      variables: [],
      readsFrom: {permission},
    ).asyncMap(permission.mapFromRow);
  }

  Selectable<PermissionData> getPermissionById(int id) {
    return customSelect(
      'SELECT * FROM permission WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {permission},
    ).asyncMap(permission.mapFromRow);
  }

  Future<int> updatePermission(String name, String? description, int id) {
    return customUpdate(
      'UPDATE permission SET name = ?1, description = ?2, updated_at = strftime(\'%s\', \'now\') WHERE id = ?3',
      variables: [
        Variable<String>(name),
        Variable<String>(description),
        Variable<int>(id),
      ],
      updates: {permission},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deletePermission(int id) {
    return customUpdate(
      'DELETE FROM permission WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {permission},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<ChannelMemberData>> createChannelMember(
    int channelId,
    int userId,
    String role,
    int joinedAt,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO channel_member (channel_id, user_id, role, joined_at) VALUES (?1, ?2, ?3, ?4) RETURNING *',
      variables: [
        Variable<int>(channelId),
        Variable<int>(userId),
        Variable<String>(role),
        Variable<int>(joinedAt),
      ],
      updates: {channelMember},
    ).then((rows) => Future.wait(rows.map(channelMember.mapFromRow)));
  }

  Selectable<ChannelMemberData> getChannelMembersAll() {
    return customSelect(
      'SELECT * FROM channel_member',
      variables: [],
      readsFrom: {channelMember},
    ).asyncMap(channelMember.mapFromRow);
  }

  Selectable<ChannelMemberData> getChannelMembersById(int id) {
    return customSelect(
      'SELECT * FROM channel_member WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {channelMember},
    ).asyncMap(channelMember.mapFromRow);
  }

  Future<int> deleteChannelMemberById(int id) {
    return customUpdate(
      'DELETE FROM channel_member WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {channelMember},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteChannelMemberAll() {
    return customUpdate(
      'DELETE FROM channel_member',
      variables: [],
      updates: {channelMember},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> updateChannelMemberRole(String role, int id) {
    return customUpdate(
      'UPDATE channel_member SET role = ?1 WHERE id = ?2',
      variables: [Variable<String>(role), Variable<int>(id)],
      updates: {channelMember},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<VoiceChatData>> createVoiceChat(
    int voiceChannelId,
    int userId,
    String chat,
    int? replayToMessageId,
    int joinedAt,
    double? leftAt,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO voice_chat (voice_channel_id, user_id, chat, replay_to_message_id, joined_at, left_at) VALUES (?1, ?2, ?3, ?4, ?5, ?6) RETURNING *',
      variables: [
        Variable<int>(voiceChannelId),
        Variable<int>(userId),
        Variable<String>(chat),
        Variable<int>(replayToMessageId),
        Variable<int>(joinedAt),
        Variable<double>(leftAt),
      ],
      updates: {voiceChat},
    ).then((rows) => Future.wait(rows.map(voiceChat.mapFromRow)));
  }

  Selectable<VoiceChatData> getAllVoiceChats() {
    return customSelect(
      'SELECT * FROM voice_chat',
      variables: [],
      readsFrom: {voiceChat},
    ).asyncMap(voiceChat.mapFromRow);
  }

  Selectable<VoiceChatData> getVoiceChatById(int id) {
    return customSelect(
      'SELECT * FROM voice_chat WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {voiceChat},
    ).asyncMap(voiceChat.mapFromRow);
  }

  Future<int> updateVoiceChat(String chat, double? leftAt, int id) {
    return customUpdate(
      'UPDATE voice_chat SET chat = ?1, left_at = ?2 WHERE id = ?3',
      variables: [
        Variable<String>(chat),
        Variable<double>(leftAt),
        Variable<int>(id),
      ],
      updates: {voiceChat},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteVoiceChat(int id) {
    return customUpdate(
      'DELETE FROM voice_chat WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {voiceChat},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<TextMessageData>> createTextMessage(
    int textChannelId,
    int senderId,
    int? replyToMessageId,
    String content,
    int sentAt,
    bool isEdited,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO text_message (text_channel_id, sender_id, reply_to_message_id, content, sent_at, isEdited) VALUES (?1, ?2, ?3, ?4, ?5, ?6) RETURNING *',
      variables: [
        Variable<int>(textChannelId),
        Variable<int>(senderId),
        Variable<int>(replyToMessageId),
        Variable<String>(content),
        Variable<int>(sentAt),
        Variable<bool>(isEdited),
      ],
      updates: {textMessage},
    ).then((rows) => Future.wait(rows.map(textMessage.mapFromRow)));
  }

  Future<int> updateTextMessage(String content, bool isEdited, int id) {
    return customUpdate(
      'UPDATE text_message SET content = ?1, isEdited = ?2 WHERE id = ?3',
      variables: [
        Variable<String>(content),
        Variable<bool>(isEdited),
        Variable<int>(id),
      ],
      updates: {textMessage},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteTextMessage(int id) {
    return customUpdate(
      'DELETE FROM text_message WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {textMessage},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<TextMessageData> getAllTextMessages() {
    return customSelect(
      'SELECT * FROM text_message',
      variables: [],
      readsFrom: {textMessage},
    ).asyncMap(textMessage.mapFromRow);
  }

  Selectable<TextMessageData> getTextMessageById(int id) {
    return customSelect(
      'SELECT * FROM text_message WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {textMessage},
    ).asyncMap(textMessage.mapFromRow);
  }

  Future<List<VoiceChannelData>> createVoiceChannel(
    int channelId,
    bool isActive,
    double? startedAt,
    double? endedAt,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO voice_channel (channel_id, isActive, started_at, ended_at) VALUES (?1, ?2, ?3, ?4) RETURNING *',
      variables: [
        Variable<int>(channelId),
        Variable<bool>(isActive),
        Variable<double>(startedAt),
        Variable<double>(endedAt),
      ],
      updates: {voiceChannel},
    ).then((rows) => Future.wait(rows.map(voiceChannel.mapFromRow)));
  }

  Future<int> updateVoiceChannel(
    bool isActive,
    double? startedAt,
    double? endedAt,
    int id,
  ) {
    return customUpdate(
      'UPDATE voice_channel SET isActive = ?1, started_at = ?2, ended_at = ?3 WHERE id = ?4',
      variables: [
        Variable<bool>(isActive),
        Variable<double>(startedAt),
        Variable<double>(endedAt),
        Variable<int>(id),
      ],
      updates: {voiceChannel},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteVoiceChannel(int id) {
    return customUpdate(
      'DELETE FROM voice_channel WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {voiceChannel},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<VoiceChannelData> getAllVoiceChannels() {
    return customSelect(
      'SELECT * FROM voice_channel',
      variables: [],
      readsFrom: {voiceChannel},
    ).asyncMap(voiceChannel.mapFromRow);
  }

  Selectable<VoiceChannelData> getVoiceChannelById(int id) {
    return customSelect(
      'SELECT * FROM voice_channel WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {voiceChannel},
    ).asyncMap(voiceChannel.mapFromRow);
  }

  Future<List<TextChannelData>> insertTextChannel(
    int? groupId,
    String? topic,
    bool isArchived,
    double? archivedAt,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO text_channel (group_id, topic, isArchived, archived_at) VALUES (?1, ?2, ?3, ?4) RETURNING *',
      variables: [
        Variable<int>(groupId),
        Variable<String>(topic),
        Variable<bool>(isArchived),
        Variable<double>(archivedAt),
      ],
      updates: {textChannel},
    ).then((rows) => Future.wait(rows.map(textChannel.mapFromRow)));
  }

  Selectable<TextChannelData> getTextChannelsAll() {
    return customSelect(
      'SELECT * FROM text_channel',
      variables: [],
      readsFrom: {textChannel},
    ).asyncMap(textChannel.mapFromRow);
  }

  Selectable<TextChannelData> getTextChannelById(int id) {
    return customSelect(
      'SELECT * FROM text_channel WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {textChannel},
    ).asyncMap(textChannel.mapFromRow);
  }

  Future<int> deleteTextChannelById(int id) {
    return customUpdate(
      'DELETE FROM text_channel WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {textChannel},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteTextChannelAll() {
    return customUpdate(
      'DELETE FROM text_channel',
      variables: [],
      updates: {textChannel},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> updateTextChannelArchiveStatus(
    bool isArchived,
    double? archivedAt,
    int id,
  ) {
    return customUpdate(
      'UPDATE text_channel SET isArchived = ?1, archived_at = ?2 WHERE id = ?3',
      variables: [
        Variable<bool>(isArchived),
        Variable<double>(archivedAt),
        Variable<int>(id),
      ],
      updates: {textChannel},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateTextChannelTopic(String? topic, int id) {
    return customUpdate(
      'UPDATE text_channel SET topic = ?1 WHERE id = ?2',
      variables: [Variable<String>(topic), Variable<int>(id)],
      updates: {textChannel},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateTextChannelById(
    int? groupId,
    String? topic,
    bool isArchived,
    double? archivedAt,
    int id,
  ) {
    return customUpdate(
      'UPDATE text_channel SET group_id = ?1, topic = ?2, isArchived = ?3, archived_at = ?4 WHERE id = ?5',
      variables: [
        Variable<int>(groupId),
        Variable<String>(topic),
        Variable<bool>(isArchived),
        Variable<double>(archivedAt),
        Variable<int>(id),
      ],
      updates: {textChannel},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<TextChannelData>> createTextChannel(
    int? groupId,
    String? topic,
    bool isArchived,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO text_channel (group_id, topic, isArchived) VALUES (?1, ?2, ?3) RETURNING *',
      variables: [
        Variable<int>(groupId),
        Variable<String>(topic),
        Variable<bool>(isArchived),
      ],
      updates: {textChannel},
    ).then((rows) => Future.wait(rows.map(textChannel.mapFromRow)));
  }

  Future<int> updateTextChannel(int? groupId, String? topic, int id) {
    return customUpdate(
      'UPDATE text_channel SET group_id = ?1, topic = ?2 WHERE id = ?3',
      variables: [
        Variable<int>(groupId),
        Variable<String>(topic),
        Variable<int>(id),
      ],
      updates: {textChannel},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<ChannelData>> createChannel(
    int? serverId,
    int? categoryId,
    String uniqueId,
    String name,
    String type,
    String? pic,
    int position,
    String? topic,
    String? description,
    bool? isNsfw,
    int? slowmodeDelay,
    int? userLimit,
    int? bitrate,
    bool? isPrivate,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO channel (server_id, category_id, unique_id, name, type, pic, position, topic, description, is_nsfw, slowmode_delay, user_limit, bitrate, is_private) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13, ?14) RETURNING *',
      variables: [
        Variable<int>(serverId),
        Variable<int>(categoryId),
        Variable<String>(uniqueId),
        Variable<String>(name),
        Variable<String>(type),
        Variable<String>(pic),
        Variable<int>(position),
        Variable<String>(topic),
        Variable<String>(description),
        Variable<bool>(isNsfw),
        Variable<int>(slowmodeDelay),
        Variable<int>(userLimit),
        Variable<int>(bitrate),
        Variable<bool>(isPrivate),
      ],
      updates: {channel},
    ).then((rows) => Future.wait(rows.map(channel.mapFromRow)));
  }

  Future<int> updateChannel(
    String name,
    String type,
    String? pic,
    int position,
    String? topic,
    String? description,
    int? groupId,
    bool? isNsfw,
    int? slowmodeDelay,
    String uniqueId,
  ) {
    return customUpdate(
      'UPDATE channel SET name = ?1, type = ?2, pic = ?3, position = ?4, topic = ?5, description = ?6, group_id = ?7, is_nsfw = ?8, slowmode_delay = ?9, updated_at = strftime(\'%s\', \'now\') WHERE unique_id = ?10',
      variables: [
        Variable<String>(name),
        Variable<String>(type),
        Variable<String>(pic),
        Variable<int>(position),
        Variable<String>(topic),
        Variable<String>(description),
        Variable<int>(groupId),
        Variable<bool>(isNsfw),
        Variable<int>(slowmodeDelay),
        Variable<String>(uniqueId),
      ],
      updates: {channel},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteChannelByUniqueid(String uniqueId) {
    return customUpdate(
      'DELETE FROM channel WHERE unique_id = ?1',
      variables: [Variable<String>(uniqueId)],
      updates: {channel},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteChannelById(int uniqueId) {
    return customUpdate(
      'DELETE FROM channel WHERE id = ?1',
      variables: [Variable<int>(uniqueId)],
      updates: {channel},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteChannelAll() {
    return customUpdate(
      'DELETE FROM channel',
      variables: [],
      updates: {channel},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> updateChannelPosition(int position, String uniqueId) {
    return customUpdate(
      'UPDATE channel SET position = ?1, updated_at = strftime(\'%s\', \'now\') WHERE unique_id = ?2',
      variables: [Variable<int>(position), Variable<String>(uniqueId)],
      updates: {channel},
      updateKind: UpdateKind.update,
    );
  }

  Selectable<ChannelData> getChannelByUniqueId(String uniqueId) {
    return customSelect(
      'SELECT * FROM channel WHERE unique_id = ?1',
      variables: [Variable<String>(uniqueId)],
      readsFrom: {channel},
    ).asyncMap(channel.mapFromRow);
  }

  Selectable<ChannelData> getChannelById(int id) {
    return customSelect(
      'SELECT * FROM channel WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {channel},
    ).asyncMap(channel.mapFromRow);
  }

  Selectable<ChannelData> getAllChannels() {
    return customSelect(
      'SELECT * FROM channel ORDER BY position ASC',
      variables: [],
      readsFrom: {channel},
    ).asyncMap(channel.mapFromRow);
  }

  Future<int> updateChannelData(
    String name,
    String? pic,
    String? description,
    int? groupId,
    int id,
  ) {
    return customUpdate(
      'UPDATE channel SET name = ?1, pic = ?2, description = ?3, group_id = ?4, updated_at = strftime(\'%s\', \'now\') WHERE id = ?5',
      variables: [
        Variable<String>(name),
        Variable<String>(pic),
        Variable<String>(description),
        Variable<int>(groupId),
        Variable<int>(id),
      ],
      updates: {channel},
      updateKind: UpdateKind.update,
    );
  }

  Future<List<FreindData>> createFriend(
    int? userId,
    int friendId,
    String status,
    String? aliasName,
    bool isAccepted,
    bool isBlocked,
    bool isFavorite,
    bool isRejected,
    bool isPending,
    bool? isDeleted,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO freind (user_id, friend_id, status, alias_name, is_accepted, is_blocked, is_favorite, is_rejected, is_pending, is_deleted) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10) RETURNING *',
      variables: [
        Variable<int>(userId),
        Variable<int>(friendId),
        Variable<String>(status),
        Variable<String>(aliasName),
        Variable<bool>(isAccepted),
        Variable<bool>(isBlocked),
        Variable<bool>(isFavorite),
        Variable<bool>(isRejected),
        Variable<bool>(isPending),
        Variable<bool>(isDeleted),
      ],
      updates: {freind},
    ).then((rows) => Future.wait(rows.map(freind.mapFromRow)));
  }

  Selectable<FreindData> getFriendsAll() {
    return customSelect(
      'SELECT * FROM freind',
      variables: [],
      readsFrom: {freind},
    ).asyncMap(freind.mapFromRow);
  }

  Selectable<GetFreindsByIdResult> getFreindsById(int id) {
    return customSelect(
      'SELECT * FROM freind AS f LEFT JOIN user AS u ON u.id = f.user_id WHERE f.id = ?1 AND u.is_main = FALSE',
      variables: [Variable<int>(id)],
      readsFrom: {freind, user},
    ).map(
      (QueryRow row) => GetFreindsByIdResult(
        id: row.read<int>('id'),
        userId: row.readNullable<int>('user_id'),
        friendId: row.read<int>('friend_id'),
        status: row.read<String>('status'),
        aliasName: row.readNullable<String>('alias_name'),
        isAccepted: row.read<bool>('is_accepted'),
        isBlocked: row.read<bool>('is_blocked'),
        isFavorite: row.read<bool>('is_favorite'),
        isRejected: row.read<bool>('is_rejected'),
        isPending: row.read<bool>('is_pending'),
        isDeleted: row.readNullable<bool>('is_deleted'),
        createdAt: row.read<int>('created_at'),
        updatedAt: row.read<int>('updated_at'),
        id1: row.readNullable<int>('id'),
        username: row.readNullable<String>('username'),
        email: row.readNullable<String>('email'),
        fullName: row.readNullable<String>('full_name'),
        profilePic: row.readNullable<String>('profile_pic'),
        accessToken: row.readNullable<String>('access_token'),
        refreshToken: row.readNullable<String>('refresh_token'),
        isMain: row.readNullable<bool>('is_main'),
        status1: row.readNullable<String>('status'),
        customStatus: row.readNullable<String>('custom_status'),
        bio: row.readNullable<String>('bio'),
        colorCode: row.readNullable<String>('color_code'),
        backgroundColor: row.readNullable<String>('background_color'),
        backgroundPic: row.readNullable<String>('background_pic'),
        isBot: row.readNullable<bool>('is_bot'),
        isVerified: row.readNullable<bool>('is_verified'),
        is2faEnabled: row.readNullable<bool>('is_2fa_enabled'),
        isDeleted1: row.readNullable<bool>('is_deleted'),
        createdAt1: row.readNullable<int>('created_at'),
        updatedAt1: row.readNullable<int>('updated_at'),
      ),
    );
  }

  Selectable<UserData> getFreinds() {
    return customSelect(
      'SELECT u.* FROM freind AS f LEFT JOIN user AS u ON u.id = f.user_id WHERE f.friend_id = (SELECT id FROM user WHERE is_main = TRUE) AND u.is_main = FALSE AND f.is_accepted = TRUE AND f.is_blocked = FALSE AND f.is_rejected = FALSE ORDER BY f.created_at DESC',
      variables: [],
      readsFrom: {freind, user},
    ).asyncMap(user.mapFromRow);
  }

  Selectable<UserData> getFreindsBlock() {
    return customSelect(
      'SELECT u.* FROM freind AS f LEFT JOIN user AS u ON u.id = f.user_id WHERE f.friend_id = (SELECT id FROM user WHERE is_main = TRUE) AND u.is_main = FALSE AND f.is_blocked = TRUE ORDER BY f.created_at DESC',
      variables: [],
      readsFrom: {freind, user},
    ).asyncMap(user.mapFromRow);
  }

  Selectable<UserData> getFreindsPending() {
    return customSelect(
      'SELECT u.* FROM freind AS f LEFT JOIN user AS u ON u.id = f.user_id WHERE f.friend_id = (SELECT id FROM user WHERE is_main = TRUE) AND u.is_main = FALSE AND f.is_pending = TRUE ORDER BY f.created_at DESC',
      variables: [],
      readsFrom: {freind, user},
    ).asyncMap(user.mapFromRow);
  }

  Future<int> updateFreindStatus(
    bool isAccepted,
    bool isBlocked,
    bool isFavorite,
    bool isRejected,
    bool isPending,
    String status,
    int id,
  ) {
    return customUpdate(
      'UPDATE freind SET is_accepted = ?1, is_blocked = ?2, is_favorite = ?3, is_rejected = ?4, is_pending = ?5, status = ?6, updated_at = strftime(\'%s\', \'now\') WHERE friend_id = ?7',
      variables: [
        Variable<bool>(isAccepted),
        Variable<bool>(isBlocked),
        Variable<bool>(isFavorite),
        Variable<bool>(isRejected),
        Variable<bool>(isPending),
        Variable<String>(status),
        Variable<int>(id),
      ],
      updates: {freind},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteFreindById(int id) {
    return customUpdate(
      'DELETE FROM freind WHERE friend_id = ?1',
      variables: [Variable<int>(id)],
      updates: {freind},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteFreindAll() {
    return customUpdate(
      'DELETE FROM freind',
      variables: [],
      updates: {freind},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<FreindData> getFreindsOnly() {
    return customSelect(
      'SELECT * FROM freind WHERE friend_id = (SELECT id FROM user WHERE is_main = TRUE)',
      variables: [],
      readsFrom: {freind, user},
    ).asyncMap(freind.mapFromRow);
  }

  Future<List<MessageData>> createMessage(
    String? id,
    int? channelId,
    int? reciverId,
    int senderId,
    int? replyToMessageId,
    String content,
    String? messageType,
    bool isRead,
    bool isDelivered,
    bool? isEdited,
    bool? isPinned,
    bool? mentionEveryone,
  ) {
    return customWriteReturning(
      'INSERT OR REPLACE INTO message (id, channel_id, reciver_id, sender_id, reply_to_message_id, content, message_type, isRead, isDelivered, is_edited, is_pinned, mention_everyone) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12) RETURNING *',
      variables: [
        Variable<String>(id),
        Variable<int>(channelId),
        Variable<int>(reciverId),
        Variable<int>(senderId),
        Variable<int>(replyToMessageId),
        Variable<String>(content),
        Variable<String>(messageType),
        Variable<bool>(isRead),
        Variable<bool>(isDelivered),
        Variable<bool>(isEdited),
        Variable<bool>(isPinned),
        Variable<bool>(mentionEveryone),
      ],
      updates: {message},
    ).then((rows) => Future.wait(rows.map(message.mapFromRow)));
  }

  Selectable<MessageData> getMessagesAll() {
    return customSelect(
      'WITH max_messages AS (SELECT MIN(sender_id, reciver_id) AS user_a, MAX(sender_id, reciver_id) AS user_b, MAX(id) AS max_id FROM message GROUP BY MIN(sender_id, reciver_id), MAX(sender_id, reciver_id)) SELECT m.* FROM message AS m JOIN max_messages AS t ON m.id = t.max_id ORDER BY m.isRead ASC, m.created_at DESC',
      variables: [],
      readsFrom: {message},
    ).asyncMap(message.mapFromRow);
  }

  Selectable<MessageData> getMessageByUserId(int? userId) {
    return customSelect(
      'SELECT * FROM message WHERE(sender_id = ?1 AND reciver_id = (SELECT id FROM user WHERE is_main = TRUE LIMIT 1))OR(reciver_id = ?1 AND sender_id = (SELECT id FROM user WHERE is_main = TRUE LIMIT 1))ORDER BY created_at',
      variables: [Variable<int>(userId)],
      readsFrom: {message, user},
    ).asyncMap(message.mapFromRow);
  }

  Selectable<GetMessageUnreadTotalResult> getMessageUnreadTotal() {
    return customSelect(
      'SELECT u.*, m.isRead, COUNT(m.isRead) AS total, MAX(m.created_at) AS last_message_time FROM message AS m LEFT JOIN user AS u ON m.sender_id = u.id WHERE u.is_main = FALSE AND m.isRead = FALSE GROUP BY u.id ORDER BY last_message_time DESC',
      variables: [],
      readsFrom: {message, user},
    ).map(
      (QueryRow row) => GetMessageUnreadTotalResult(
        id: row.readNullable<int>('id'),
        username: row.readNullable<String>('username'),
        email: row.readNullable<String>('email'),
        fullName: row.readNullable<String>('full_name'),
        profilePic: row.readNullable<String>('profile_pic'),
        accessToken: row.readNullable<String>('access_token'),
        refreshToken: row.readNullable<String>('refresh_token'),
        isMain: row.readNullable<bool>('is_main'),
        status: row.readNullable<String>('status'),
        customStatus: row.readNullable<String>('custom_status'),
        bio: row.readNullable<String>('bio'),
        colorCode: row.readNullable<String>('color_code'),
        backgroundColor: row.readNullable<String>('background_color'),
        backgroundPic: row.readNullable<String>('background_pic'),
        isBot: row.readNullable<bool>('is_bot'),
        isVerified: row.readNullable<bool>('is_verified'),
        is2faEnabled: row.readNullable<bool>('is_2fa_enabled'),
        isDeleted: row.readNullable<bool>('is_deleted'),
        createdAt: row.readNullable<int>('created_at'),
        updatedAt: row.readNullable<int>('updated_at'),
        isRead: row.read<bool>('isRead'),
        total: row.read<int>('total'),
        lastMessageTime: row.readNullable<int>('last_message_time'),
      ),
    );
  }

  Future<int> deleteMessageById(String? id) {
    return customUpdate(
      'DELETE FROM message WHERE id = ?1',
      variables: [Variable<String>(id)],
      updates: {message},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteMessageAll() {
    return customUpdate(
      'DELETE FROM message',
      variables: [],
      updates: {message},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> updateMessageReadById(bool isRead, int senderId) {
    return customUpdate(
      'UPDATE message SET isRead = ?1 WHERE sender_id = ?2',
      variables: [Variable<bool>(isRead), Variable<int>(senderId)],
      updates: {message},
      updateKind: UpdateKind.update,
    );
  }

  Selectable<int> getMessageIsReadByIdCount(int senderId) {
    return customSelect(
      'SELECT COUNT(*) AS _c0 FROM message WHERE isRead = FALSE AND sender_id = ?1',
      variables: [Variable<int>(senderId)],
      readsFrom: {message},
    ).map((QueryRow row) => row.read<int>('_c0'));
  }

  Selectable<MessageData> getMainUserMessages() {
    return customSelect(
      'SELECT * FROM message WHERE reciver_id = (SELECT id FROM user WHERE is_main = TRUE LIMIT 1) OR sender_id = (SELECT id FROM user WHERE is_main = TRUE LIMIT 1) ORDER BY created_at DESC',
      variables: [],
      readsFrom: {message, user},
    ).asyncMap(message.mapFromRow);
  }

  Future<int> updateMesageDeliveryById(bool isDelivered, String? id) {
    return customUpdate(
      'UPDATE message SET isDelivered = ?1 WHERE id = ?2',
      variables: [Variable<bool>(isDelivered), Variable<String>(id)],
      updates: {message},
      updateKind: UpdateKind.update,
    );
  }

  Selectable<MessageData> getMessageMainUndeliverd() {
    return customSelect(
      'SELECT * FROM message WHERE sender_id = (SELECT id FROM user WHERE is_main = TRUE LIMIT 1) AND isDelivered = FALSE ORDER BY created_at ASC',
      variables: [],
      readsFrom: {message, user},
    ).asyncMap(message.mapFromRow);
  }

  Selectable<UserData> getAllUsers() {
    return customSelect(
      'SELECT * FROM user',
      variables: [],
      readsFrom: {user},
    ).asyncMap(user.mapFromRow);
  }

  Selectable<UserData> getUserById(int id) {
    return customSelect(
      'SELECT * FROM user WHERE id = ?1',
      variables: [Variable<int>(id)],
      readsFrom: {user},
    ).asyncMap(user.mapFromRow);
  }

  Selectable<UserData> getMainUser() {
    return customSelect(
      'SELECT * FROM user WHERE is_main = TRUE',
      variables: [],
      readsFrom: {user},
    ).asyncMap(user.mapFromRow);
  }

  Future<int> createUser(
    int id,
    String username,
    String email,
    String? fullName,
    String? profilePic,
    bool isMain,
    String status,
    String? customStatus,
    String? bio,
    String? colorCode,
    String? backgroundColor,
    String? backgroundPic,
    bool? isBot,
    bool? isVerified,
    bool? is2faEnabled,
    bool? isDeleted,
    String? accessToken,
    String? refreshToken,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO user (id, username, email, full_name, profile_pic, is_main, status, custom_status, bio, color_code, background_color, background_pic, is_bot, is_verified, is_2fa_enabled, is_deleted, access_token, refresh_token) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13, ?14, ?15, ?16, ?17, ?18)',
      variables: [
        Variable<int>(id),
        Variable<String>(username),
        Variable<String>(email),
        Variable<String>(fullName),
        Variable<String>(profilePic),
        Variable<bool>(isMain),
        Variable<String>(status),
        Variable<String>(customStatus),
        Variable<String>(bio),
        Variable<String>(colorCode),
        Variable<String>(backgroundColor),
        Variable<String>(backgroundPic),
        Variable<bool>(isBot),
        Variable<bool>(isVerified),
        Variable<bool>(is2faEnabled),
        Variable<bool>(isDeleted),
        Variable<String>(accessToken),
        Variable<String>(refreshToken),
      ],
      updates: {user},
    );
  }

  Future<int> updateAccessToken(String? accessToken, int id) {
    return customUpdate(
      'UPDATE user SET access_token = ?1, updated_at = strftime(\'%s\', \'now\') WHERE id = ?2',
      variables: [Variable<String>(accessToken), Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateRefreshToken(String? refreshToken, int id) {
    return customUpdate(
      'UPDATE user SET refresh_token = ?1, updated_at = strftime(\'%s\', \'now\') WHERE id = ?2',
      variables: [Variable<String>(refreshToken), Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateAccessAndRefreshToken(
    String? accessToken,
    String? refreshToken,
    int id,
  ) {
    return customUpdate(
      'UPDATE user SET access_token = ?1, refresh_token = ?2, updated_at = strftime(\'%s\', \'now\') WHERE id = ?3',
      variables: [
        Variable<String>(accessToken),
        Variable<String>(refreshToken),
        Variable<int>(id),
      ],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateUser(
    String username,
    String email,
    String? fullName,
    String? profilePic,
    String status,
    String? customStatus,
    String? bio,
    String? colorCode,
    String? backgroundColor,
    String? backgroundPic,
    int id,
  ) {
    return customUpdate(
      'UPDATE user SET username = ?1, email = ?2, full_name = ?3, profile_pic = ?4, status = ?5, custom_status = ?6, bio = ?7, color_code = ?8, background_color = ?9, background_pic = ?10, updated_at = strftime(\'%s\', \'now\') WHERE id = ?11',
      variables: [
        Variable<String>(username),
        Variable<String>(email),
        Variable<String>(fullName),
        Variable<String>(profilePic),
        Variable<String>(status),
        Variable<String>(customStatus),
        Variable<String>(bio),
        Variable<String>(colorCode),
        Variable<String>(backgroundColor),
        Variable<String>(backgroundPic),
        Variable<int>(id),
      ],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deleteUser(int id) {
    return customUpdate(
      'DELETE FROM user WHERE id = ?1',
      variables: [Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> deleteUserAll(int id) {
    return customUpdate(
      'DELETE FROM user WHERE id != ?1',
      variables: [Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> updateUserStatus(bool isMain, int id) {
    return customUpdate(
      'UPDATE user SET is_main = ?1 WHERE id = ?2',
      variables: [Variable<bool>(isMain), Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateUserStatusById(String status, int id) {
    return customUpdate(
      'UPDATE user SET status = ?1, updated_at = strftime(\'%s\', \'now\') WHERE id = ?2',
      variables: [Variable<String>(status), Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateUserPicById(String? profilePic, int id) {
    return customUpdate(
      'UPDATE user SET profile_pic = ?1, updated_at = strftime(\'%s\', \'now\') WHERE id = ?2',
      variables: [Variable<String>(profilePic), Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> updateUserBackgroundById(String? backgroundPic, int id) {
    return customUpdate(
      'UPDATE user SET background_pic = ?1, updated_at = strftime(\'%s\', \'now\') WHERE id = ?2',
      variables: [Variable<String>(backgroundPic), Variable<int>(id)],
      updates: {user},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> deletUserAllExceptMain() {
    return customUpdate(
      'DELETE FROM user WHERE is_main = FALSE',
      variables: [],
      updates: {user},
      updateKind: UpdateKind.delete,
    );
  }

  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    user,
    server,
    auditLog,
    userPresence,
    channel,
    voiceState,
    emoji,
    ban,
    invite,
    dmChannel,
    dmParticipant,
    message,
    role,
    messageMention,
    messageReaction,
    messageAttachment,
    channelPermission,
    serverMember,
    memberRole,
    counter,
    sync,
    textGroup,
    permission,
    channelMember,
    voiceChannel,
    voiceChat,
    textChannel,
    textMessage,
    freind,
  ];
}

typedef $UserCreateCompanionBuilder =
    UserCompanion Function({
      Value<int> id,
      required String username,
      required String email,
      Value<String?> fullName,
      Value<String?> profilePic,
      Value<String?> accessToken,
      Value<String?> refreshToken,
      Value<bool> isMain,
      Value<String> status,
      Value<String?> customStatus,
      Value<String?> bio,
      Value<String?> colorCode,
      Value<String?> backgroundColor,
      Value<String?> backgroundPic,
      Value<bool?> isBot,
      Value<bool?> isVerified,
      Value<bool?> is2faEnabled,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $UserUpdateCompanionBuilder =
    UserCompanion Function({
      Value<int> id,
      Value<String> username,
      Value<String> email,
      Value<String?> fullName,
      Value<String?> profilePic,
      Value<String?> accessToken,
      Value<String?> refreshToken,
      Value<bool> isMain,
      Value<String> status,
      Value<String?> customStatus,
      Value<String?> bio,
      Value<String?> colorCode,
      Value<String?> backgroundColor,
      Value<String?> backgroundPic,
      Value<bool?> isBot,
      Value<bool?> isVerified,
      Value<bool?> is2faEnabled,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $UserFilterComposer extends Composer<_$AppDatabase, User> {
  $UserFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profilePic => $composableBuilder(
    column: $table.profilePic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refreshToken => $composableBuilder(
    column: $table.refreshToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMain => $composableBuilder(
    column: $table.isMain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customStatus => $composableBuilder(
    column: $table.customStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backgroundColor => $composableBuilder(
    column: $table.backgroundColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backgroundPic => $composableBuilder(
    column: $table.backgroundPic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBot => $composableBuilder(
    column: $table.isBot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get is2faEnabled => $composableBuilder(
    column: $table.is2faEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $UserOrderingComposer extends Composer<_$AppDatabase, User> {
  $UserOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profilePic => $composableBuilder(
    column: $table.profilePic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refreshToken => $composableBuilder(
    column: $table.refreshToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMain => $composableBuilder(
    column: $table.isMain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customStatus => $composableBuilder(
    column: $table.customStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backgroundColor => $composableBuilder(
    column: $table.backgroundColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backgroundPic => $composableBuilder(
    column: $table.backgroundPic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBot => $composableBuilder(
    column: $table.isBot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get is2faEnabled => $composableBuilder(
    column: $table.is2faEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $UserAnnotationComposer extends Composer<_$AppDatabase, User> {
  $UserAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get profilePic => $composableBuilder(
    column: $table.profilePic,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => column,
  );

  GeneratedColumn<String> get refreshToken => $composableBuilder(
    column: $table.refreshToken,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isMain =>
      $composableBuilder(column: $table.isMain, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get customStatus => $composableBuilder(
    column: $table.customStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<String> get colorCode =>
      $composableBuilder(column: $table.colorCode, builder: (column) => column);

  GeneratedColumn<String> get backgroundColor => $composableBuilder(
    column: $table.backgroundColor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backgroundPic => $composableBuilder(
    column: $table.backgroundPic,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBot =>
      $composableBuilder(column: $table.isBot, builder: (column) => column);

  GeneratedColumn<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get is2faEnabled => $composableBuilder(
    column: $table.is2faEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $UserTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          User,
          UserData,
          $UserFilterComposer,
          $UserOrderingComposer,
          $UserAnnotationComposer,
          $UserCreateCompanionBuilder,
          $UserUpdateCompanionBuilder,
          (UserData, BaseReferences<_$AppDatabase, User, UserData>),
          UserData,
          PrefetchHooks Function()
        > {
  $UserTableManager(_$AppDatabase db, User table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UserFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UserOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UserAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String?> fullName = const Value.absent(),
                Value<String?> profilePic = const Value.absent(),
                Value<String?> accessToken = const Value.absent(),
                Value<String?> refreshToken = const Value.absent(),
                Value<bool> isMain = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> customStatus = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<String?> backgroundColor = const Value.absent(),
                Value<String?> backgroundPic = const Value.absent(),
                Value<bool?> isBot = const Value.absent(),
                Value<bool?> isVerified = const Value.absent(),
                Value<bool?> is2faEnabled = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserCompanion(
                id: id,
                username: username,
                email: email,
                fullName: fullName,
                profilePic: profilePic,
                accessToken: accessToken,
                refreshToken: refreshToken,
                isMain: isMain,
                status: status,
                customStatus: customStatus,
                bio: bio,
                colorCode: colorCode,
                backgroundColor: backgroundColor,
                backgroundPic: backgroundPic,
                isBot: isBot,
                isVerified: isVerified,
                is2faEnabled: is2faEnabled,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String username,
                required String email,
                Value<String?> fullName = const Value.absent(),
                Value<String?> profilePic = const Value.absent(),
                Value<String?> accessToken = const Value.absent(),
                Value<String?> refreshToken = const Value.absent(),
                Value<bool> isMain = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> customStatus = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<String?> backgroundColor = const Value.absent(),
                Value<String?> backgroundPic = const Value.absent(),
                Value<bool?> isBot = const Value.absent(),
                Value<bool?> isVerified = const Value.absent(),
                Value<bool?> is2faEnabled = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserCompanion.insert(
                id: id,
                username: username,
                email: email,
                fullName: fullName,
                profilePic: profilePic,
                accessToken: accessToken,
                refreshToken: refreshToken,
                isMain: isMain,
                status: status,
                customStatus: customStatus,
                bio: bio,
                colorCode: colorCode,
                backgroundColor: backgroundColor,
                backgroundPic: backgroundPic,
                isBot: isBot,
                isVerified: isVerified,
                is2faEnabled: is2faEnabled,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $UserProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      User,
      UserData,
      $UserFilterComposer,
      $UserOrderingComposer,
      $UserAnnotationComposer,
      $UserCreateCompanionBuilder,
      $UserUpdateCompanionBuilder,
      (UserData, BaseReferences<_$AppDatabase, User, UserData>),
      UserData,
      PrefetchHooks Function()
    >;
typedef $ServerCreateCompanionBuilder =
    ServerCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> icon,
      Value<String?> banner,
      Value<String?> description,
      required int ownerId,
      Value<String?> region,
      Value<int?> memberCount,
      Value<bool?> isVerified,
      Value<String?> vanityUrl,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $ServerUpdateCompanionBuilder =
    ServerCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> icon,
      Value<String?> banner,
      Value<String?> description,
      Value<int> ownerId,
      Value<String?> region,
      Value<int?> memberCount,
      Value<bool?> isVerified,
      Value<String?> vanityUrl,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $ServerFilterComposer extends Composer<_$AppDatabase, Server> {
  $ServerFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get banner => $composableBuilder(
    column: $table.banner,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get memberCount => $composableBuilder(
    column: $table.memberCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vanityUrl => $composableBuilder(
    column: $table.vanityUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $ServerOrderingComposer extends Composer<_$AppDatabase, Server> {
  $ServerOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get banner => $composableBuilder(
    column: $table.banner,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get memberCount => $composableBuilder(
    column: $table.memberCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vanityUrl => $composableBuilder(
    column: $table.vanityUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ServerAnnotationComposer extends Composer<_$AppDatabase, Server> {
  $ServerAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get banner =>
      $composableBuilder(column: $table.banner, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get region =>
      $composableBuilder(column: $table.region, builder: (column) => column);

  GeneratedColumn<int> get memberCount => $composableBuilder(
    column: $table.memberCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vanityUrl =>
      $composableBuilder(column: $table.vanityUrl, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $ServerTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Server,
          ServerData,
          $ServerFilterComposer,
          $ServerOrderingComposer,
          $ServerAnnotationComposer,
          $ServerCreateCompanionBuilder,
          $ServerUpdateCompanionBuilder,
          (ServerData, BaseReferences<_$AppDatabase, Server, ServerData>),
          ServerData,
          PrefetchHooks Function()
        > {
  $ServerTableManager(_$AppDatabase db, Server table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ServerFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ServerOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ServerAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<String?> banner = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> ownerId = const Value.absent(),
                Value<String?> region = const Value.absent(),
                Value<int?> memberCount = const Value.absent(),
                Value<bool?> isVerified = const Value.absent(),
                Value<String?> vanityUrl = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ServerCompanion(
                id: id,
                name: name,
                icon: icon,
                banner: banner,
                description: description,
                ownerId: ownerId,
                region: region,
                memberCount: memberCount,
                isVerified: isVerified,
                vanityUrl: vanityUrl,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> icon = const Value.absent(),
                Value<String?> banner = const Value.absent(),
                Value<String?> description = const Value.absent(),
                required int ownerId,
                Value<String?> region = const Value.absent(),
                Value<int?> memberCount = const Value.absent(),
                Value<bool?> isVerified = const Value.absent(),
                Value<String?> vanityUrl = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ServerCompanion.insert(
                id: id,
                name: name,
                icon: icon,
                banner: banner,
                description: description,
                ownerId: ownerId,
                region: region,
                memberCount: memberCount,
                isVerified: isVerified,
                vanityUrl: vanityUrl,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ServerProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Server,
      ServerData,
      $ServerFilterComposer,
      $ServerOrderingComposer,
      $ServerAnnotationComposer,
      $ServerCreateCompanionBuilder,
      $ServerUpdateCompanionBuilder,
      (ServerData, BaseReferences<_$AppDatabase, Server, ServerData>),
      ServerData,
      PrefetchHooks Function()
    >;
typedef $AuditLogCreateCompanionBuilder =
    AuditLogCompanion Function({
      Value<int> id,
      required int serverId,
      Value<int?> userId,
      required String actions,
      Value<int?> targetId,
      Value<String?> targetType,
      Value<String?> changess,
      Value<String?> reason,
      Value<int> createdAt,
    });
typedef $AuditLogUpdateCompanionBuilder =
    AuditLogCompanion Function({
      Value<int> id,
      Value<int> serverId,
      Value<int?> userId,
      Value<String> actions,
      Value<int?> targetId,
      Value<String?> targetType,
      Value<String?> changess,
      Value<String?> reason,
      Value<int> createdAt,
    });

class $AuditLogFilterComposer extends Composer<_$AppDatabase, AuditLog> {
  $AuditLogFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actions => $composableBuilder(
    column: $table.actions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changess => $composableBuilder(
    column: $table.changess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $AuditLogOrderingComposer extends Composer<_$AppDatabase, AuditLog> {
  $AuditLogOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actions => $composableBuilder(
    column: $table.actions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changess => $composableBuilder(
    column: $table.changess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $AuditLogAnnotationComposer extends Composer<_$AppDatabase, AuditLog> {
  $AuditLogAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get actions =>
      $composableBuilder(column: $table.actions, builder: (column) => column);

  GeneratedColumn<int> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get changess =>
      $composableBuilder(column: $table.changess, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $AuditLogTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          AuditLog,
          AuditLogData,
          $AuditLogFilterComposer,
          $AuditLogOrderingComposer,
          $AuditLogAnnotationComposer,
          $AuditLogCreateCompanionBuilder,
          $AuditLogUpdateCompanionBuilder,
          (AuditLogData, BaseReferences<_$AppDatabase, AuditLog, AuditLogData>),
          AuditLogData,
          PrefetchHooks Function()
        > {
  $AuditLogTableManager(_$AppDatabase db, AuditLog table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AuditLogFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AuditLogOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AuditLogAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> serverId = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<String> actions = const Value.absent(),
                Value<int?> targetId = const Value.absent(),
                Value<String?> targetType = const Value.absent(),
                Value<String?> changess = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => AuditLogCompanion(
                id: id,
                serverId: serverId,
                userId: userId,
                actions: actions,
                targetId: targetId,
                targetType: targetType,
                changess: changess,
                reason: reason,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int serverId,
                Value<int?> userId = const Value.absent(),
                required String actions,
                Value<int?> targetId = const Value.absent(),
                Value<String?> targetType = const Value.absent(),
                Value<String?> changess = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => AuditLogCompanion.insert(
                id: id,
                serverId: serverId,
                userId: userId,
                actions: actions,
                targetId: targetId,
                targetType: targetType,
                changess: changess,
                reason: reason,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $AuditLogProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      AuditLog,
      AuditLogData,
      $AuditLogFilterComposer,
      $AuditLogOrderingComposer,
      $AuditLogAnnotationComposer,
      $AuditLogCreateCompanionBuilder,
      $AuditLogUpdateCompanionBuilder,
      (AuditLogData, BaseReferences<_$AppDatabase, AuditLog, AuditLogData>),
      AuditLogData,
      PrefetchHooks Function()
    >;
typedef $UserPresenceCreateCompanionBuilder =
    UserPresenceCompanion Function({
      Value<int> id,
      required int userId,
      Value<String?> status,
      Value<String?> customStatus,
      Value<String?> customStatusEmoji,
      Value<int?> customStatusExpiresAt,
      Value<String?> activity,
      Value<int?> lastSeen,
      Value<int> updatedAt,
    });
typedef $UserPresenceUpdateCompanionBuilder =
    UserPresenceCompanion Function({
      Value<int> id,
      Value<int> userId,
      Value<String?> status,
      Value<String?> customStatus,
      Value<String?> customStatusEmoji,
      Value<int?> customStatusExpiresAt,
      Value<String?> activity,
      Value<int?> lastSeen,
      Value<int> updatedAt,
    });

class $UserPresenceFilterComposer
    extends Composer<_$AppDatabase, UserPresence> {
  $UserPresenceFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customStatus => $composableBuilder(
    column: $table.customStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customStatusEmoji => $composableBuilder(
    column: $table.customStatusEmoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get customStatusExpiresAt => $composableBuilder(
    column: $table.customStatusExpiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activity => $composableBuilder(
    column: $table.activity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSeen => $composableBuilder(
    column: $table.lastSeen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $UserPresenceOrderingComposer
    extends Composer<_$AppDatabase, UserPresence> {
  $UserPresenceOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customStatus => $composableBuilder(
    column: $table.customStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customStatusEmoji => $composableBuilder(
    column: $table.customStatusEmoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get customStatusExpiresAt => $composableBuilder(
    column: $table.customStatusExpiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activity => $composableBuilder(
    column: $table.activity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSeen => $composableBuilder(
    column: $table.lastSeen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $UserPresenceAnnotationComposer
    extends Composer<_$AppDatabase, UserPresence> {
  $UserPresenceAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get customStatus => $composableBuilder(
    column: $table.customStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customStatusEmoji => $composableBuilder(
    column: $table.customStatusEmoji,
    builder: (column) => column,
  );

  GeneratedColumn<int> get customStatusExpiresAt => $composableBuilder(
    column: $table.customStatusExpiresAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activity =>
      $composableBuilder(column: $table.activity, builder: (column) => column);

  GeneratedColumn<int> get lastSeen =>
      $composableBuilder(column: $table.lastSeen, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $UserPresenceTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          UserPresence,
          UserPresenceData,
          $UserPresenceFilterComposer,
          $UserPresenceOrderingComposer,
          $UserPresenceAnnotationComposer,
          $UserPresenceCreateCompanionBuilder,
          $UserPresenceUpdateCompanionBuilder,
          (
            UserPresenceData,
            BaseReferences<_$AppDatabase, UserPresence, UserPresenceData>,
          ),
          UserPresenceData,
          PrefetchHooks Function()
        > {
  $UserPresenceTableManager(_$AppDatabase db, UserPresence table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UserPresenceFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UserPresenceOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UserPresenceAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<String?> customStatus = const Value.absent(),
                Value<String?> customStatusEmoji = const Value.absent(),
                Value<int?> customStatusExpiresAt = const Value.absent(),
                Value<String?> activity = const Value.absent(),
                Value<int?> lastSeen = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserPresenceCompanion(
                id: id,
                userId: userId,
                status: status,
                customStatus: customStatus,
                customStatusEmoji: customStatusEmoji,
                customStatusExpiresAt: customStatusExpiresAt,
                activity: activity,
                lastSeen: lastSeen,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int userId,
                Value<String?> status = const Value.absent(),
                Value<String?> customStatus = const Value.absent(),
                Value<String?> customStatusEmoji = const Value.absent(),
                Value<int?> customStatusExpiresAt = const Value.absent(),
                Value<String?> activity = const Value.absent(),
                Value<int?> lastSeen = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserPresenceCompanion.insert(
                id: id,
                userId: userId,
                status: status,
                customStatus: customStatus,
                customStatusEmoji: customStatusEmoji,
                customStatusExpiresAt: customStatusExpiresAt,
                activity: activity,
                lastSeen: lastSeen,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $UserPresenceProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      UserPresence,
      UserPresenceData,
      $UserPresenceFilterComposer,
      $UserPresenceOrderingComposer,
      $UserPresenceAnnotationComposer,
      $UserPresenceCreateCompanionBuilder,
      $UserPresenceUpdateCompanionBuilder,
      (
        UserPresenceData,
        BaseReferences<_$AppDatabase, UserPresence, UserPresenceData>,
      ),
      UserPresenceData,
      PrefetchHooks Function()
    >;
typedef $ChannelCreateCompanionBuilder =
    ChannelCompanion Function({
      Value<int> id,
      Value<int?> serverId,
      Value<int?> categoryId,
      required String uniqueId,
      required String name,
      Value<String> type,
      Value<String?> pic,
      Value<int> position,
      Value<String?> topic,
      Value<String?> description,
      Value<bool?> isNsfw,
      Value<int?> slowmodeDelay,
      Value<int?> userLimit,
      Value<int?> bitrate,
      Value<bool?> isPrivate,
      Value<bool?> isDeleted,
      Value<int?> groupId,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $ChannelUpdateCompanionBuilder =
    ChannelCompanion Function({
      Value<int> id,
      Value<int?> serverId,
      Value<int?> categoryId,
      Value<String> uniqueId,
      Value<String> name,
      Value<String> type,
      Value<String?> pic,
      Value<int> position,
      Value<String?> topic,
      Value<String?> description,
      Value<bool?> isNsfw,
      Value<int?> slowmodeDelay,
      Value<int?> userLimit,
      Value<int?> bitrate,
      Value<bool?> isPrivate,
      Value<bool?> isDeleted,
      Value<int?> groupId,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $ChannelFilterComposer extends Composer<_$AppDatabase, Channel> {
  $ChannelFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uniqueId => $composableBuilder(
    column: $table.uniqueId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pic => $composableBuilder(
    column: $table.pic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNsfw => $composableBuilder(
    column: $table.isNsfw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slowmodeDelay => $composableBuilder(
    column: $table.slowmodeDelay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userLimit => $composableBuilder(
    column: $table.userLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bitrate => $composableBuilder(
    column: $table.bitrate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrivate => $composableBuilder(
    column: $table.isPrivate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $ChannelOrderingComposer extends Composer<_$AppDatabase, Channel> {
  $ChannelOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uniqueId => $composableBuilder(
    column: $table.uniqueId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pic => $composableBuilder(
    column: $table.pic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNsfw => $composableBuilder(
    column: $table.isNsfw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slowmodeDelay => $composableBuilder(
    column: $table.slowmodeDelay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userLimit => $composableBuilder(
    column: $table.userLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bitrate => $composableBuilder(
    column: $table.bitrate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrivate => $composableBuilder(
    column: $table.isPrivate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ChannelAnnotationComposer extends Composer<_$AppDatabase, Channel> {
  $ChannelAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uniqueId =>
      $composableBuilder(column: $table.uniqueId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get pic =>
      $composableBuilder(column: $table.pic, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get topic =>
      $composableBuilder(column: $table.topic, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isNsfw =>
      $composableBuilder(column: $table.isNsfw, builder: (column) => column);

  GeneratedColumn<int> get slowmodeDelay => $composableBuilder(
    column: $table.slowmodeDelay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get userLimit =>
      $composableBuilder(column: $table.userLimit, builder: (column) => column);

  GeneratedColumn<int> get bitrate =>
      $composableBuilder(column: $table.bitrate, builder: (column) => column);

  GeneratedColumn<bool> get isPrivate =>
      $composableBuilder(column: $table.isPrivate, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $ChannelTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Channel,
          ChannelData,
          $ChannelFilterComposer,
          $ChannelOrderingComposer,
          $ChannelAnnotationComposer,
          $ChannelCreateCompanionBuilder,
          $ChannelUpdateCompanionBuilder,
          (ChannelData, BaseReferences<_$AppDatabase, Channel, ChannelData>),
          ChannelData,
          PrefetchHooks Function()
        > {
  $ChannelTableManager(_$AppDatabase db, Channel table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ChannelFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ChannelOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ChannelAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<String> uniqueId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> pic = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> topic = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool?> isNsfw = const Value.absent(),
                Value<int?> slowmodeDelay = const Value.absent(),
                Value<int?> userLimit = const Value.absent(),
                Value<int?> bitrate = const Value.absent(),
                Value<bool?> isPrivate = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ChannelCompanion(
                id: id,
                serverId: serverId,
                categoryId: categoryId,
                uniqueId: uniqueId,
                name: name,
                type: type,
                pic: pic,
                position: position,
                topic: topic,
                description: description,
                isNsfw: isNsfw,
                slowmodeDelay: slowmodeDelay,
                userLimit: userLimit,
                bitrate: bitrate,
                isPrivate: isPrivate,
                isDeleted: isDeleted,
                groupId: groupId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                required String uniqueId,
                required String name,
                Value<String> type = const Value.absent(),
                Value<String?> pic = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> topic = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool?> isNsfw = const Value.absent(),
                Value<int?> slowmodeDelay = const Value.absent(),
                Value<int?> userLimit = const Value.absent(),
                Value<int?> bitrate = const Value.absent(),
                Value<bool?> isPrivate = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ChannelCompanion.insert(
                id: id,
                serverId: serverId,
                categoryId: categoryId,
                uniqueId: uniqueId,
                name: name,
                type: type,
                pic: pic,
                position: position,
                topic: topic,
                description: description,
                isNsfw: isNsfw,
                slowmodeDelay: slowmodeDelay,
                userLimit: userLimit,
                bitrate: bitrate,
                isPrivate: isPrivate,
                isDeleted: isDeleted,
                groupId: groupId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ChannelProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Channel,
      ChannelData,
      $ChannelFilterComposer,
      $ChannelOrderingComposer,
      $ChannelAnnotationComposer,
      $ChannelCreateCompanionBuilder,
      $ChannelUpdateCompanionBuilder,
      (ChannelData, BaseReferences<_$AppDatabase, Channel, ChannelData>),
      ChannelData,
      PrefetchHooks Function()
    >;
typedef $VoiceStateCreateCompanionBuilder =
    VoiceStateCompanion Function({
      Value<int> id,
      required int userId,
      required int channelId,
      Value<int?> serverId,
      required String sessionId,
      Value<bool?> isMuted,
      Value<bool?> isDeafened,
      Value<bool?> selfMute,
      Value<bool?> selfDeaf,
      Value<bool?> selfVideo,
      Value<bool?> selfStream,
      Value<bool?> suppress,
      Value<int> joinedAt,
      Value<int> updatedAt,
    });
typedef $VoiceStateUpdateCompanionBuilder =
    VoiceStateCompanion Function({
      Value<int> id,
      Value<int> userId,
      Value<int> channelId,
      Value<int?> serverId,
      Value<String> sessionId,
      Value<bool?> isMuted,
      Value<bool?> isDeafened,
      Value<bool?> selfMute,
      Value<bool?> selfDeaf,
      Value<bool?> selfVideo,
      Value<bool?> selfStream,
      Value<bool?> suppress,
      Value<int> joinedAt,
      Value<int> updatedAt,
    });

class $VoiceStateFilterComposer extends Composer<_$AppDatabase, VoiceState> {
  $VoiceStateFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMuted => $composableBuilder(
    column: $table.isMuted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeafened => $composableBuilder(
    column: $table.isDeafened,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get selfMute => $composableBuilder(
    column: $table.selfMute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get selfDeaf => $composableBuilder(
    column: $table.selfDeaf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get selfVideo => $composableBuilder(
    column: $table.selfVideo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get selfStream => $composableBuilder(
    column: $table.selfStream,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get suppress => $composableBuilder(
    column: $table.suppress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $VoiceStateOrderingComposer extends Composer<_$AppDatabase, VoiceState> {
  $VoiceStateOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMuted => $composableBuilder(
    column: $table.isMuted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeafened => $composableBuilder(
    column: $table.isDeafened,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get selfMute => $composableBuilder(
    column: $table.selfMute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get selfDeaf => $composableBuilder(
    column: $table.selfDeaf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get selfVideo => $composableBuilder(
    column: $table.selfVideo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get selfStream => $composableBuilder(
    column: $table.selfStream,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get suppress => $composableBuilder(
    column: $table.suppress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $VoiceStateAnnotationComposer
    extends Composer<_$AppDatabase, VoiceState> {
  $VoiceStateAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<bool> get isMuted =>
      $composableBuilder(column: $table.isMuted, builder: (column) => column);

  GeneratedColumn<bool> get isDeafened => $composableBuilder(
    column: $table.isDeafened,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get selfMute =>
      $composableBuilder(column: $table.selfMute, builder: (column) => column);

  GeneratedColumn<bool> get selfDeaf =>
      $composableBuilder(column: $table.selfDeaf, builder: (column) => column);

  GeneratedColumn<bool> get selfVideo =>
      $composableBuilder(column: $table.selfVideo, builder: (column) => column);

  GeneratedColumn<bool> get selfStream => $composableBuilder(
    column: $table.selfStream,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get suppress =>
      $composableBuilder(column: $table.suppress, builder: (column) => column);

  GeneratedColumn<int> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $VoiceStateTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          VoiceState,
          VoiceStateData,
          $VoiceStateFilterComposer,
          $VoiceStateOrderingComposer,
          $VoiceStateAnnotationComposer,
          $VoiceStateCreateCompanionBuilder,
          $VoiceStateUpdateCompanionBuilder,
          (
            VoiceStateData,
            BaseReferences<_$AppDatabase, VoiceState, VoiceStateData>,
          ),
          VoiceStateData,
          PrefetchHooks Function()
        > {
  $VoiceStateTableManager(_$AppDatabase db, VoiceState table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $VoiceStateFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $VoiceStateOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $VoiceStateAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<int> channelId = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<bool?> isMuted = const Value.absent(),
                Value<bool?> isDeafened = const Value.absent(),
                Value<bool?> selfMute = const Value.absent(),
                Value<bool?> selfDeaf = const Value.absent(),
                Value<bool?> selfVideo = const Value.absent(),
                Value<bool?> selfStream = const Value.absent(),
                Value<bool?> suppress = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => VoiceStateCompanion(
                id: id,
                userId: userId,
                channelId: channelId,
                serverId: serverId,
                sessionId: sessionId,
                isMuted: isMuted,
                isDeafened: isDeafened,
                selfMute: selfMute,
                selfDeaf: selfDeaf,
                selfVideo: selfVideo,
                selfStream: selfStream,
                suppress: suppress,
                joinedAt: joinedAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int userId,
                required int channelId,
                Value<int?> serverId = const Value.absent(),
                required String sessionId,
                Value<bool?> isMuted = const Value.absent(),
                Value<bool?> isDeafened = const Value.absent(),
                Value<bool?> selfMute = const Value.absent(),
                Value<bool?> selfDeaf = const Value.absent(),
                Value<bool?> selfVideo = const Value.absent(),
                Value<bool?> selfStream = const Value.absent(),
                Value<bool?> suppress = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => VoiceStateCompanion.insert(
                id: id,
                userId: userId,
                channelId: channelId,
                serverId: serverId,
                sessionId: sessionId,
                isMuted: isMuted,
                isDeafened: isDeafened,
                selfMute: selfMute,
                selfDeaf: selfDeaf,
                selfVideo: selfVideo,
                selfStream: selfStream,
                suppress: suppress,
                joinedAt: joinedAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $VoiceStateProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      VoiceState,
      VoiceStateData,
      $VoiceStateFilterComposer,
      $VoiceStateOrderingComposer,
      $VoiceStateAnnotationComposer,
      $VoiceStateCreateCompanionBuilder,
      $VoiceStateUpdateCompanionBuilder,
      (
        VoiceStateData,
        BaseReferences<_$AppDatabase, VoiceState, VoiceStateData>,
      ),
      VoiceStateData,
      PrefetchHooks Function()
    >;
typedef $EmojiCreateCompanionBuilder =
    EmojiCompanion Function({
      Value<int> id,
      required int serverId,
      required String name,
      required String imageUrl,
      Value<int?> creatorId,
      Value<bool?> requireColons,
      Value<bool?> managed,
      Value<bool?> animated,
      Value<bool?> available,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });
typedef $EmojiUpdateCompanionBuilder =
    EmojiCompanion Function({
      Value<int> id,
      Value<int> serverId,
      Value<String> name,
      Value<String> imageUrl,
      Value<int?> creatorId,
      Value<bool?> requireColons,
      Value<bool?> managed,
      Value<bool?> animated,
      Value<bool?> available,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });

class $EmojiFilterComposer extends Composer<_$AppDatabase, Emoji> {
  $EmojiFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creatorId => $composableBuilder(
    column: $table.creatorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requireColons => $composableBuilder(
    column: $table.requireColons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get managed => $composableBuilder(
    column: $table.managed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get animated => $composableBuilder(
    column: $table.animated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get available => $composableBuilder(
    column: $table.available,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $EmojiOrderingComposer extends Composer<_$AppDatabase, Emoji> {
  $EmojiOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creatorId => $composableBuilder(
    column: $table.creatorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requireColons => $composableBuilder(
    column: $table.requireColons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get managed => $composableBuilder(
    column: $table.managed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get animated => $composableBuilder(
    column: $table.animated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get available => $composableBuilder(
    column: $table.available,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $EmojiAnnotationComposer extends Composer<_$AppDatabase, Emoji> {
  $EmojiAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<int> get creatorId =>
      $composableBuilder(column: $table.creatorId, builder: (column) => column);

  GeneratedColumn<bool> get requireColons => $composableBuilder(
    column: $table.requireColons,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get managed =>
      $composableBuilder(column: $table.managed, builder: (column) => column);

  GeneratedColumn<bool> get animated =>
      $composableBuilder(column: $table.animated, builder: (column) => column);

  GeneratedColumn<bool> get available =>
      $composableBuilder(column: $table.available, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $EmojiTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Emoji,
          EmojiData,
          $EmojiFilterComposer,
          $EmojiOrderingComposer,
          $EmojiAnnotationComposer,
          $EmojiCreateCompanionBuilder,
          $EmojiUpdateCompanionBuilder,
          (EmojiData, BaseReferences<_$AppDatabase, Emoji, EmojiData>),
          EmojiData,
          PrefetchHooks Function()
        > {
  $EmojiTableManager(_$AppDatabase db, Emoji table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EmojiFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EmojiOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EmojiAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> serverId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<int?> creatorId = const Value.absent(),
                Value<bool?> requireColons = const Value.absent(),
                Value<bool?> managed = const Value.absent(),
                Value<bool?> animated = const Value.absent(),
                Value<bool?> available = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => EmojiCompanion(
                id: id,
                serverId: serverId,
                name: name,
                imageUrl: imageUrl,
                creatorId: creatorId,
                requireColons: requireColons,
                managed: managed,
                animated: animated,
                available: available,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int serverId,
                required String name,
                required String imageUrl,
                Value<int?> creatorId = const Value.absent(),
                Value<bool?> requireColons = const Value.absent(),
                Value<bool?> managed = const Value.absent(),
                Value<bool?> animated = const Value.absent(),
                Value<bool?> available = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => EmojiCompanion.insert(
                id: id,
                serverId: serverId,
                name: name,
                imageUrl: imageUrl,
                creatorId: creatorId,
                requireColons: requireColons,
                managed: managed,
                animated: animated,
                available: available,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $EmojiProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Emoji,
      EmojiData,
      $EmojiFilterComposer,
      $EmojiOrderingComposer,
      $EmojiAnnotationComposer,
      $EmojiCreateCompanionBuilder,
      $EmojiUpdateCompanionBuilder,
      (EmojiData, BaseReferences<_$AppDatabase, Emoji, EmojiData>),
      EmojiData,
      PrefetchHooks Function()
    >;
typedef $BanCreateCompanionBuilder =
    BanCompanion Function({
      Value<int> id,
      required int serverId,
      required int userId,
      required int moderatorId,
      Value<String?> reason,
      Value<int?> expiresAt,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });
typedef $BanUpdateCompanionBuilder =
    BanCompanion Function({
      Value<int> id,
      Value<int> serverId,
      Value<int> userId,
      Value<int> moderatorId,
      Value<String?> reason,
      Value<int?> expiresAt,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });

class $BanFilterComposer extends Composer<_$AppDatabase, Ban> {
  $BanFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moderatorId => $composableBuilder(
    column: $table.moderatorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $BanOrderingComposer extends Composer<_$AppDatabase, Ban> {
  $BanOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moderatorId => $composableBuilder(
    column: $table.moderatorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $BanAnnotationComposer extends Composer<_$AppDatabase, Ban> {
  $BanAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get moderatorId => $composableBuilder(
    column: $table.moderatorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<int> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $BanTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Ban,
          BanData,
          $BanFilterComposer,
          $BanOrderingComposer,
          $BanAnnotationComposer,
          $BanCreateCompanionBuilder,
          $BanUpdateCompanionBuilder,
          (BanData, BaseReferences<_$AppDatabase, Ban, BanData>),
          BanData,
          PrefetchHooks Function()
        > {
  $BanTableManager(_$AppDatabase db, Ban table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $BanFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $BanOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $BanAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> serverId = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<int> moderatorId = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int?> expiresAt = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => BanCompanion(
                id: id,
                serverId: serverId,
                userId: userId,
                moderatorId: moderatorId,
                reason: reason,
                expiresAt: expiresAt,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int serverId,
                required int userId,
                required int moderatorId,
                Value<String?> reason = const Value.absent(),
                Value<int?> expiresAt = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => BanCompanion.insert(
                id: id,
                serverId: serverId,
                userId: userId,
                moderatorId: moderatorId,
                reason: reason,
                expiresAt: expiresAt,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $BanProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Ban,
      BanData,
      $BanFilterComposer,
      $BanOrderingComposer,
      $BanAnnotationComposer,
      $BanCreateCompanionBuilder,
      $BanUpdateCompanionBuilder,
      (BanData, BaseReferences<_$AppDatabase, Ban, BanData>),
      BanData,
      PrefetchHooks Function()
    >;
typedef $InviteCreateCompanionBuilder =
    InviteCompanion Function({
      Value<int> id,
      required String code,
      required int serverId,
      Value<int?> channelId,
      required int inviterId,
      Value<int?> maxUses,
      Value<int?> uses,
      Value<int?> maxAge,
      Value<int?> temporary,
      Value<int?> isDeleted,
      Value<int> createdAt,
      Value<int?> expiresAt,
    });
typedef $InviteUpdateCompanionBuilder =
    InviteCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<int> serverId,
      Value<int?> channelId,
      Value<int> inviterId,
      Value<int?> maxUses,
      Value<int?> uses,
      Value<int?> maxAge,
      Value<int?> temporary,
      Value<int?> isDeleted,
      Value<int> createdAt,
      Value<int?> expiresAt,
    });

class $InviteFilterComposer extends Composer<_$AppDatabase, Invite> {
  $InviteFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get inviterId => $composableBuilder(
    column: $table.inviterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxUses => $composableBuilder(
    column: $table.maxUses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uses => $composableBuilder(
    column: $table.uses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxAge => $composableBuilder(
    column: $table.maxAge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get temporary => $composableBuilder(
    column: $table.temporary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $InviteOrderingComposer extends Composer<_$AppDatabase, Invite> {
  $InviteOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get inviterId => $composableBuilder(
    column: $table.inviterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxUses => $composableBuilder(
    column: $table.maxUses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uses => $composableBuilder(
    column: $table.uses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxAge => $composableBuilder(
    column: $table.maxAge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get temporary => $composableBuilder(
    column: $table.temporary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $InviteAnnotationComposer extends Composer<_$AppDatabase, Invite> {
  $InviteAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<int> get inviterId =>
      $composableBuilder(column: $table.inviterId, builder: (column) => column);

  GeneratedColumn<int> get maxUses =>
      $composableBuilder(column: $table.maxUses, builder: (column) => column);

  GeneratedColumn<int> get uses =>
      $composableBuilder(column: $table.uses, builder: (column) => column);

  GeneratedColumn<int> get maxAge =>
      $composableBuilder(column: $table.maxAge, builder: (column) => column);

  GeneratedColumn<int> get temporary =>
      $composableBuilder(column: $table.temporary, builder: (column) => column);

  GeneratedColumn<int> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $InviteTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Invite,
          InviteData,
          $InviteFilterComposer,
          $InviteOrderingComposer,
          $InviteAnnotationComposer,
          $InviteCreateCompanionBuilder,
          $InviteUpdateCompanionBuilder,
          (InviteData, BaseReferences<_$AppDatabase, Invite, InviteData>),
          InviteData,
          PrefetchHooks Function()
        > {
  $InviteTableManager(_$AppDatabase db, Invite table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $InviteFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $InviteOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $InviteAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<int> serverId = const Value.absent(),
                Value<int?> channelId = const Value.absent(),
                Value<int> inviterId = const Value.absent(),
                Value<int?> maxUses = const Value.absent(),
                Value<int?> uses = const Value.absent(),
                Value<int?> maxAge = const Value.absent(),
                Value<int?> temporary = const Value.absent(),
                Value<int?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int?> expiresAt = const Value.absent(),
              }) => InviteCompanion(
                id: id,
                code: code,
                serverId: serverId,
                channelId: channelId,
                inviterId: inviterId,
                maxUses: maxUses,
                uses: uses,
                maxAge: maxAge,
                temporary: temporary,
                isDeleted: isDeleted,
                createdAt: createdAt,
                expiresAt: expiresAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required int serverId,
                Value<int?> channelId = const Value.absent(),
                required int inviterId,
                Value<int?> maxUses = const Value.absent(),
                Value<int?> uses = const Value.absent(),
                Value<int?> maxAge = const Value.absent(),
                Value<int?> temporary = const Value.absent(),
                Value<int?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int?> expiresAt = const Value.absent(),
              }) => InviteCompanion.insert(
                id: id,
                code: code,
                serverId: serverId,
                channelId: channelId,
                inviterId: inviterId,
                maxUses: maxUses,
                uses: uses,
                maxAge: maxAge,
                temporary: temporary,
                isDeleted: isDeleted,
                createdAt: createdAt,
                expiresAt: expiresAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $InviteProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Invite,
      InviteData,
      $InviteFilterComposer,
      $InviteOrderingComposer,
      $InviteAnnotationComposer,
      $InviteCreateCompanionBuilder,
      $InviteUpdateCompanionBuilder,
      (InviteData, BaseReferences<_$AppDatabase, Invite, InviteData>),
      InviteData,
      PrefetchHooks Function()
    >;
typedef $DmChannelCreateCompanionBuilder =
    DmChannelCompanion Function({
      Value<int> id,
      Value<String?> name,
      Value<String?> icon,
      Value<int?> ownerId,
      Value<bool?> isGroup,
      Value<String?> lastMessageId,
      Value<int?> lastMessageAt,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });
typedef $DmChannelUpdateCompanionBuilder =
    DmChannelCompanion Function({
      Value<int> id,
      Value<String?> name,
      Value<String?> icon,
      Value<int?> ownerId,
      Value<bool?> isGroup,
      Value<String?> lastMessageId,
      Value<int?> lastMessageAt,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });

class $DmChannelFilterComposer extends Composer<_$AppDatabase, DmChannel> {
  $DmChannelFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGroup => $composableBuilder(
    column: $table.isGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMessageId => $composableBuilder(
    column: $table.lastMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $DmChannelOrderingComposer extends Composer<_$AppDatabase, DmChannel> {
  $DmChannelOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGroup => $composableBuilder(
    column: $table.isGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMessageId => $composableBuilder(
    column: $table.lastMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $DmChannelAnnotationComposer extends Composer<_$AppDatabase, DmChannel> {
  $DmChannelAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<bool> get isGroup =>
      $composableBuilder(column: $table.isGroup, builder: (column) => column);

  GeneratedColumn<String> get lastMessageId => $composableBuilder(
    column: $table.lastMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $DmChannelTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          DmChannel,
          DmChannelData,
          $DmChannelFilterComposer,
          $DmChannelOrderingComposer,
          $DmChannelAnnotationComposer,
          $DmChannelCreateCompanionBuilder,
          $DmChannelUpdateCompanionBuilder,
          (
            DmChannelData,
            BaseReferences<_$AppDatabase, DmChannel, DmChannelData>,
          ),
          DmChannelData,
          PrefetchHooks Function()
        > {
  $DmChannelTableManager(_$AppDatabase db, DmChannel table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DmChannelFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DmChannelOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DmChannelAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> ownerId = const Value.absent(),
                Value<bool?> isGroup = const Value.absent(),
                Value<String?> lastMessageId = const Value.absent(),
                Value<int?> lastMessageAt = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => DmChannelCompanion(
                id: id,
                name: name,
                icon: icon,
                ownerId: ownerId,
                isGroup: isGroup,
                lastMessageId: lastMessageId,
                lastMessageAt: lastMessageAt,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> ownerId = const Value.absent(),
                Value<bool?> isGroup = const Value.absent(),
                Value<String?> lastMessageId = const Value.absent(),
                Value<int?> lastMessageAt = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => DmChannelCompanion.insert(
                id: id,
                name: name,
                icon: icon,
                ownerId: ownerId,
                isGroup: isGroup,
                lastMessageId: lastMessageId,
                lastMessageAt: lastMessageAt,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DmChannelProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      DmChannel,
      DmChannelData,
      $DmChannelFilterComposer,
      $DmChannelOrderingComposer,
      $DmChannelAnnotationComposer,
      $DmChannelCreateCompanionBuilder,
      $DmChannelUpdateCompanionBuilder,
      (DmChannelData, BaseReferences<_$AppDatabase, DmChannel, DmChannelData>),
      DmChannelData,
      PrefetchHooks Function()
    >;
typedef $DmParticipantCreateCompanionBuilder =
    DmParticipantCompanion Function({
      Value<int> id,
      required int dmChannelId,
      required int userId,
      Value<String?> lastReadMessageId,
      Value<int> joinedAt,
      Value<int> updatedAt,
    });
typedef $DmParticipantUpdateCompanionBuilder =
    DmParticipantCompanion Function({
      Value<int> id,
      Value<int> dmChannelId,
      Value<int> userId,
      Value<String?> lastReadMessageId,
      Value<int> joinedAt,
      Value<int> updatedAt,
    });

class $DmParticipantFilterComposer
    extends Composer<_$AppDatabase, DmParticipant> {
  $DmParticipantFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dmChannelId => $composableBuilder(
    column: $table.dmChannelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastReadMessageId => $composableBuilder(
    column: $table.lastReadMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $DmParticipantOrderingComposer
    extends Composer<_$AppDatabase, DmParticipant> {
  $DmParticipantOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dmChannelId => $composableBuilder(
    column: $table.dmChannelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastReadMessageId => $composableBuilder(
    column: $table.lastReadMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $DmParticipantAnnotationComposer
    extends Composer<_$AppDatabase, DmParticipant> {
  $DmParticipantAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dmChannelId => $composableBuilder(
    column: $table.dmChannelId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get lastReadMessageId => $composableBuilder(
    column: $table.lastReadMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $DmParticipantTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          DmParticipant,
          DmParticipantData,
          $DmParticipantFilterComposer,
          $DmParticipantOrderingComposer,
          $DmParticipantAnnotationComposer,
          $DmParticipantCreateCompanionBuilder,
          $DmParticipantUpdateCompanionBuilder,
          (
            DmParticipantData,
            BaseReferences<_$AppDatabase, DmParticipant, DmParticipantData>,
          ),
          DmParticipantData,
          PrefetchHooks Function()
        > {
  $DmParticipantTableManager(_$AppDatabase db, DmParticipant table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DmParticipantFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DmParticipantOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DmParticipantAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dmChannelId = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String?> lastReadMessageId = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => DmParticipantCompanion(
                id: id,
                dmChannelId: dmChannelId,
                userId: userId,
                lastReadMessageId: lastReadMessageId,
                joinedAt: joinedAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int dmChannelId,
                required int userId,
                Value<String?> lastReadMessageId = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => DmParticipantCompanion.insert(
                id: id,
                dmChannelId: dmChannelId,
                userId: userId,
                lastReadMessageId: lastReadMessageId,
                joinedAt: joinedAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DmParticipantProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      DmParticipant,
      DmParticipantData,
      $DmParticipantFilterComposer,
      $DmParticipantOrderingComposer,
      $DmParticipantAnnotationComposer,
      $DmParticipantCreateCompanionBuilder,
      $DmParticipantUpdateCompanionBuilder,
      (
        DmParticipantData,
        BaseReferences<_$AppDatabase, DmParticipant, DmParticipantData>,
      ),
      DmParticipantData,
      PrefetchHooks Function()
    >;
typedef $MessageCreateCompanionBuilder =
    MessageCompanion Function({
      Value<String?> id,
      Value<int?> channelId,
      Value<int?> reciverId,
      required int senderId,
      Value<int?> replyToMessageId,
      required String content,
      Value<String?> messageType,
      Value<bool> isRead,
      Value<bool> isDelivered,
      Value<bool?> isEdited,
      Value<bool?> isPinned,
      Value<bool?> mentionEveryone,
      Value<bool?> isDeleted,
      Value<int?> editedAt,
      Value<int> createdAt,
      Value<int> rowid,
    });
typedef $MessageUpdateCompanionBuilder =
    MessageCompanion Function({
      Value<String?> id,
      Value<int?> channelId,
      Value<int?> reciverId,
      Value<int> senderId,
      Value<int?> replyToMessageId,
      Value<String> content,
      Value<String?> messageType,
      Value<bool> isRead,
      Value<bool> isDelivered,
      Value<bool?> isEdited,
      Value<bool?> isPinned,
      Value<bool?> mentionEveryone,
      Value<bool?> isDeleted,
      Value<int?> editedAt,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $MessageFilterComposer extends Composer<_$AppDatabase, Message> {
  $MessageFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reciverId => $composableBuilder(
    column: $table.reciverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get senderId => $composableBuilder(
    column: $table.senderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replyToMessageId => $composableBuilder(
    column: $table.replyToMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageType => $composableBuilder(
    column: $table.messageType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDelivered => $composableBuilder(
    column: $table.isDelivered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEdited => $composableBuilder(
    column: $table.isEdited,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPinned => $composableBuilder(
    column: $table.isPinned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get mentionEveryone => $composableBuilder(
    column: $table.mentionEveryone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $MessageOrderingComposer extends Composer<_$AppDatabase, Message> {
  $MessageOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reciverId => $composableBuilder(
    column: $table.reciverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get senderId => $composableBuilder(
    column: $table.senderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replyToMessageId => $composableBuilder(
    column: $table.replyToMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageType => $composableBuilder(
    column: $table.messageType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDelivered => $composableBuilder(
    column: $table.isDelivered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEdited => $composableBuilder(
    column: $table.isEdited,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPinned => $composableBuilder(
    column: $table.isPinned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mentionEveryone => $composableBuilder(
    column: $table.mentionEveryone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MessageAnnotationComposer extends Composer<_$AppDatabase, Message> {
  $MessageAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<int> get reciverId =>
      $composableBuilder(column: $table.reciverId, builder: (column) => column);

  GeneratedColumn<int> get senderId =>
      $composableBuilder(column: $table.senderId, builder: (column) => column);

  GeneratedColumn<int> get replyToMessageId => $composableBuilder(
    column: $table.replyToMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get messageType => $composableBuilder(
    column: $table.messageType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<bool> get isDelivered => $composableBuilder(
    column: $table.isDelivered,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEdited =>
      $composableBuilder(column: $table.isEdited, builder: (column) => column);

  GeneratedColumn<bool> get isPinned =>
      $composableBuilder(column: $table.isPinned, builder: (column) => column);

  GeneratedColumn<bool> get mentionEveryone => $composableBuilder(
    column: $table.mentionEveryone,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get editedAt =>
      $composableBuilder(column: $table.editedAt, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $MessageTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Message,
          MessageData,
          $MessageFilterComposer,
          $MessageOrderingComposer,
          $MessageAnnotationComposer,
          $MessageCreateCompanionBuilder,
          $MessageUpdateCompanionBuilder,
          (MessageData, BaseReferences<_$AppDatabase, Message, MessageData>),
          MessageData,
          PrefetchHooks Function()
        > {
  $MessageTableManager(_$AppDatabase db, Message table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MessageFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MessageOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MessageAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<int?> channelId = const Value.absent(),
                Value<int?> reciverId = const Value.absent(),
                Value<int> senderId = const Value.absent(),
                Value<int?> replyToMessageId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> messageType = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<bool> isDelivered = const Value.absent(),
                Value<bool?> isEdited = const Value.absent(),
                Value<bool?> isPinned = const Value.absent(),
                Value<bool?> mentionEveryone = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int?> editedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessageCompanion(
                id: id,
                channelId: channelId,
                reciverId: reciverId,
                senderId: senderId,
                replyToMessageId: replyToMessageId,
                content: content,
                messageType: messageType,
                isRead: isRead,
                isDelivered: isDelivered,
                isEdited: isEdited,
                isPinned: isPinned,
                mentionEveryone: mentionEveryone,
                isDeleted: isDeleted,
                editedAt: editedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<int?> channelId = const Value.absent(),
                Value<int?> reciverId = const Value.absent(),
                required int senderId,
                Value<int?> replyToMessageId = const Value.absent(),
                required String content,
                Value<String?> messageType = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<bool> isDelivered = const Value.absent(),
                Value<bool?> isEdited = const Value.absent(),
                Value<bool?> isPinned = const Value.absent(),
                Value<bool?> mentionEveryone = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int?> editedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessageCompanion.insert(
                id: id,
                channelId: channelId,
                reciverId: reciverId,
                senderId: senderId,
                replyToMessageId: replyToMessageId,
                content: content,
                messageType: messageType,
                isRead: isRead,
                isDelivered: isDelivered,
                isEdited: isEdited,
                isPinned: isPinned,
                mentionEveryone: mentionEveryone,
                isDeleted: isDeleted,
                editedAt: editedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MessageProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Message,
      MessageData,
      $MessageFilterComposer,
      $MessageOrderingComposer,
      $MessageAnnotationComposer,
      $MessageCreateCompanionBuilder,
      $MessageUpdateCompanionBuilder,
      (MessageData, BaseReferences<_$AppDatabase, Message, MessageData>),
      MessageData,
      PrefetchHooks Function()
    >;
typedef $RoleCreateCompanionBuilder =
    RoleCompanion Function({
      Value<int> id,
      Value<int?> serverId,
      required String name,
      Value<String?> color,
      Value<bool?> hoist,
      Value<int?> position,
      Value<int?> permissions,
      Value<bool?> mentionable,
      Value<String?> icon,
      Value<String?> description,
      Value<bool?> isDefault,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $RoleUpdateCompanionBuilder =
    RoleCompanion Function({
      Value<int> id,
      Value<int?> serverId,
      Value<String> name,
      Value<String?> color,
      Value<bool?> hoist,
      Value<int?> position,
      Value<int?> permissions,
      Value<bool?> mentionable,
      Value<String?> icon,
      Value<String?> description,
      Value<bool?> isDefault,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $RoleFilterComposer extends Composer<_$AppDatabase, Role> {
  $RoleFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hoist => $composableBuilder(
    column: $table.hoist,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get permissions => $composableBuilder(
    column: $table.permissions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get mentionable => $composableBuilder(
    column: $table.mentionable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $RoleOrderingComposer extends Composer<_$AppDatabase, Role> {
  $RoleOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hoist => $composableBuilder(
    column: $table.hoist,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get permissions => $composableBuilder(
    column: $table.permissions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mentionable => $composableBuilder(
    column: $table.mentionable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $RoleAnnotationComposer extends Composer<_$AppDatabase, Role> {
  $RoleAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get hoist =>
      $composableBuilder(column: $table.hoist, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get permissions => $composableBuilder(
    column: $table.permissions,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get mentionable => $composableBuilder(
    column: $table.mentionable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $RoleTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Role,
          RoleData,
          $RoleFilterComposer,
          $RoleOrderingComposer,
          $RoleAnnotationComposer,
          $RoleCreateCompanionBuilder,
          $RoleUpdateCompanionBuilder,
          (RoleData, BaseReferences<_$AppDatabase, Role, RoleData>),
          RoleData,
          PrefetchHooks Function()
        > {
  $RoleTableManager(_$AppDatabase db, Role table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RoleFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RoleOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RoleAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<bool?> hoist = const Value.absent(),
                Value<int?> position = const Value.absent(),
                Value<int?> permissions = const Value.absent(),
                Value<bool?> mentionable = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool?> isDefault = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => RoleCompanion(
                id: id,
                serverId: serverId,
                name: name,
                color: color,
                hoist: hoist,
                position: position,
                permissions: permissions,
                mentionable: mentionable,
                icon: icon,
                description: description,
                isDefault: isDefault,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                required String name,
                Value<String?> color = const Value.absent(),
                Value<bool?> hoist = const Value.absent(),
                Value<int?> position = const Value.absent(),
                Value<int?> permissions = const Value.absent(),
                Value<bool?> mentionable = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool?> isDefault = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => RoleCompanion.insert(
                id: id,
                serverId: serverId,
                name: name,
                color: color,
                hoist: hoist,
                position: position,
                permissions: permissions,
                mentionable: mentionable,
                icon: icon,
                description: description,
                isDefault: isDefault,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $RoleProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Role,
      RoleData,
      $RoleFilterComposer,
      $RoleOrderingComposer,
      $RoleAnnotationComposer,
      $RoleCreateCompanionBuilder,
      $RoleUpdateCompanionBuilder,
      (RoleData, BaseReferences<_$AppDatabase, Role, RoleData>),
      RoleData,
      PrefetchHooks Function()
    >;
typedef $MessageMentionCreateCompanionBuilder =
    MessageMentionCompanion Function({
      Value<int> id,
      required String messageId,
      Value<int?> userId,
      Value<int?> roleId,
      Value<int> createdAt,
    });
typedef $MessageMentionUpdateCompanionBuilder =
    MessageMentionCompanion Function({
      Value<int> id,
      Value<String> messageId,
      Value<int?> userId,
      Value<int?> roleId,
      Value<int> createdAt,
    });

class $MessageMentionFilterComposer
    extends Composer<_$AppDatabase, MessageMention> {
  $MessageMentionFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get roleId => $composableBuilder(
    column: $table.roleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $MessageMentionOrderingComposer
    extends Composer<_$AppDatabase, MessageMention> {
  $MessageMentionOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get roleId => $composableBuilder(
    column: $table.roleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MessageMentionAnnotationComposer
    extends Composer<_$AppDatabase, MessageMention> {
  $MessageMentionAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageId =>
      $composableBuilder(column: $table.messageId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get roleId =>
      $composableBuilder(column: $table.roleId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $MessageMentionTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          MessageMention,
          MessageMentionData,
          $MessageMentionFilterComposer,
          $MessageMentionOrderingComposer,
          $MessageMentionAnnotationComposer,
          $MessageMentionCreateCompanionBuilder,
          $MessageMentionUpdateCompanionBuilder,
          (
            MessageMentionData,
            BaseReferences<_$AppDatabase, MessageMention, MessageMentionData>,
          ),
          MessageMentionData,
          PrefetchHooks Function()
        > {
  $MessageMentionTableManager(_$AppDatabase db, MessageMention table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MessageMentionFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MessageMentionOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MessageMentionAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> messageId = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<int?> roleId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MessageMentionCompanion(
                id: id,
                messageId: messageId,
                userId: userId,
                roleId: roleId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String messageId,
                Value<int?> userId = const Value.absent(),
                Value<int?> roleId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MessageMentionCompanion.insert(
                id: id,
                messageId: messageId,
                userId: userId,
                roleId: roleId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MessageMentionProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      MessageMention,
      MessageMentionData,
      $MessageMentionFilterComposer,
      $MessageMentionOrderingComposer,
      $MessageMentionAnnotationComposer,
      $MessageMentionCreateCompanionBuilder,
      $MessageMentionUpdateCompanionBuilder,
      (
        MessageMentionData,
        BaseReferences<_$AppDatabase, MessageMention, MessageMentionData>,
      ),
      MessageMentionData,
      PrefetchHooks Function()
    >;
typedef $MessageReactionCreateCompanionBuilder =
    MessageReactionCompanion Function({
      Value<int> id,
      required String messageId,
      required int userId,
      required String emoji,
      Value<String?> emojiId,
      Value<int> createdAt,
    });
typedef $MessageReactionUpdateCompanionBuilder =
    MessageReactionCompanion Function({
      Value<int> id,
      Value<String> messageId,
      Value<int> userId,
      Value<String> emoji,
      Value<String?> emojiId,
      Value<int> createdAt,
    });

class $MessageReactionFilterComposer
    extends Composer<_$AppDatabase, MessageReaction> {
  $MessageReactionFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emojiId => $composableBuilder(
    column: $table.emojiId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $MessageReactionOrderingComposer
    extends Composer<_$AppDatabase, MessageReaction> {
  $MessageReactionOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emojiId => $composableBuilder(
    column: $table.emojiId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MessageReactionAnnotationComposer
    extends Composer<_$AppDatabase, MessageReaction> {
  $MessageReactionAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageId =>
      $composableBuilder(column: $table.messageId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get emojiId =>
      $composableBuilder(column: $table.emojiId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $MessageReactionTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          MessageReaction,
          MessageReactionData,
          $MessageReactionFilterComposer,
          $MessageReactionOrderingComposer,
          $MessageReactionAnnotationComposer,
          $MessageReactionCreateCompanionBuilder,
          $MessageReactionUpdateCompanionBuilder,
          (
            MessageReactionData,
            BaseReferences<_$AppDatabase, MessageReaction, MessageReactionData>,
          ),
          MessageReactionData,
          PrefetchHooks Function()
        > {
  $MessageReactionTableManager(_$AppDatabase db, MessageReaction table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MessageReactionFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MessageReactionOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MessageReactionAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> messageId = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String> emoji = const Value.absent(),
                Value<String?> emojiId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MessageReactionCompanion(
                id: id,
                messageId: messageId,
                userId: userId,
                emoji: emoji,
                emojiId: emojiId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String messageId,
                required int userId,
                required String emoji,
                Value<String?> emojiId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MessageReactionCompanion.insert(
                id: id,
                messageId: messageId,
                userId: userId,
                emoji: emoji,
                emojiId: emojiId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MessageReactionProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      MessageReaction,
      MessageReactionData,
      $MessageReactionFilterComposer,
      $MessageReactionOrderingComposer,
      $MessageReactionAnnotationComposer,
      $MessageReactionCreateCompanionBuilder,
      $MessageReactionUpdateCompanionBuilder,
      (
        MessageReactionData,
        BaseReferences<_$AppDatabase, MessageReaction, MessageReactionData>,
      ),
      MessageReactionData,
      PrefetchHooks Function()
    >;
typedef $MessageAttachmentCreateCompanionBuilder =
    MessageAttachmentCompanion Function({
      Value<int> id,
      required String messageId,
      required String fileUrl,
      required String fileName,
      required String fileType,
      required int fileSize,
      Value<int?> width,
      Value<int?> height,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });
typedef $MessageAttachmentUpdateCompanionBuilder =
    MessageAttachmentCompanion Function({
      Value<int> id,
      Value<String> messageId,
      Value<String> fileUrl,
      Value<String> fileName,
      Value<String> fileType,
      Value<int> fileSize,
      Value<int?> width,
      Value<int?> height,
      Value<bool?> isDeleted,
      Value<int> createdAt,
    });

class $MessageAttachmentFilterComposer
    extends Composer<_$AppDatabase, MessageAttachment> {
  $MessageAttachmentFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileUrl => $composableBuilder(
    column: $table.fileUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileType => $composableBuilder(
    column: $table.fileType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $MessageAttachmentOrderingComposer
    extends Composer<_$AppDatabase, MessageAttachment> {
  $MessageAttachmentOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileUrl => $composableBuilder(
    column: $table.fileUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileType => $composableBuilder(
    column: $table.fileType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MessageAttachmentAnnotationComposer
    extends Composer<_$AppDatabase, MessageAttachment> {
  $MessageAttachmentAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageId =>
      $composableBuilder(column: $table.messageId, builder: (column) => column);

  GeneratedColumn<String> get fileUrl =>
      $composableBuilder(column: $table.fileUrl, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get fileType =>
      $composableBuilder(column: $table.fileType, builder: (column) => column);

  GeneratedColumn<int> get fileSize =>
      $composableBuilder(column: $table.fileSize, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $MessageAttachmentTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          MessageAttachment,
          MessageAttachmentData,
          $MessageAttachmentFilterComposer,
          $MessageAttachmentOrderingComposer,
          $MessageAttachmentAnnotationComposer,
          $MessageAttachmentCreateCompanionBuilder,
          $MessageAttachmentUpdateCompanionBuilder,
          (
            MessageAttachmentData,
            BaseReferences<
              _$AppDatabase,
              MessageAttachment,
              MessageAttachmentData
            >,
          ),
          MessageAttachmentData,
          PrefetchHooks Function()
        > {
  $MessageAttachmentTableManager(_$AppDatabase db, MessageAttachment table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MessageAttachmentFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MessageAttachmentOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MessageAttachmentAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> messageId = const Value.absent(),
                Value<String> fileUrl = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> fileType = const Value.absent(),
                Value<int> fileSize = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MessageAttachmentCompanion(
                id: id,
                messageId: messageId,
                fileUrl: fileUrl,
                fileName: fileName,
                fileType: fileType,
                fileSize: fileSize,
                width: width,
                height: height,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String messageId,
                required String fileUrl,
                required String fileName,
                required String fileType,
                required int fileSize,
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MessageAttachmentCompanion.insert(
                id: id,
                messageId: messageId,
                fileUrl: fileUrl,
                fileName: fileName,
                fileType: fileType,
                fileSize: fileSize,
                width: width,
                height: height,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MessageAttachmentProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      MessageAttachment,
      MessageAttachmentData,
      $MessageAttachmentFilterComposer,
      $MessageAttachmentOrderingComposer,
      $MessageAttachmentAnnotationComposer,
      $MessageAttachmentCreateCompanionBuilder,
      $MessageAttachmentUpdateCompanionBuilder,
      (
        MessageAttachmentData,
        BaseReferences<_$AppDatabase, MessageAttachment, MessageAttachmentData>,
      ),
      MessageAttachmentData,
      PrefetchHooks Function()
    >;
typedef $ChannelPermissionCreateCompanionBuilder =
    ChannelPermissionCompanion Function({
      Value<int> id,
      required int channelId,
      Value<int?> roleId,
      Value<int?> userId,
      Value<int?> allowPermissions,
      Value<int?> denyPermissions,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $ChannelPermissionUpdateCompanionBuilder =
    ChannelPermissionCompanion Function({
      Value<int> id,
      Value<int> channelId,
      Value<int?> roleId,
      Value<int?> userId,
      Value<int?> allowPermissions,
      Value<int?> denyPermissions,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $ChannelPermissionFilterComposer
    extends Composer<_$AppDatabase, ChannelPermission> {
  $ChannelPermissionFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get roleId => $composableBuilder(
    column: $table.roleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get allowPermissions => $composableBuilder(
    column: $table.allowPermissions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get denyPermissions => $composableBuilder(
    column: $table.denyPermissions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $ChannelPermissionOrderingComposer
    extends Composer<_$AppDatabase, ChannelPermission> {
  $ChannelPermissionOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get roleId => $composableBuilder(
    column: $table.roleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get allowPermissions => $composableBuilder(
    column: $table.allowPermissions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get denyPermissions => $composableBuilder(
    column: $table.denyPermissions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ChannelPermissionAnnotationComposer
    extends Composer<_$AppDatabase, ChannelPermission> {
  $ChannelPermissionAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<int> get roleId =>
      $composableBuilder(column: $table.roleId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get allowPermissions => $composableBuilder(
    column: $table.allowPermissions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get denyPermissions => $composableBuilder(
    column: $table.denyPermissions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $ChannelPermissionTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ChannelPermission,
          ChannelPermissionData,
          $ChannelPermissionFilterComposer,
          $ChannelPermissionOrderingComposer,
          $ChannelPermissionAnnotationComposer,
          $ChannelPermissionCreateCompanionBuilder,
          $ChannelPermissionUpdateCompanionBuilder,
          (
            ChannelPermissionData,
            BaseReferences<
              _$AppDatabase,
              ChannelPermission,
              ChannelPermissionData
            >,
          ),
          ChannelPermissionData,
          PrefetchHooks Function()
        > {
  $ChannelPermissionTableManager(_$AppDatabase db, ChannelPermission table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ChannelPermissionFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ChannelPermissionOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ChannelPermissionAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> channelId = const Value.absent(),
                Value<int?> roleId = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<int?> allowPermissions = const Value.absent(),
                Value<int?> denyPermissions = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ChannelPermissionCompanion(
                id: id,
                channelId: channelId,
                roleId: roleId,
                userId: userId,
                allowPermissions: allowPermissions,
                denyPermissions: denyPermissions,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int channelId,
                Value<int?> roleId = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<int?> allowPermissions = const Value.absent(),
                Value<int?> denyPermissions = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ChannelPermissionCompanion.insert(
                id: id,
                channelId: channelId,
                roleId: roleId,
                userId: userId,
                allowPermissions: allowPermissions,
                denyPermissions: denyPermissions,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ChannelPermissionProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ChannelPermission,
      ChannelPermissionData,
      $ChannelPermissionFilterComposer,
      $ChannelPermissionOrderingComposer,
      $ChannelPermissionAnnotationComposer,
      $ChannelPermissionCreateCompanionBuilder,
      $ChannelPermissionUpdateCompanionBuilder,
      (
        ChannelPermissionData,
        BaseReferences<_$AppDatabase, ChannelPermission, ChannelPermissionData>,
      ),
      ChannelPermissionData,
      PrefetchHooks Function()
    >;
typedef $ServerMemberCreateCompanionBuilder =
    ServerMemberCompanion Function({
      Value<int> id,
      required int serverId,
      required int userId,
      Value<String?> nickname,
      Value<int> joinedAt,
      Value<bool?> isMuted,
      Value<bool?> isDeafened,
      Value<int> updatedAt,
    });
typedef $ServerMemberUpdateCompanionBuilder =
    ServerMemberCompanion Function({
      Value<int> id,
      Value<int> serverId,
      Value<int> userId,
      Value<String?> nickname,
      Value<int> joinedAt,
      Value<bool?> isMuted,
      Value<bool?> isDeafened,
      Value<int> updatedAt,
    });

class $ServerMemberFilterComposer
    extends Composer<_$AppDatabase, ServerMember> {
  $ServerMemberFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMuted => $composableBuilder(
    column: $table.isMuted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeafened => $composableBuilder(
    column: $table.isDeafened,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $ServerMemberOrderingComposer
    extends Composer<_$AppDatabase, ServerMember> {
  $ServerMemberOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMuted => $composableBuilder(
    column: $table.isMuted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeafened => $composableBuilder(
    column: $table.isDeafened,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ServerMemberAnnotationComposer
    extends Composer<_$AppDatabase, ServerMember> {
  $ServerMemberAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get nickname =>
      $composableBuilder(column: $table.nickname, builder: (column) => column);

  GeneratedColumn<int> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);

  GeneratedColumn<bool> get isMuted =>
      $composableBuilder(column: $table.isMuted, builder: (column) => column);

  GeneratedColumn<bool> get isDeafened => $composableBuilder(
    column: $table.isDeafened,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $ServerMemberTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ServerMember,
          ServerMemberData,
          $ServerMemberFilterComposer,
          $ServerMemberOrderingComposer,
          $ServerMemberAnnotationComposer,
          $ServerMemberCreateCompanionBuilder,
          $ServerMemberUpdateCompanionBuilder,
          (
            ServerMemberData,
            BaseReferences<_$AppDatabase, ServerMember, ServerMemberData>,
          ),
          ServerMemberData,
          PrefetchHooks Function()
        > {
  $ServerMemberTableManager(_$AppDatabase db, ServerMember table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ServerMemberFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ServerMemberOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ServerMemberAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> serverId = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String?> nickname = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<bool?> isMuted = const Value.absent(),
                Value<bool?> isDeafened = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ServerMemberCompanion(
                id: id,
                serverId: serverId,
                userId: userId,
                nickname: nickname,
                joinedAt: joinedAt,
                isMuted: isMuted,
                isDeafened: isDeafened,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int serverId,
                required int userId,
                Value<String?> nickname = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<bool?> isMuted = const Value.absent(),
                Value<bool?> isDeafened = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ServerMemberCompanion.insert(
                id: id,
                serverId: serverId,
                userId: userId,
                nickname: nickname,
                joinedAt: joinedAt,
                isMuted: isMuted,
                isDeafened: isDeafened,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ServerMemberProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ServerMember,
      ServerMemberData,
      $ServerMemberFilterComposer,
      $ServerMemberOrderingComposer,
      $ServerMemberAnnotationComposer,
      $ServerMemberCreateCompanionBuilder,
      $ServerMemberUpdateCompanionBuilder,
      (
        ServerMemberData,
        BaseReferences<_$AppDatabase, ServerMember, ServerMemberData>,
      ),
      ServerMemberData,
      PrefetchHooks Function()
    >;
typedef $MemberRoleCreateCompanionBuilder =
    MemberRoleCompanion Function({
      Value<int> id,
      required int memberId,
      required int roleId,
      Value<int> assignedAt,
      Value<int> updatedAt,
    });
typedef $MemberRoleUpdateCompanionBuilder =
    MemberRoleCompanion Function({
      Value<int> id,
      Value<int> memberId,
      Value<int> roleId,
      Value<int> assignedAt,
      Value<int> updatedAt,
    });

class $MemberRoleFilterComposer extends Composer<_$AppDatabase, MemberRole> {
  $MemberRoleFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get roleId => $composableBuilder(
    column: $table.roleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $MemberRoleOrderingComposer extends Composer<_$AppDatabase, MemberRole> {
  $MemberRoleOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get roleId => $composableBuilder(
    column: $table.roleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MemberRoleAnnotationComposer
    extends Composer<_$AppDatabase, MemberRole> {
  $MemberRoleAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<int> get roleId =>
      $composableBuilder(column: $table.roleId, builder: (column) => column);

  GeneratedColumn<int> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $MemberRoleTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          MemberRole,
          MemberRoleData,
          $MemberRoleFilterComposer,
          $MemberRoleOrderingComposer,
          $MemberRoleAnnotationComposer,
          $MemberRoleCreateCompanionBuilder,
          $MemberRoleUpdateCompanionBuilder,
          (
            MemberRoleData,
            BaseReferences<_$AppDatabase, MemberRole, MemberRoleData>,
          ),
          MemberRoleData,
          PrefetchHooks Function()
        > {
  $MemberRoleTableManager(_$AppDatabase db, MemberRole table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MemberRoleFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MemberRoleOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MemberRoleAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> memberId = const Value.absent(),
                Value<int> roleId = const Value.absent(),
                Value<int> assignedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => MemberRoleCompanion(
                id: id,
                memberId: memberId,
                roleId: roleId,
                assignedAt: assignedAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int memberId,
                required int roleId,
                Value<int> assignedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => MemberRoleCompanion.insert(
                id: id,
                memberId: memberId,
                roleId: roleId,
                assignedAt: assignedAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MemberRoleProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      MemberRole,
      MemberRoleData,
      $MemberRoleFilterComposer,
      $MemberRoleOrderingComposer,
      $MemberRoleAnnotationComposer,
      $MemberRoleCreateCompanionBuilder,
      $MemberRoleUpdateCompanionBuilder,
      (
        MemberRoleData,
        BaseReferences<_$AppDatabase, MemberRole, MemberRoleData>,
      ),
      MemberRoleData,
      PrefetchHooks Function()
    >;
typedef $CounterCreateCompanionBuilder =
    CounterCompanion Function({Value<int?> id, Value<int?> value});
typedef $CounterUpdateCompanionBuilder =
    CounterCompanion Function({Value<int?> id, Value<int?> value});

class $CounterFilterComposer extends Composer<_$AppDatabase, Counter> {
  $CounterFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $CounterOrderingComposer extends Composer<_$AppDatabase, Counter> {
  $CounterOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $CounterAnnotationComposer extends Composer<_$AppDatabase, Counter> {
  $CounterAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $CounterTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Counter,
          CounterData,
          $CounterFilterComposer,
          $CounterOrderingComposer,
          $CounterAnnotationComposer,
          $CounterCreateCompanionBuilder,
          $CounterUpdateCompanionBuilder,
          (CounterData, BaseReferences<_$AppDatabase, Counter, CounterData>),
          CounterData,
          PrefetchHooks Function()
        > {
  $CounterTableManager(_$AppDatabase db, Counter table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CounterFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CounterOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CounterAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                Value<int?> value = const Value.absent(),
              }) => CounterCompanion(id: id, value: value),
          createCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                Value<int?> value = const Value.absent(),
              }) => CounterCompanion.insert(id: id, value: value),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $CounterProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Counter,
      CounterData,
      $CounterFilterComposer,
      $CounterOrderingComposer,
      $CounterAnnotationComposer,
      $CounterCreateCompanionBuilder,
      $CounterUpdateCompanionBuilder,
      (CounterData, BaseReferences<_$AppDatabase, Counter, CounterData>),
      CounterData,
      PrefetchHooks Function()
    >;
typedef $SyncCreateCompanionBuilder =
    SyncCompanion Function({
      Value<int> id,
      required String name,
      required double lastSync,
      required bool isSyned,
      required String status,
    });
typedef $SyncUpdateCompanionBuilder =
    SyncCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> lastSync,
      Value<bool> isSyned,
      Value<String> status,
    });

class $SyncFilterComposer extends Composer<_$AppDatabase, Sync> {
  $SyncFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastSync => $composableBuilder(
    column: $table.lastSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSyned => $composableBuilder(
    column: $table.isSyned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $SyncOrderingComposer extends Composer<_$AppDatabase, Sync> {
  $SyncOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastSync => $composableBuilder(
    column: $table.lastSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSyned => $composableBuilder(
    column: $table.isSyned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $SyncAnnotationComposer extends Composer<_$AppDatabase, Sync> {
  $SyncAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get lastSync =>
      $composableBuilder(column: $table.lastSync, builder: (column) => column);

  GeneratedColumn<bool> get isSyned =>
      $composableBuilder(column: $table.isSyned, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $SyncTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Sync,
          SyncData,
          $SyncFilterComposer,
          $SyncOrderingComposer,
          $SyncAnnotationComposer,
          $SyncCreateCompanionBuilder,
          $SyncUpdateCompanionBuilder,
          (SyncData, BaseReferences<_$AppDatabase, Sync, SyncData>),
          SyncData,
          PrefetchHooks Function()
        > {
  $SyncTableManager(_$AppDatabase db, Sync table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SyncFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SyncOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SyncAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> lastSync = const Value.absent(),
                Value<bool> isSyned = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => SyncCompanion(
                id: id,
                name: name,
                lastSync: lastSync,
                isSyned: isSyned,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double lastSync,
                required bool isSyned,
                required String status,
              }) => SyncCompanion.insert(
                id: id,
                name: name,
                lastSync: lastSync,
                isSyned: isSyned,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $SyncProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Sync,
      SyncData,
      $SyncFilterComposer,
      $SyncOrderingComposer,
      $SyncAnnotationComposer,
      $SyncCreateCompanionBuilder,
      $SyncUpdateCompanionBuilder,
      (SyncData, BaseReferences<_$AppDatabase, Sync, SyncData>),
      SyncData,
      PrefetchHooks Function()
    >;
typedef $TextGroupCreateCompanionBuilder =
    TextGroupCompanion Function({
      Value<int> id,
      required String channelId,
      required String topic,
      Value<int?> createdAt,
    });
typedef $TextGroupUpdateCompanionBuilder =
    TextGroupCompanion Function({
      Value<int> id,
      Value<String> channelId,
      Value<String> topic,
      Value<int?> createdAt,
    });

class $TextGroupFilterComposer extends Composer<_$AppDatabase, TextGroup> {
  $TextGroupFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $TextGroupOrderingComposer extends Composer<_$AppDatabase, TextGroup> {
  $TextGroupOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $TextGroupAnnotationComposer extends Composer<_$AppDatabase, TextGroup> {
  $TextGroupAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<String> get topic =>
      $composableBuilder(column: $table.topic, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $TextGroupTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          TextGroup,
          TextGroupData,
          $TextGroupFilterComposer,
          $TextGroupOrderingComposer,
          $TextGroupAnnotationComposer,
          $TextGroupCreateCompanionBuilder,
          $TextGroupUpdateCompanionBuilder,
          (
            TextGroupData,
            BaseReferences<_$AppDatabase, TextGroup, TextGroupData>,
          ),
          TextGroupData,
          PrefetchHooks Function()
        > {
  $TextGroupTableManager(_$AppDatabase db, TextGroup table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TextGroupFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TextGroupOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TextGroupAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> channelId = const Value.absent(),
                Value<String> topic = const Value.absent(),
                Value<int?> createdAt = const Value.absent(),
              }) => TextGroupCompanion(
                id: id,
                channelId: channelId,
                topic: topic,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String channelId,
                required String topic,
                Value<int?> createdAt = const Value.absent(),
              }) => TextGroupCompanion.insert(
                id: id,
                channelId: channelId,
                topic: topic,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $TextGroupProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      TextGroup,
      TextGroupData,
      $TextGroupFilterComposer,
      $TextGroupOrderingComposer,
      $TextGroupAnnotationComposer,
      $TextGroupCreateCompanionBuilder,
      $TextGroupUpdateCompanionBuilder,
      (TextGroupData, BaseReferences<_$AppDatabase, TextGroup, TextGroupData>),
      TextGroupData,
      PrefetchHooks Function()
    >;
typedef $PermissionCreateCompanionBuilder =
    PermissionCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $PermissionUpdateCompanionBuilder =
    PermissionCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $PermissionFilterComposer extends Composer<_$AppDatabase, Permission> {
  $PermissionFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $PermissionOrderingComposer extends Composer<_$AppDatabase, Permission> {
  $PermissionOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $PermissionAnnotationComposer
    extends Composer<_$AppDatabase, Permission> {
  $PermissionAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $PermissionTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Permission,
          PermissionData,
          $PermissionFilterComposer,
          $PermissionOrderingComposer,
          $PermissionAnnotationComposer,
          $PermissionCreateCompanionBuilder,
          $PermissionUpdateCompanionBuilder,
          (
            PermissionData,
            BaseReferences<_$AppDatabase, Permission, PermissionData>,
          ),
          PermissionData,
          PrefetchHooks Function()
        > {
  $PermissionTableManager(_$AppDatabase db, Permission table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PermissionFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PermissionOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PermissionAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => PermissionCompanion(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => PermissionCompanion.insert(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $PermissionProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Permission,
      PermissionData,
      $PermissionFilterComposer,
      $PermissionOrderingComposer,
      $PermissionAnnotationComposer,
      $PermissionCreateCompanionBuilder,
      $PermissionUpdateCompanionBuilder,
      (
        PermissionData,
        BaseReferences<_$AppDatabase, Permission, PermissionData>,
      ),
      PermissionData,
      PrefetchHooks Function()
    >;
typedef $ChannelMemberCreateCompanionBuilder =
    ChannelMemberCompanion Function({
      Value<int> id,
      required int channelId,
      required int userId,
      required String role,
      Value<int> joinedAt,
    });
typedef $ChannelMemberUpdateCompanionBuilder =
    ChannelMemberCompanion Function({
      Value<int> id,
      Value<int> channelId,
      Value<int> userId,
      Value<String> role,
      Value<int> joinedAt,
    });

class $ChannelMemberFilterComposer
    extends Composer<_$AppDatabase, ChannelMember> {
  $ChannelMemberFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $ChannelMemberOrderingComposer
    extends Composer<_$AppDatabase, ChannelMember> {
  $ChannelMemberOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ChannelMemberAnnotationComposer
    extends Composer<_$AppDatabase, ChannelMember> {
  $ChannelMemberAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<int> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);
}

class $ChannelMemberTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ChannelMember,
          ChannelMemberData,
          $ChannelMemberFilterComposer,
          $ChannelMemberOrderingComposer,
          $ChannelMemberAnnotationComposer,
          $ChannelMemberCreateCompanionBuilder,
          $ChannelMemberUpdateCompanionBuilder,
          (
            ChannelMemberData,
            BaseReferences<_$AppDatabase, ChannelMember, ChannelMemberData>,
          ),
          ChannelMemberData,
          PrefetchHooks Function()
        > {
  $ChannelMemberTableManager(_$AppDatabase db, ChannelMember table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ChannelMemberFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ChannelMemberOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ChannelMemberAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> channelId = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
              }) => ChannelMemberCompanion(
                id: id,
                channelId: channelId,
                userId: userId,
                role: role,
                joinedAt: joinedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int channelId,
                required int userId,
                required String role,
                Value<int> joinedAt = const Value.absent(),
              }) => ChannelMemberCompanion.insert(
                id: id,
                channelId: channelId,
                userId: userId,
                role: role,
                joinedAt: joinedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ChannelMemberProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ChannelMember,
      ChannelMemberData,
      $ChannelMemberFilterComposer,
      $ChannelMemberOrderingComposer,
      $ChannelMemberAnnotationComposer,
      $ChannelMemberCreateCompanionBuilder,
      $ChannelMemberUpdateCompanionBuilder,
      (
        ChannelMemberData,
        BaseReferences<_$AppDatabase, ChannelMember, ChannelMemberData>,
      ),
      ChannelMemberData,
      PrefetchHooks Function()
    >;
typedef $VoiceChannelCreateCompanionBuilder =
    VoiceChannelCompanion Function({
      Value<int> id,
      required int channelId,
      Value<bool> isActive,
      Value<double?> startedAt,
      Value<double?> endedAt,
      Value<int> createdAt,
    });
typedef $VoiceChannelUpdateCompanionBuilder =
    VoiceChannelCompanion Function({
      Value<int> id,
      Value<int> channelId,
      Value<bool> isActive,
      Value<double?> startedAt,
      Value<double?> endedAt,
      Value<int> createdAt,
    });

class $VoiceChannelFilterComposer
    extends Composer<_$AppDatabase, VoiceChannel> {
  $VoiceChannelFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $VoiceChannelOrderingComposer
    extends Composer<_$AppDatabase, VoiceChannel> {
  $VoiceChannelOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $VoiceChannelAnnotationComposer
    extends Composer<_$AppDatabase, VoiceChannel> {
  $VoiceChannelAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<double> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<double> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $VoiceChannelTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          VoiceChannel,
          VoiceChannelData,
          $VoiceChannelFilterComposer,
          $VoiceChannelOrderingComposer,
          $VoiceChannelAnnotationComposer,
          $VoiceChannelCreateCompanionBuilder,
          $VoiceChannelUpdateCompanionBuilder,
          (
            VoiceChannelData,
            BaseReferences<_$AppDatabase, VoiceChannel, VoiceChannelData>,
          ),
          VoiceChannelData,
          PrefetchHooks Function()
        > {
  $VoiceChannelTableManager(_$AppDatabase db, VoiceChannel table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $VoiceChannelFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $VoiceChannelOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $VoiceChannelAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> channelId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<double?> startedAt = const Value.absent(),
                Value<double?> endedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => VoiceChannelCompanion(
                id: id,
                channelId: channelId,
                isActive: isActive,
                startedAt: startedAt,
                endedAt: endedAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int channelId,
                Value<bool> isActive = const Value.absent(),
                Value<double?> startedAt = const Value.absent(),
                Value<double?> endedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => VoiceChannelCompanion.insert(
                id: id,
                channelId: channelId,
                isActive: isActive,
                startedAt: startedAt,
                endedAt: endedAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $VoiceChannelProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      VoiceChannel,
      VoiceChannelData,
      $VoiceChannelFilterComposer,
      $VoiceChannelOrderingComposer,
      $VoiceChannelAnnotationComposer,
      $VoiceChannelCreateCompanionBuilder,
      $VoiceChannelUpdateCompanionBuilder,
      (
        VoiceChannelData,
        BaseReferences<_$AppDatabase, VoiceChannel, VoiceChannelData>,
      ),
      VoiceChannelData,
      PrefetchHooks Function()
    >;
typedef $VoiceChatCreateCompanionBuilder =
    VoiceChatCompanion Function({
      Value<int> id,
      required int voiceChannelId,
      required int userId,
      required String chat,
      Value<int?> replayToMessageId,
      Value<int> joinedAt,
      Value<double?> leftAt,
      Value<int> createdAt,
    });
typedef $VoiceChatUpdateCompanionBuilder =
    VoiceChatCompanion Function({
      Value<int> id,
      Value<int> voiceChannelId,
      Value<int> userId,
      Value<String> chat,
      Value<int?> replayToMessageId,
      Value<int> joinedAt,
      Value<double?> leftAt,
      Value<int> createdAt,
    });

class $VoiceChatFilterComposer extends Composer<_$AppDatabase, VoiceChat> {
  $VoiceChatFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voiceChannelId => $composableBuilder(
    column: $table.voiceChannelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chat => $composableBuilder(
    column: $table.chat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replayToMessageId => $composableBuilder(
    column: $table.replayToMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get leftAt => $composableBuilder(
    column: $table.leftAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $VoiceChatOrderingComposer extends Composer<_$AppDatabase, VoiceChat> {
  $VoiceChatOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voiceChannelId => $composableBuilder(
    column: $table.voiceChannelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chat => $composableBuilder(
    column: $table.chat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replayToMessageId => $composableBuilder(
    column: $table.replayToMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get leftAt => $composableBuilder(
    column: $table.leftAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $VoiceChatAnnotationComposer extends Composer<_$AppDatabase, VoiceChat> {
  $VoiceChatAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get voiceChannelId => $composableBuilder(
    column: $table.voiceChannelId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get chat =>
      $composableBuilder(column: $table.chat, builder: (column) => column);

  GeneratedColumn<int> get replayToMessageId => $composableBuilder(
    column: $table.replayToMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);

  GeneratedColumn<double> get leftAt =>
      $composableBuilder(column: $table.leftAt, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $VoiceChatTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          VoiceChat,
          VoiceChatData,
          $VoiceChatFilterComposer,
          $VoiceChatOrderingComposer,
          $VoiceChatAnnotationComposer,
          $VoiceChatCreateCompanionBuilder,
          $VoiceChatUpdateCompanionBuilder,
          (
            VoiceChatData,
            BaseReferences<_$AppDatabase, VoiceChat, VoiceChatData>,
          ),
          VoiceChatData,
          PrefetchHooks Function()
        > {
  $VoiceChatTableManager(_$AppDatabase db, VoiceChat table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $VoiceChatFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $VoiceChatOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $VoiceChatAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> voiceChannelId = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String> chat = const Value.absent(),
                Value<int?> replayToMessageId = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<double?> leftAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => VoiceChatCompanion(
                id: id,
                voiceChannelId: voiceChannelId,
                userId: userId,
                chat: chat,
                replayToMessageId: replayToMessageId,
                joinedAt: joinedAt,
                leftAt: leftAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int voiceChannelId,
                required int userId,
                required String chat,
                Value<int?> replayToMessageId = const Value.absent(),
                Value<int> joinedAt = const Value.absent(),
                Value<double?> leftAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => VoiceChatCompanion.insert(
                id: id,
                voiceChannelId: voiceChannelId,
                userId: userId,
                chat: chat,
                replayToMessageId: replayToMessageId,
                joinedAt: joinedAt,
                leftAt: leftAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $VoiceChatProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      VoiceChat,
      VoiceChatData,
      $VoiceChatFilterComposer,
      $VoiceChatOrderingComposer,
      $VoiceChatAnnotationComposer,
      $VoiceChatCreateCompanionBuilder,
      $VoiceChatUpdateCompanionBuilder,
      (VoiceChatData, BaseReferences<_$AppDatabase, VoiceChat, VoiceChatData>),
      VoiceChatData,
      PrefetchHooks Function()
    >;
typedef $TextChannelCreateCompanionBuilder =
    TextChannelCompanion Function({
      Value<int> id,
      Value<int?> groupId,
      Value<String?> topic,
      Value<bool> isArchived,
      Value<double?> archivedAt,
      Value<int> createdAt,
    });
typedef $TextChannelUpdateCompanionBuilder =
    TextChannelCompanion Function({
      Value<int> id,
      Value<int?> groupId,
      Value<String?> topic,
      Value<bool> isArchived,
      Value<double?> archivedAt,
      Value<int> createdAt,
    });

class $TextChannelFilterComposer extends Composer<_$AppDatabase, TextChannel> {
  $TextChannelFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $TextChannelOrderingComposer
    extends Composer<_$AppDatabase, TextChannel> {
  $TextChannelOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $TextChannelAnnotationComposer
    extends Composer<_$AppDatabase, TextChannel> {
  $TextChannelAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get topic =>
      $composableBuilder(column: $table.topic, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<double> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $TextChannelTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          TextChannel,
          TextChannelData,
          $TextChannelFilterComposer,
          $TextChannelOrderingComposer,
          $TextChannelAnnotationComposer,
          $TextChannelCreateCompanionBuilder,
          $TextChannelUpdateCompanionBuilder,
          (
            TextChannelData,
            BaseReferences<_$AppDatabase, TextChannel, TextChannelData>,
          ),
          TextChannelData,
          PrefetchHooks Function()
        > {
  $TextChannelTableManager(_$AppDatabase db, TextChannel table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TextChannelFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TextChannelOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TextChannelAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<String?> topic = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<double?> archivedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => TextChannelCompanion(
                id: id,
                groupId: groupId,
                topic: topic,
                isArchived: isArchived,
                archivedAt: archivedAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<String?> topic = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<double?> archivedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => TextChannelCompanion.insert(
                id: id,
                groupId: groupId,
                topic: topic,
                isArchived: isArchived,
                archivedAt: archivedAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $TextChannelProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      TextChannel,
      TextChannelData,
      $TextChannelFilterComposer,
      $TextChannelOrderingComposer,
      $TextChannelAnnotationComposer,
      $TextChannelCreateCompanionBuilder,
      $TextChannelUpdateCompanionBuilder,
      (
        TextChannelData,
        BaseReferences<_$AppDatabase, TextChannel, TextChannelData>,
      ),
      TextChannelData,
      PrefetchHooks Function()
    >;
typedef $TextMessageCreateCompanionBuilder =
    TextMessageCompanion Function({
      Value<int> id,
      required int textChannelId,
      required int senderId,
      Value<int?> replyToMessageId,
      required String content,
      Value<int> sentAt,
      Value<bool> isEdited,
      Value<int> createdAt,
    });
typedef $TextMessageUpdateCompanionBuilder =
    TextMessageCompanion Function({
      Value<int> id,
      Value<int> textChannelId,
      Value<int> senderId,
      Value<int?> replyToMessageId,
      Value<String> content,
      Value<int> sentAt,
      Value<bool> isEdited,
      Value<int> createdAt,
    });

class $TextMessageFilterComposer extends Composer<_$AppDatabase, TextMessage> {
  $TextMessageFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get textChannelId => $composableBuilder(
    column: $table.textChannelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get senderId => $composableBuilder(
    column: $table.senderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replyToMessageId => $composableBuilder(
    column: $table.replyToMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEdited => $composableBuilder(
    column: $table.isEdited,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $TextMessageOrderingComposer
    extends Composer<_$AppDatabase, TextMessage> {
  $TextMessageOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get textChannelId => $composableBuilder(
    column: $table.textChannelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get senderId => $composableBuilder(
    column: $table.senderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replyToMessageId => $composableBuilder(
    column: $table.replyToMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEdited => $composableBuilder(
    column: $table.isEdited,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $TextMessageAnnotationComposer
    extends Composer<_$AppDatabase, TextMessage> {
  $TextMessageAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get textChannelId => $composableBuilder(
    column: $table.textChannelId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get senderId =>
      $composableBuilder(column: $table.senderId, builder: (column) => column);

  GeneratedColumn<int> get replyToMessageId => $composableBuilder(
    column: $table.replyToMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get sentAt =>
      $composableBuilder(column: $table.sentAt, builder: (column) => column);

  GeneratedColumn<bool> get isEdited =>
      $composableBuilder(column: $table.isEdited, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $TextMessageTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          TextMessage,
          TextMessageData,
          $TextMessageFilterComposer,
          $TextMessageOrderingComposer,
          $TextMessageAnnotationComposer,
          $TextMessageCreateCompanionBuilder,
          $TextMessageUpdateCompanionBuilder,
          (
            TextMessageData,
            BaseReferences<_$AppDatabase, TextMessage, TextMessageData>,
          ),
          TextMessageData,
          PrefetchHooks Function()
        > {
  $TextMessageTableManager(_$AppDatabase db, TextMessage table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TextMessageFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TextMessageOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TextMessageAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> textChannelId = const Value.absent(),
                Value<int> senderId = const Value.absent(),
                Value<int?> replyToMessageId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> sentAt = const Value.absent(),
                Value<bool> isEdited = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => TextMessageCompanion(
                id: id,
                textChannelId: textChannelId,
                senderId: senderId,
                replyToMessageId: replyToMessageId,
                content: content,
                sentAt: sentAt,
                isEdited: isEdited,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int textChannelId,
                required int senderId,
                Value<int?> replyToMessageId = const Value.absent(),
                required String content,
                Value<int> sentAt = const Value.absent(),
                Value<bool> isEdited = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => TextMessageCompanion.insert(
                id: id,
                textChannelId: textChannelId,
                senderId: senderId,
                replyToMessageId: replyToMessageId,
                content: content,
                sentAt: sentAt,
                isEdited: isEdited,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $TextMessageProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      TextMessage,
      TextMessageData,
      $TextMessageFilterComposer,
      $TextMessageOrderingComposer,
      $TextMessageAnnotationComposer,
      $TextMessageCreateCompanionBuilder,
      $TextMessageUpdateCompanionBuilder,
      (
        TextMessageData,
        BaseReferences<_$AppDatabase, TextMessage, TextMessageData>,
      ),
      TextMessageData,
      PrefetchHooks Function()
    >;
typedef $FreindCreateCompanionBuilder =
    FreindCompanion Function({
      Value<int> id,
      Value<int?> userId,
      required int friendId,
      Value<String> status,
      Value<String?> aliasName,
      Value<bool> isAccepted,
      Value<bool> isBlocked,
      Value<bool> isFavorite,
      Value<bool> isRejected,
      Value<bool> isPending,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $FreindUpdateCompanionBuilder =
    FreindCompanion Function({
      Value<int> id,
      Value<int?> userId,
      Value<int> friendId,
      Value<String> status,
      Value<String?> aliasName,
      Value<bool> isAccepted,
      Value<bool> isBlocked,
      Value<bool> isFavorite,
      Value<bool> isRejected,
      Value<bool> isPending,
      Value<bool?> isDeleted,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $FreindFilterComposer extends Composer<_$AppDatabase, Freind> {
  $FreindFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendId => $composableBuilder(
    column: $table.friendId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aliasName => $composableBuilder(
    column: $table.aliasName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAccepted => $composableBuilder(
    column: $table.isAccepted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRejected => $composableBuilder(
    column: $table.isRejected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPending => $composableBuilder(
    column: $table.isPending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $FreindOrderingComposer extends Composer<_$AppDatabase, Freind> {
  $FreindOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendId => $composableBuilder(
    column: $table.friendId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aliasName => $composableBuilder(
    column: $table.aliasName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAccepted => $composableBuilder(
    column: $table.isAccepted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRejected => $composableBuilder(
    column: $table.isRejected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPending => $composableBuilder(
    column: $table.isPending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $FreindAnnotationComposer extends Composer<_$AppDatabase, Freind> {
  $FreindAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get friendId =>
      $composableBuilder(column: $table.friendId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get aliasName =>
      $composableBuilder(column: $table.aliasName, builder: (column) => column);

  GeneratedColumn<bool> get isAccepted => $composableBuilder(
    column: $table.isAccepted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBlocked =>
      $composableBuilder(column: $table.isBlocked, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRejected => $composableBuilder(
    column: $table.isRejected,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPending =>
      $composableBuilder(column: $table.isPending, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $FreindTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Freind,
          FreindData,
          $FreindFilterComposer,
          $FreindOrderingComposer,
          $FreindAnnotationComposer,
          $FreindCreateCompanionBuilder,
          $FreindUpdateCompanionBuilder,
          (FreindData, BaseReferences<_$AppDatabase, Freind, FreindData>),
          FreindData,
          PrefetchHooks Function()
        > {
  $FreindTableManager(_$AppDatabase db, Freind table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FreindFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FreindOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FreindAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<int> friendId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> aliasName = const Value.absent(),
                Value<bool> isAccepted = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isRejected = const Value.absent(),
                Value<bool> isPending = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => FreindCompanion(
                id: id,
                userId: userId,
                friendId: friendId,
                status: status,
                aliasName: aliasName,
                isAccepted: isAccepted,
                isBlocked: isBlocked,
                isFavorite: isFavorite,
                isRejected: isRejected,
                isPending: isPending,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                required int friendId,
                Value<String> status = const Value.absent(),
                Value<String?> aliasName = const Value.absent(),
                Value<bool> isAccepted = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isRejected = const Value.absent(),
                Value<bool> isPending = const Value.absent(),
                Value<bool?> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => FreindCompanion.insert(
                id: id,
                userId: userId,
                friendId: friendId,
                status: status,
                aliasName: aliasName,
                isAccepted: isAccepted,
                isBlocked: isBlocked,
                isFavorite: isFavorite,
                isRejected: isRejected,
                isPending: isPending,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $FreindProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Freind,
      FreindData,
      $FreindFilterComposer,
      $FreindOrderingComposer,
      $FreindAnnotationComposer,
      $FreindCreateCompanionBuilder,
      $FreindUpdateCompanionBuilder,
      (FreindData, BaseReferences<_$AppDatabase, Freind, FreindData>),
      FreindData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $UserTableManager get user => $UserTableManager(_db, _db.user);
  $ServerTableManager get server => $ServerTableManager(_db, _db.server);
  $AuditLogTableManager get auditLog =>
      $AuditLogTableManager(_db, _db.auditLog);
  $UserPresenceTableManager get userPresence =>
      $UserPresenceTableManager(_db, _db.userPresence);
  $ChannelTableManager get channel => $ChannelTableManager(_db, _db.channel);
  $VoiceStateTableManager get voiceState =>
      $VoiceStateTableManager(_db, _db.voiceState);
  $EmojiTableManager get emoji => $EmojiTableManager(_db, _db.emoji);
  $BanTableManager get ban => $BanTableManager(_db, _db.ban);
  $InviteTableManager get invite => $InviteTableManager(_db, _db.invite);
  $DmChannelTableManager get dmChannel =>
      $DmChannelTableManager(_db, _db.dmChannel);
  $DmParticipantTableManager get dmParticipant =>
      $DmParticipantTableManager(_db, _db.dmParticipant);
  $MessageTableManager get message => $MessageTableManager(_db, _db.message);
  $RoleTableManager get role => $RoleTableManager(_db, _db.role);
  $MessageMentionTableManager get messageMention =>
      $MessageMentionTableManager(_db, _db.messageMention);
  $MessageReactionTableManager get messageReaction =>
      $MessageReactionTableManager(_db, _db.messageReaction);
  $MessageAttachmentTableManager get messageAttachment =>
      $MessageAttachmentTableManager(_db, _db.messageAttachment);
  $ChannelPermissionTableManager get channelPermission =>
      $ChannelPermissionTableManager(_db, _db.channelPermission);
  $ServerMemberTableManager get serverMember =>
      $ServerMemberTableManager(_db, _db.serverMember);
  $MemberRoleTableManager get memberRole =>
      $MemberRoleTableManager(_db, _db.memberRole);
  $CounterTableManager get counter => $CounterTableManager(_db, _db.counter);
  $SyncTableManager get sync => $SyncTableManager(_db, _db.sync);
  $TextGroupTableManager get textGroup =>
      $TextGroupTableManager(_db, _db.textGroup);
  $PermissionTableManager get permission =>
      $PermissionTableManager(_db, _db.permission);
  $ChannelMemberTableManager get channelMember =>
      $ChannelMemberTableManager(_db, _db.channelMember);
  $VoiceChannelTableManager get voiceChannel =>
      $VoiceChannelTableManager(_db, _db.voiceChannel);
  $VoiceChatTableManager get voiceChat =>
      $VoiceChatTableManager(_db, _db.voiceChat);
  $TextChannelTableManager get textChannel =>
      $TextChannelTableManager(_db, _db.textChannel);
  $TextMessageTableManager get textMessage =>
      $TextMessageTableManager(_db, _db.textMessage);
  $FreindTableManager get freind => $FreindTableManager(_db, _db.freind);
}

class GetFreindsByIdResult {
  final int id;
  final int? userId;
  final int friendId;
  final String status;
  final String? aliasName;
  final bool isAccepted;
  final bool isBlocked;
  final bool isFavorite;
  final bool isRejected;
  final bool isPending;
  final bool? isDeleted;
  final int createdAt;
  final int updatedAt;
  final int? id1;
  final String? username;
  final String? email;
  final String? fullName;
  final String? profilePic;
  final String? accessToken;
  final String? refreshToken;
  final bool? isMain;
  final String? status1;
  final String? customStatus;
  final String? bio;
  final String? colorCode;
  final String? backgroundColor;
  final String? backgroundPic;
  final bool? isBot;
  final bool? isVerified;
  final bool? is2faEnabled;
  final bool? isDeleted1;
  final int? createdAt1;
  final int? updatedAt1;
  GetFreindsByIdResult({
    required this.id,
    this.userId,
    required this.friendId,
    required this.status,
    this.aliasName,
    required this.isAccepted,
    required this.isBlocked,
    required this.isFavorite,
    required this.isRejected,
    required this.isPending,
    this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
    this.id1,
    this.username,
    this.email,
    this.fullName,
    this.profilePic,
    this.accessToken,
    this.refreshToken,
    this.isMain,
    this.status1,
    this.customStatus,
    this.bio,
    this.colorCode,
    this.backgroundColor,
    this.backgroundPic,
    this.isBot,
    this.isVerified,
    this.is2faEnabled,
    this.isDeleted1,
    this.createdAt1,
    this.updatedAt1,
  });
}

class GetMessageUnreadTotalResult {
  final int? id;
  final String? username;
  final String? email;
  final String? fullName;
  final String? profilePic;
  final String? accessToken;
  final String? refreshToken;
  final bool? isMain;
  final String? status;
  final String? customStatus;
  final String? bio;
  final String? colorCode;
  final String? backgroundColor;
  final String? backgroundPic;
  final bool? isBot;
  final bool? isVerified;
  final bool? is2faEnabled;
  final bool? isDeleted;
  final int? createdAt;
  final int? updatedAt;
  final bool isRead;
  final int total;
  final int? lastMessageTime;
  GetMessageUnreadTotalResult({
    this.id,
    this.username,
    this.email,
    this.fullName,
    this.profilePic,
    this.accessToken,
    this.refreshToken,
    this.isMain,
    this.status,
    this.customStatus,
    this.bio,
    this.colorCode,
    this.backgroundColor,
    this.backgroundPic,
    this.isBot,
    this.isVerified,
    this.is2faEnabled,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    required this.isRead,
    required this.total,
    this.lastMessageTime,
  });
}
