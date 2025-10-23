// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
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
  RoleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoleData(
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
  Role createAlias(String alias) {
    return Role(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class RoleData extends DataClass implements Insertable<RoleData> {
  final int id;
  final String name;
  final String? description;
  final int createdAt;
  final int updatedAt;
  const RoleData({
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

  RoleCompanion toCompanion(bool nullToAbsent) {
    return RoleCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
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

  RoleData copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => RoleData(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  RoleData copyWithCompanion(RoleCompanion data) {
    return RoleData(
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
    return (StringBuffer('RoleData(')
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
      (other is RoleData &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RoleCompanion extends UpdateCompanion<RoleData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const RoleCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RoleCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<RoleData> custom({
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

  RoleCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return RoleCompanion(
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
    return (StringBuffer('RoleCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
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
    $customConstraints: 'DEFAULT (-1) NOT NULL',
    defaultValue: const CustomExpression('-1'),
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
    uniqueId,
    name,
    pic,
    position,
    description,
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
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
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
      uniqueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unique_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      pic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pic'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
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
  final String uniqueId;
  final String name;
  final String? pic;
  final int position;
  final String? description;
  final int? groupId;
  final int createdAt;
  final int updatedAt;
  const ChannelData({
    required this.id,
    required this.uniqueId,
    required this.name,
    this.pic,
    required this.position,
    this.description,
    this.groupId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['unique_id'] = Variable<String>(uniqueId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || pic != null) {
      map['pic'] = Variable<String>(pic);
    }
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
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
      uniqueId: Value(uniqueId),
      name: Value(name),
      pic: pic == null && nullToAbsent ? const Value.absent() : Value(pic),
      position: Value(position),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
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
      uniqueId: serializer.fromJson<String>(json['unique_id']),
      name: serializer.fromJson<String>(json['name']),
      pic: serializer.fromJson<String?>(json['pic']),
      position: serializer.fromJson<int>(json['position']),
      description: serializer.fromJson<String?>(json['description']),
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
      'unique_id': serializer.toJson<String>(uniqueId),
      'name': serializer.toJson<String>(name),
      'pic': serializer.toJson<String?>(pic),
      'position': serializer.toJson<int>(position),
      'description': serializer.toJson<String?>(description),
      'group_id': serializer.toJson<int?>(groupId),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  ChannelData copyWith({
    int? id,
    String? uniqueId,
    String? name,
    Value<String?> pic = const Value.absent(),
    int? position,
    Value<String?> description = const Value.absent(),
    Value<int?> groupId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => ChannelData(
    id: id ?? this.id,
    uniqueId: uniqueId ?? this.uniqueId,
    name: name ?? this.name,
    pic: pic.present ? pic.value : this.pic,
    position: position ?? this.position,
    description: description.present ? description.value : this.description,
    groupId: groupId.present ? groupId.value : this.groupId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ChannelData copyWithCompanion(ChannelCompanion data) {
    return ChannelData(
      id: data.id.present ? data.id.value : this.id,
      uniqueId: data.uniqueId.present ? data.uniqueId.value : this.uniqueId,
      name: data.name.present ? data.name.value : this.name,
      pic: data.pic.present ? data.pic.value : this.pic,
      position: data.position.present ? data.position.value : this.position,
      description: data.description.present
          ? data.description.value
          : this.description,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelData(')
          ..write('id: $id, ')
          ..write('uniqueId: $uniqueId, ')
          ..write('name: $name, ')
          ..write('pic: $pic, ')
          ..write('position: $position, ')
          ..write('description: $description, ')
          ..write('groupId: $groupId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uniqueId,
    name,
    pic,
    position,
    description,
    groupId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelData &&
          other.id == this.id &&
          other.uniqueId == this.uniqueId &&
          other.name == this.name &&
          other.pic == this.pic &&
          other.position == this.position &&
          other.description == this.description &&
          other.groupId == this.groupId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ChannelCompanion extends UpdateCompanion<ChannelData> {
  final Value<int> id;
  final Value<String> uniqueId;
  final Value<String> name;
  final Value<String?> pic;
  final Value<int> position;
  final Value<String?> description;
  final Value<int?> groupId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const ChannelCompanion({
    this.id = const Value.absent(),
    this.uniqueId = const Value.absent(),
    this.name = const Value.absent(),
    this.pic = const Value.absent(),
    this.position = const Value.absent(),
    this.description = const Value.absent(),
    this.groupId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ChannelCompanion.insert({
    this.id = const Value.absent(),
    required String uniqueId,
    required String name,
    this.pic = const Value.absent(),
    this.position = const Value.absent(),
    this.description = const Value.absent(),
    this.groupId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : uniqueId = Value(uniqueId),
       name = Value(name);
  static Insertable<ChannelData> custom({
    Expression<int>? id,
    Expression<String>? uniqueId,
    Expression<String>? name,
    Expression<String>? pic,
    Expression<int>? position,
    Expression<String>? description,
    Expression<int>? groupId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uniqueId != null) 'unique_id': uniqueId,
      if (name != null) 'name': name,
      if (pic != null) 'pic': pic,
      if (position != null) 'position': position,
      if (description != null) 'description': description,
      if (groupId != null) 'group_id': groupId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ChannelCompanion copyWith({
    Value<int>? id,
    Value<String>? uniqueId,
    Value<String>? name,
    Value<String?>? pic,
    Value<int>? position,
    Value<String?>? description,
    Value<int?>? groupId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return ChannelCompanion(
      id: id ?? this.id,
      uniqueId: uniqueId ?? this.uniqueId,
      name: name ?? this.name,
      pic: pic ?? this.pic,
      position: position ?? this.position,
      description: description ?? this.description,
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
    if (uniqueId.present) {
      map['unique_id'] = Variable<String>(uniqueId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (pic.present) {
      map['pic'] = Variable<String>(pic.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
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
          ..write('uniqueId: $uniqueId, ')
          ..write('name: $name, ')
          ..write('pic: $pic, ')
          ..write('position: $position, ')
          ..write('description: $description, ')
          ..write('groupId: $groupId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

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
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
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
  static const VerificationMeta _colorCodeMeta = const VerificationMeta(
    'colorCode',
  );
  late final GeneratedColumn<String> colorCode = GeneratedColumn<String>(
    'color_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'DEFAULT \'#FFFFFF\'',
    defaultValue: const CustomExpression('\'#FFFFFF\''),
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
    $customConstraints: 'DEFAULT \'white\'',
    defaultValue: const CustomExpression('\'white\''),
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
    $customConstraints: 'DEFAULT NULL',
    defaultValue: const CustomExpression('NULL'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    email,
    fullName,
    profilePic,
    isMain,
    status,
    bio,
    createdAt,
    updatedAt,
    colorCode,
    backgroundColor,
    backgroundPic,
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
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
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
      isMain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_main'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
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
  final bool isMain;
  final String status;
  final String? bio;
  final int createdAt;
  final int updatedAt;
  final String? colorCode;
  final String? backgroundColor;
  final String? backgroundPic;
  const UserData({
    required this.id,
    required this.username,
    required this.email,
    this.fullName,
    this.profilePic,
    required this.isMain,
    required this.status,
    this.bio,
    required this.createdAt,
    required this.updatedAt,
    this.colorCode,
    this.backgroundColor,
    this.backgroundPic,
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
    map['is_main'] = Variable<bool>(isMain);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || colorCode != null) {
      map['color_code'] = Variable<String>(colorCode);
    }
    if (!nullToAbsent || backgroundColor != null) {
      map['background_color'] = Variable<String>(backgroundColor);
    }
    if (!nullToAbsent || backgroundPic != null) {
      map['background_pic'] = Variable<String>(backgroundPic);
    }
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
      isMain: Value(isMain),
      status: Value(status),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      colorCode: colorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(colorCode),
      backgroundColor: backgroundColor == null && nullToAbsent
          ? const Value.absent()
          : Value(backgroundColor),
      backgroundPic: backgroundPic == null && nullToAbsent
          ? const Value.absent()
          : Value(backgroundPic),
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
      isMain: serializer.fromJson<bool>(json['is_main']),
      status: serializer.fromJson<String>(json['status']),
      bio: serializer.fromJson<String?>(json['bio']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      colorCode: serializer.fromJson<String?>(json['color_code']),
      backgroundColor: serializer.fromJson<String?>(json['background_color']),
      backgroundPic: serializer.fromJson<String?>(json['background_pic']),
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
      'is_main': serializer.toJson<bool>(isMain),
      'status': serializer.toJson<String>(status),
      'bio': serializer.toJson<String?>(bio),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'color_code': serializer.toJson<String?>(colorCode),
      'background_color': serializer.toJson<String?>(backgroundColor),
      'background_pic': serializer.toJson<String?>(backgroundPic),
    };
  }

  UserData copyWith({
    int? id,
    String? username,
    String? email,
    Value<String?> fullName = const Value.absent(),
    Value<String?> profilePic = const Value.absent(),
    bool? isMain,
    String? status,
    Value<String?> bio = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    Value<String?> colorCode = const Value.absent(),
    Value<String?> backgroundColor = const Value.absent(),
    Value<String?> backgroundPic = const Value.absent(),
  }) => UserData(
    id: id ?? this.id,
    username: username ?? this.username,
    email: email ?? this.email,
    fullName: fullName.present ? fullName.value : this.fullName,
    profilePic: profilePic.present ? profilePic.value : this.profilePic,
    isMain: isMain ?? this.isMain,
    status: status ?? this.status,
    bio: bio.present ? bio.value : this.bio,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    colorCode: colorCode.present ? colorCode.value : this.colorCode,
    backgroundColor: backgroundColor.present
        ? backgroundColor.value
        : this.backgroundColor,
    backgroundPic: backgroundPic.present
        ? backgroundPic.value
        : this.backgroundPic,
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
      isMain: data.isMain.present ? data.isMain.value : this.isMain,
      status: data.status.present ? data.status.value : this.status,
      bio: data.bio.present ? data.bio.value : this.bio,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      colorCode: data.colorCode.present ? data.colorCode.value : this.colorCode,
      backgroundColor: data.backgroundColor.present
          ? data.backgroundColor.value
          : this.backgroundColor,
      backgroundPic: data.backgroundPic.present
          ? data.backgroundPic.value
          : this.backgroundPic,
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
          ..write('isMain: $isMain, ')
          ..write('status: $status, ')
          ..write('bio: $bio, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('colorCode: $colorCode, ')
          ..write('backgroundColor: $backgroundColor, ')
          ..write('backgroundPic: $backgroundPic')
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
    isMain,
    status,
    bio,
    createdAt,
    updatedAt,
    colorCode,
    backgroundColor,
    backgroundPic,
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
          other.isMain == this.isMain &&
          other.status == this.status &&
          other.bio == this.bio &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.colorCode == this.colorCode &&
          other.backgroundColor == this.backgroundColor &&
          other.backgroundPic == this.backgroundPic);
}

class UserCompanion extends UpdateCompanion<UserData> {
  final Value<int> id;
  final Value<String> username;
  final Value<String> email;
  final Value<String?> fullName;
  final Value<String?> profilePic;
  final Value<bool> isMain;
  final Value<String> status;
  final Value<String?> bio;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String?> colorCode;
  final Value<String?> backgroundColor;
  final Value<String?> backgroundPic;
  const UserCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.email = const Value.absent(),
    this.fullName = const Value.absent(),
    this.profilePic = const Value.absent(),
    this.isMain = const Value.absent(),
    this.status = const Value.absent(),
    this.bio = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.backgroundColor = const Value.absent(),
    this.backgroundPic = const Value.absent(),
  });
  UserCompanion.insert({
    this.id = const Value.absent(),
    required String username,
    required String email,
    this.fullName = const Value.absent(),
    this.profilePic = const Value.absent(),
    this.isMain = const Value.absent(),
    this.status = const Value.absent(),
    this.bio = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.backgroundColor = const Value.absent(),
    this.backgroundPic = const Value.absent(),
  }) : username = Value(username),
       email = Value(email);
  static Insertable<UserData> custom({
    Expression<int>? id,
    Expression<String>? username,
    Expression<String>? email,
    Expression<String>? fullName,
    Expression<String>? profilePic,
    Expression<bool>? isMain,
    Expression<String>? status,
    Expression<String>? bio,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? colorCode,
    Expression<String>? backgroundColor,
    Expression<String>? backgroundPic,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (email != null) 'email': email,
      if (fullName != null) 'full_name': fullName,
      if (profilePic != null) 'profile_pic': profilePic,
      if (isMain != null) 'is_main': isMain,
      if (status != null) 'status': status,
      if (bio != null) 'bio': bio,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (colorCode != null) 'color_code': colorCode,
      if (backgroundColor != null) 'background_color': backgroundColor,
      if (backgroundPic != null) 'background_pic': backgroundPic,
    });
  }

  UserCompanion copyWith({
    Value<int>? id,
    Value<String>? username,
    Value<String>? email,
    Value<String?>? fullName,
    Value<String?>? profilePic,
    Value<bool>? isMain,
    Value<String>? status,
    Value<String?>? bio,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String?>? colorCode,
    Value<String?>? backgroundColor,
    Value<String?>? backgroundPic,
  }) {
    return UserCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      profilePic: profilePic ?? this.profilePic,
      isMain: isMain ?? this.isMain,
      status: status ?? this.status,
      bio: bio ?? this.bio,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      colorCode: colorCode ?? this.colorCode,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundPic: backgroundPic ?? this.backgroundPic,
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
    if (isMain.present) {
      map['is_main'] = Variable<bool>(isMain.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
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
          ..write('isMain: $isMain, ')
          ..write('status: $status, ')
          ..write('bio: $bio, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('colorCode: $colorCode, ')
          ..write('backgroundColor: $backgroundColor, ')
          ..write('backgroundPic: $backgroundPic')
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
    $customConstraints: 'NOT NULL UNIQUE REFERENCES user ON DELETE CASCADE',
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
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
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
    userId,
    friendId,
    isAccepted,
    isBlocked,
    isFavorite,
    isRejected,
    isPending,
    status,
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
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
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
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {userId, friendId},
  ];
  @override
  FreindData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FreindData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      ),
      friendId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friend_id'],
      )!,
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
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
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
  List<String> get customConstraints => const ['UNIQUE(user_id, friend_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class FreindData extends DataClass implements Insertable<FreindData> {
  final int? userId;
  final int friendId;
  final bool isAccepted;
  final bool isBlocked;
  final bool isFavorite;
  final bool isRejected;
  final bool isPending;
  final String status;
  final int createdAt;
  final int updatedAt;
  const FreindData({
    this.userId,
    required this.friendId,
    required this.isAccepted,
    required this.isBlocked,
    required this.isFavorite,
    required this.isRejected,
    required this.isPending,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    map['friend_id'] = Variable<int>(friendId);
    map['is_accepted'] = Variable<bool>(isAccepted);
    map['is_blocked'] = Variable<bool>(isBlocked);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['is_rejected'] = Variable<bool>(isRejected);
    map['is_pending'] = Variable<bool>(isPending);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FreindCompanion toCompanion(bool nullToAbsent) {
    return FreindCompanion(
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      friendId: Value(friendId),
      isAccepted: Value(isAccepted),
      isBlocked: Value(isBlocked),
      isFavorite: Value(isFavorite),
      isRejected: Value(isRejected),
      isPending: Value(isPending),
      status: Value(status),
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
      userId: serializer.fromJson<int?>(json['user_id']),
      friendId: serializer.fromJson<int>(json['friend_id']),
      isAccepted: serializer.fromJson<bool>(json['is_accepted']),
      isBlocked: serializer.fromJson<bool>(json['is_blocked']),
      isFavorite: serializer.fromJson<bool>(json['is_favorite']),
      isRejected: serializer.fromJson<bool>(json['is_rejected']),
      isPending: serializer.fromJson<bool>(json['is_pending']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'user_id': serializer.toJson<int?>(userId),
      'friend_id': serializer.toJson<int>(friendId),
      'is_accepted': serializer.toJson<bool>(isAccepted),
      'is_blocked': serializer.toJson<bool>(isBlocked),
      'is_favorite': serializer.toJson<bool>(isFavorite),
      'is_rejected': serializer.toJson<bool>(isRejected),
      'is_pending': serializer.toJson<bool>(isPending),
      'status': serializer.toJson<String>(status),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  FreindData copyWith({
    Value<int?> userId = const Value.absent(),
    int? friendId,
    bool? isAccepted,
    bool? isBlocked,
    bool? isFavorite,
    bool? isRejected,
    bool? isPending,
    String? status,
    int? createdAt,
    int? updatedAt,
  }) => FreindData(
    userId: userId.present ? userId.value : this.userId,
    friendId: friendId ?? this.friendId,
    isAccepted: isAccepted ?? this.isAccepted,
    isBlocked: isBlocked ?? this.isBlocked,
    isFavorite: isFavorite ?? this.isFavorite,
    isRejected: isRejected ?? this.isRejected,
    isPending: isPending ?? this.isPending,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FreindData copyWithCompanion(FreindCompanion data) {
    return FreindData(
      userId: data.userId.present ? data.userId.value : this.userId,
      friendId: data.friendId.present ? data.friendId.value : this.friendId,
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
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FreindData(')
          ..write('userId: $userId, ')
          ..write('friendId: $friendId, ')
          ..write('isAccepted: $isAccepted, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isRejected: $isRejected, ')
          ..write('isPending: $isPending, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    friendId,
    isAccepted,
    isBlocked,
    isFavorite,
    isRejected,
    isPending,
    status,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FreindData &&
          other.userId == this.userId &&
          other.friendId == this.friendId &&
          other.isAccepted == this.isAccepted &&
          other.isBlocked == this.isBlocked &&
          other.isFavorite == this.isFavorite &&
          other.isRejected == this.isRejected &&
          other.isPending == this.isPending &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FreindCompanion extends UpdateCompanion<FreindData> {
  final Value<int?> userId;
  final Value<int> friendId;
  final Value<bool> isAccepted;
  final Value<bool> isBlocked;
  final Value<bool> isFavorite;
  final Value<bool> isRejected;
  final Value<bool> isPending;
  final Value<String> status;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const FreindCompanion({
    this.userId = const Value.absent(),
    this.friendId = const Value.absent(),
    this.isAccepted = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isRejected = const Value.absent(),
    this.isPending = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FreindCompanion.insert({
    this.userId = const Value.absent(),
    required int friendId,
    this.isAccepted = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isRejected = const Value.absent(),
    this.isPending = const Value.absent(),
    required String status,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : friendId = Value(friendId),
       status = Value(status);
  static Insertable<FreindData> custom({
    Expression<int>? userId,
    Expression<int>? friendId,
    Expression<bool>? isAccepted,
    Expression<bool>? isBlocked,
    Expression<bool>? isFavorite,
    Expression<bool>? isRejected,
    Expression<bool>? isPending,
    Expression<String>? status,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (friendId != null) 'friend_id': friendId,
      if (isAccepted != null) 'is_accepted': isAccepted,
      if (isBlocked != null) 'is_blocked': isBlocked,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (isRejected != null) 'is_rejected': isRejected,
      if (isPending != null) 'is_pending': isPending,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FreindCompanion copyWith({
    Value<int?>? userId,
    Value<int>? friendId,
    Value<bool>? isAccepted,
    Value<bool>? isBlocked,
    Value<bool>? isFavorite,
    Value<bool>? isRejected,
    Value<bool>? isPending,
    Value<String>? status,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return FreindCompanion(
      userId: userId ?? this.userId,
      friendId: friendId ?? this.friendId,
      isAccepted: isAccepted ?? this.isAccepted,
      isBlocked: isBlocked ?? this.isBlocked,
      isFavorite: isFavorite ?? this.isFavorite,
      isRejected: isRejected ?? this.isRejected,
      isPending: isPending ?? this.isPending,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (friendId.present) {
      map['friend_id'] = Variable<int>(friendId.value);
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
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FreindCompanion(')
          ..write('userId: $userId, ')
          ..write('friendId: $friendId, ')
          ..write('isAccepted: $isAccepted, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isRejected: $isRejected, ')
          ..write('isPending: $isPending, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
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
  static const VerificationMeta _reciverIdMeta = const VerificationMeta(
    'reciverId',
  );
  late final GeneratedColumn<int> reciverId = GeneratedColumn<int>(
    'reciver_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES user ON DELETE CASCADE',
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
    reciverId,
    senderId,
    replyToMessageId,
    content,
    isRead,
    isDelivered,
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
    if (data.containsKey('reciver_id')) {
      context.handle(
        _reciverIdMeta,
        reciverId.isAcceptableOrUnknown(data['reciver_id']!, _reciverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reciverIdMeta);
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
      reciverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reciver_id'],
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
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isRead'],
      )!,
      isDelivered: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isDelivered'],
      )!,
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
  final int reciverId;
  final int senderId;
  final int? replyToMessageId;
  final String content;
  final bool isRead;
  final bool isDelivered;
  final int createdAt;
  const MessageData({
    this.id,
    required this.reciverId,
    required this.senderId,
    this.replyToMessageId,
    required this.content,
    required this.isRead,
    required this.isDelivered,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['reciver_id'] = Variable<int>(reciverId);
    map['sender_id'] = Variable<int>(senderId);
    if (!nullToAbsent || replyToMessageId != null) {
      map['reply_to_message_id'] = Variable<int>(replyToMessageId);
    }
    map['content'] = Variable<String>(content);
    map['isRead'] = Variable<bool>(isRead);
    map['isDelivered'] = Variable<bool>(isDelivered);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MessageCompanion toCompanion(bool nullToAbsent) {
    return MessageCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      reciverId: Value(reciverId),
      senderId: Value(senderId),
      replyToMessageId: replyToMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(replyToMessageId),
      content: Value(content),
      isRead: Value(isRead),
      isDelivered: Value(isDelivered),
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
      reciverId: serializer.fromJson<int>(json['reciver_id']),
      senderId: serializer.fromJson<int>(json['sender_id']),
      replyToMessageId: serializer.fromJson<int?>(json['reply_to_message_id']),
      content: serializer.fromJson<String>(json['content']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      isDelivered: serializer.fromJson<bool>(json['isDelivered']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'reciver_id': serializer.toJson<int>(reciverId),
      'sender_id': serializer.toJson<int>(senderId),
      'reply_to_message_id': serializer.toJson<int?>(replyToMessageId),
      'content': serializer.toJson<String>(content),
      'isRead': serializer.toJson<bool>(isRead),
      'isDelivered': serializer.toJson<bool>(isDelivered),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  MessageData copyWith({
    Value<String?> id = const Value.absent(),
    int? reciverId,
    int? senderId,
    Value<int?> replyToMessageId = const Value.absent(),
    String? content,
    bool? isRead,
    bool? isDelivered,
    int? createdAt,
  }) => MessageData(
    id: id.present ? id.value : this.id,
    reciverId: reciverId ?? this.reciverId,
    senderId: senderId ?? this.senderId,
    replyToMessageId: replyToMessageId.present
        ? replyToMessageId.value
        : this.replyToMessageId,
    content: content ?? this.content,
    isRead: isRead ?? this.isRead,
    isDelivered: isDelivered ?? this.isDelivered,
    createdAt: createdAt ?? this.createdAt,
  );
  MessageData copyWithCompanion(MessageCompanion data) {
    return MessageData(
      id: data.id.present ? data.id.value : this.id,
      reciverId: data.reciverId.present ? data.reciverId.value : this.reciverId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      replyToMessageId: data.replyToMessageId.present
          ? data.replyToMessageId.value
          : this.replyToMessageId,
      content: data.content.present ? data.content.value : this.content,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      isDelivered: data.isDelivered.present
          ? data.isDelivered.value
          : this.isDelivered,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageData(')
          ..write('id: $id, ')
          ..write('reciverId: $reciverId, ')
          ..write('senderId: $senderId, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('content: $content, ')
          ..write('isRead: $isRead, ')
          ..write('isDelivered: $isDelivered, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    reciverId,
    senderId,
    replyToMessageId,
    content,
    isRead,
    isDelivered,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageData &&
          other.id == this.id &&
          other.reciverId == this.reciverId &&
          other.senderId == this.senderId &&
          other.replyToMessageId == this.replyToMessageId &&
          other.content == this.content &&
          other.isRead == this.isRead &&
          other.isDelivered == this.isDelivered &&
          other.createdAt == this.createdAt);
}

class MessageCompanion extends UpdateCompanion<MessageData> {
  final Value<String?> id;
  final Value<int> reciverId;
  final Value<int> senderId;
  final Value<int?> replyToMessageId;
  final Value<String> content;
  final Value<bool> isRead;
  final Value<bool> isDelivered;
  final Value<int> createdAt;
  final Value<int> rowid;
  const MessageCompanion({
    this.id = const Value.absent(),
    this.reciverId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.replyToMessageId = const Value.absent(),
    this.content = const Value.absent(),
    this.isRead = const Value.absent(),
    this.isDelivered = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessageCompanion.insert({
    this.id = const Value.absent(),
    required int reciverId,
    required int senderId,
    this.replyToMessageId = const Value.absent(),
    required String content,
    this.isRead = const Value.absent(),
    this.isDelivered = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : reciverId = Value(reciverId),
       senderId = Value(senderId),
       content = Value(content);
  static Insertable<MessageData> custom({
    Expression<String>? id,
    Expression<int>? reciverId,
    Expression<int>? senderId,
    Expression<int>? replyToMessageId,
    Expression<String>? content,
    Expression<bool>? isRead,
    Expression<bool>? isDelivered,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reciverId != null) 'reciver_id': reciverId,
      if (senderId != null) 'sender_id': senderId,
      if (replyToMessageId != null) 'reply_to_message_id': replyToMessageId,
      if (content != null) 'content': content,
      if (isRead != null) 'isRead': isRead,
      if (isDelivered != null) 'isDelivered': isDelivered,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessageCompanion copyWith({
    Value<String?>? id,
    Value<int>? reciverId,
    Value<int>? senderId,
    Value<int?>? replyToMessageId,
    Value<String>? content,
    Value<bool>? isRead,
    Value<bool>? isDelivered,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return MessageCompanion(
      id: id ?? this.id,
      reciverId: reciverId ?? this.reciverId,
      senderId: senderId ?? this.senderId,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      content: content ?? this.content,
      isRead: isRead ?? this.isRead,
      isDelivered: isDelivered ?? this.isDelivered,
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
    if (isRead.present) {
      map['isRead'] = Variable<bool>(isRead.value);
    }
    if (isDelivered.present) {
      map['isDelivered'] = Variable<bool>(isDelivered.value);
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
          ..write('reciverId: $reciverId, ')
          ..write('senderId: $senderId, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('content: $content, ')
          ..write('isRead: $isRead, ')
          ..write('isDelivered: $isDelivered, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final Counter counter = Counter(this);
  late final Sync sync = Sync(this);
  late final TextGroup textGroup = TextGroup(this);
  late final Role role = Role(this);
  late final Permission permission = Permission(this);
  late final Channel channel = Channel(this);
  late final User user = User(this);
  late final ChannelMember channelMember = ChannelMember(this);
  late final VoiceChannel voiceChannel = VoiceChannel(this);
  late final VoiceChat voiceChat = VoiceChat(this);
  late final TextChannel textChannel = TextChannel(this);
  late final TextMessage textMessage = TextMessage(this);
  late final Freind freind = Freind(this);
  late final Message message = Message(this);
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

  Future<int> createCounter(int? value) {
    return customInsert(
      'INSERT OR REPLACE INTO counter (value) VALUES (?1)',
      variables: [Variable<int>(value)],
      updates: {counter},
    );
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

  Future<int> createSync(
    String name,
    double lastSync,
    bool isSyned,
    String status,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO sync (name, last_sync, isSyned, status) VALUES (?1, ?2, ?3, ?4)',
      variables: [
        Variable<String>(name),
        Variable<double>(lastSync),
        Variable<bool>(isSyned),
        Variable<String>(status),
      ],
      updates: {sync},
    );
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

  Future<int> createTextGroup(String channelId, String topic) {
    return customInsert(
      'INSERT OR REPLACE INTO text_group (channel_id, topic) VALUES (?1, ?2)',
      variables: [Variable<String>(channelId), Variable<String>(topic)],
      updates: {textGroup},
    );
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

  Future<int> createRole(int id, String name, String? description) {
    return customInsert(
      'INSERT OR REPLACE INTO role (id, name, description) VALUES (?1, ?2, ?3)',
      variables: [
        Variable<int>(id),
        Variable<String>(name),
        Variable<String>(description),
      ],
      updates: {role},
    );
  }

  Selectable<RoleData> getAllRoles() {
    return customSelect(
      'SELECT * FROM role',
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

  Future<int> updateRole(String name, String? description, int id) {
    return customUpdate(
      'UPDATE role SET name = ?1, description = ?2, updated_at = strftime(\'%s\', \'now\') WHERE id = ?3',
      variables: [
        Variable<String>(name),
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

  Future<int> createPermission(String name, String? description) {
    return customInsert(
      'INSERT OR REPLACE INTO permission (name, description) VALUES (?1, ?2)',
      variables: [Variable<String>(name), Variable<String>(description)],
      updates: {permission},
    );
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

  Future<int> createChannelMember(
    int channelId,
    int userId,
    String role,
    int joinedAt,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO channel_member (channel_id, user_id, role, joined_at) VALUES (?1, ?2, ?3, ?4)',
      variables: [
        Variable<int>(channelId),
        Variable<int>(userId),
        Variable<String>(role),
        Variable<int>(joinedAt),
      ],
      updates: {channelMember},
    );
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

  Future<int> createVoiceChat(
    int voiceChannelId,
    int userId,
    String chat,
    int? replayToMessageId,
    int joinedAt,
    double? leftAt,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO voice_chat (voice_channel_id, user_id, chat, replay_to_message_id, joined_at, left_at) VALUES (?1, ?2, ?3, ?4, ?5, ?6)',
      variables: [
        Variable<int>(voiceChannelId),
        Variable<int>(userId),
        Variable<String>(chat),
        Variable<int>(replayToMessageId),
        Variable<int>(joinedAt),
        Variable<double>(leftAt),
      ],
      updates: {voiceChat},
    );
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

  Future<int> createTextMessage(
    int textChannelId,
    int senderId,
    int? replyToMessageId,
    String content,
    int sentAt,
    bool isEdited,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO text_message (text_channel_id, sender_id, reply_to_message_id, content, sent_at, isEdited) VALUES (?1, ?2, ?3, ?4, ?5, ?6)',
      variables: [
        Variable<int>(textChannelId),
        Variable<int>(senderId),
        Variable<int>(replyToMessageId),
        Variable<String>(content),
        Variable<int>(sentAt),
        Variable<bool>(isEdited),
      ],
      updates: {textMessage},
    );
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

  Future<int> createVoiceChannel(
    int channelId,
    bool isActive,
    double? startedAt,
    double? endedAt,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO voice_channel (channel_id, isActive, started_at, ended_at) VALUES (?1, ?2, ?3, ?4)',
      variables: [
        Variable<int>(channelId),
        Variable<bool>(isActive),
        Variable<double>(startedAt),
        Variable<double>(endedAt),
      ],
      updates: {voiceChannel},
    );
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

  Future<int> insertTextChannel(
    int? groupId,
    String? topic,
    bool isArchived,
    double? archivedAt,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO text_channel (group_id, topic, isArchived, archived_at) VALUES (?1, ?2, ?3, ?4)',
      variables: [
        Variable<int>(groupId),
        Variable<String>(topic),
        Variable<bool>(isArchived),
        Variable<double>(archivedAt),
      ],
      updates: {textChannel},
    );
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

  Future<int> createTextChannel(int? groupId, String? topic, bool isArchived) {
    return customInsert(
      'INSERT OR REPLACE INTO text_channel (group_id, topic, isArchived) VALUES (?1, ?2, ?3)',
      variables: [
        Variable<int>(groupId),
        Variable<String>(topic),
        Variable<bool>(isArchived),
      ],
      updates: {textChannel},
    );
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

  Future<int> createChannel(String uniqueId, String name, String? pic) {
    return customInsert(
      'INSERT OR REPLACE INTO channel (unique_id, name, pic) VALUES (?1, ?2, ?3)',
      variables: [
        Variable<String>(uniqueId),
        Variable<String>(name),
        Variable<String>(pic),
      ],
      updates: {channel},
    );
  }

  Future<int> updateChannel(
    String name,
    String? pic,
    int position,
    String? description,
    int? groupId,
    String uniqueId,
  ) {
    return customUpdate(
      'UPDATE channel SET name = ?1, pic = ?2, position = ?3, description = ?4, group_id = ?5, updated_at = strftime(\'%s\', \'now\') WHERE unique_id = ?6',
      variables: [
        Variable<String>(name),
        Variable<String>(pic),
        Variable<int>(position),
        Variable<String>(description),
        Variable<int>(groupId),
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

  Future<int> createFriend(
    int? userId,
    int friendId,
    bool isAccepted,
    bool isBlocked,
    bool isFavorite,
    bool isRejected,
    bool isPending,
    String status,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO freind (user_id, friend_id, is_accepted, is_blocked, is_favorite, is_rejected, is_pending, status) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8)',
      variables: [
        Variable<int>(userId),
        Variable<int>(friendId),
        Variable<bool>(isAccepted),
        Variable<bool>(isBlocked),
        Variable<bool>(isFavorite),
        Variable<bool>(isRejected),
        Variable<bool>(isPending),
        Variable<String>(status),
      ],
      updates: {freind},
    );
  }

  Selectable<FreindData> getFriendsAll() {
    return customSelect(
      'SELECT * FROM freind',
      variables: [],
      readsFrom: {freind},
    ).asyncMap(freind.mapFromRow);
  }

  Selectable<GetFreindsByIdResult> getFreindsById(String id) {
    return customSelect(
      'SELECT * FROM freind AS f LEFT JOIN user AS u ON u.id = f.user_id WHERE f.id = ?1 AND u.is_main = FALSE',
      variables: [Variable<String>(id)],
      readsFrom: {freind, user},
    ).map(
      (QueryRow row) => GetFreindsByIdResult(
        userId: row.readNullable<int>('user_id'),
        friendId: row.read<int>('friend_id'),
        isAccepted: row.read<bool>('is_accepted'),
        isBlocked: row.read<bool>('is_blocked'),
        isFavorite: row.read<bool>('is_favorite'),
        isRejected: row.read<bool>('is_rejected'),
        isPending: row.read<bool>('is_pending'),
        status: row.read<String>('status'),
        createdAt: row.read<int>('created_at'),
        updatedAt: row.read<int>('updated_at'),
        id: row.readNullable<int>('id'),
        username: row.readNullable<String>('username'),
        email: row.readNullable<String>('email'),
        fullName: row.readNullable<String>('full_name'),
        profilePic: row.readNullable<String>('profile_pic'),
        isMain: row.readNullable<bool>('is_main'),
        status1: row.readNullable<String>('status'),
        bio: row.readNullable<String>('bio'),
        createdAt1: row.readNullable<int>('created_at'),
        updatedAt1: row.readNullable<int>('updated_at'),
        colorCode: row.readNullable<String>('color_code'),
        backgroundColor: row.readNullable<String>('background_color'),
        backgroundPic: row.readNullable<String>('background_pic'),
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

  Future<int> createMessage(
    String? id,
    int reciverId,
    int senderId,
    int? replyToMessageId,
    String content,
    bool isRead,
    bool isDelivered,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO message (id, reciver_id, sender_id, reply_to_message_id, content, isRead, isDelivered) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7)',
      variables: [
        Variable<String>(id),
        Variable<int>(reciverId),
        Variable<int>(senderId),
        Variable<int>(replyToMessageId),
        Variable<String>(content),
        Variable<bool>(isRead),
        Variable<bool>(isDelivered),
      ],
      updates: {message},
    );
  }

  Selectable<MessageData> getMessagesAll() {
    return customSelect(
      'WITH max_messages AS (SELECT MIN(sender_id, reciver_id) AS user_a, MAX(sender_id, reciver_id) AS user_b, MAX(id) AS max_id FROM message GROUP BY MIN(sender_id, reciver_id), MAX(sender_id, reciver_id)) SELECT m.* FROM message AS m JOIN max_messages AS t ON m.id = t.max_id ORDER BY m.isRead ASC, m.created_at DESC',
      variables: [],
      readsFrom: {message},
    ).asyncMap(message.mapFromRow);
  }

  Selectable<MessageData> getMessageByUserId(int userId) {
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
        isMain: row.readNullable<bool>('is_main'),
        status: row.readNullable<String>('status'),
        bio: row.readNullable<String>('bio'),
        createdAt: row.readNullable<int>('created_at'),
        updatedAt: row.readNullable<int>('updated_at'),
        colorCode: row.readNullable<String>('color_code'),
        backgroundColor: row.readNullable<String>('background_color'),
        backgroundPic: row.readNullable<String>('background_pic'),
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
    String? bio,
    String? colorCode,
    String? backgroundColor,
    String? backgroundPic,
  ) {
    return customInsert(
      'INSERT OR REPLACE INTO user (id, username, email, full_name, profile_pic, is_main, status, bio, color_code, background_color, background_pic) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11)',
      variables: [
        Variable<int>(id),
        Variable<String>(username),
        Variable<String>(email),
        Variable<String>(fullName),
        Variable<String>(profilePic),
        Variable<bool>(isMain),
        Variable<String>(status),
        Variable<String>(bio),
        Variable<String>(colorCode),
        Variable<String>(backgroundColor),
        Variable<String>(backgroundPic),
      ],
      updates: {user},
    );
  }

  Future<int> updateUser(
    String username,
    String email,
    String? fullName,
    String? profilePic,
    String status,
    String? bio,
    String? colorCode,
    String? backgroundColor,
    String? backgroundPic,
    int id,
  ) {
    return customUpdate(
      'UPDATE user SET username = ?1, email = ?2, full_name = ?3, profile_pic = ?4, status = ?5, bio = ?6, color_code = ?7, background_color = ?8, background_pic = ?9, updated_at = strftime(\'%s\', \'now\') WHERE id = ?10',
      variables: [
        Variable<String>(username),
        Variable<String>(email),
        Variable<String>(fullName),
        Variable<String>(profilePic),
        Variable<String>(status),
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
    counter,
    sync,
    textGroup,
    role,
    permission,
    channel,
    user,
    channelMember,
    voiceChannel,
    voiceChat,
    textChannel,
    textMessage,
    freind,
    message,
  ];
}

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
typedef $RoleCreateCompanionBuilder =
    RoleCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $RoleUpdateCompanionBuilder =
    RoleCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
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
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => RoleCompanion(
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
              }) => RoleCompanion.insert(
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
typedef $ChannelCreateCompanionBuilder =
    ChannelCompanion Function({
      Value<int> id,
      required String uniqueId,
      required String name,
      Value<String?> pic,
      Value<int> position,
      Value<String?> description,
      Value<int?> groupId,
      Value<int> createdAt,
      Value<int> updatedAt,
    });
typedef $ChannelUpdateCompanionBuilder =
    ChannelCompanion Function({
      Value<int> id,
      Value<String> uniqueId,
      Value<String> name,
      Value<String?> pic,
      Value<int> position,
      Value<String?> description,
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

  ColumnFilters<String> get uniqueId => $composableBuilder(
    column: $table.uniqueId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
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

  ColumnOrderings<String> get uniqueId => $composableBuilder(
    column: $table.uniqueId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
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

  GeneratedColumn<String> get uniqueId =>
      $composableBuilder(column: $table.uniqueId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get pic =>
      $composableBuilder(column: $table.pic, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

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
                Value<String> uniqueId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> pic = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ChannelCompanion(
                id: id,
                uniqueId: uniqueId,
                name: name,
                pic: pic,
                position: position,
                description: description,
                groupId: groupId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uniqueId,
                required String name,
                Value<String?> pic = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => ChannelCompanion.insert(
                id: id,
                uniqueId: uniqueId,
                name: name,
                pic: pic,
                position: position,
                description: description,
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
typedef $UserCreateCompanionBuilder =
    UserCompanion Function({
      Value<int> id,
      required String username,
      required String email,
      Value<String?> fullName,
      Value<String?> profilePic,
      Value<bool> isMain,
      Value<String> status,
      Value<String?> bio,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String?> colorCode,
      Value<String?> backgroundColor,
      Value<String?> backgroundPic,
    });
typedef $UserUpdateCompanionBuilder =
    UserCompanion Function({
      Value<int> id,
      Value<String> username,
      Value<String> email,
      Value<String?> fullName,
      Value<String?> profilePic,
      Value<bool> isMain,
      Value<String> status,
      Value<String?> bio,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String?> colorCode,
      Value<String?> backgroundColor,
      Value<String?> backgroundPic,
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

  ColumnFilters<bool> get isMain => $composableBuilder(
    column: $table.isMain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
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

  ColumnOrderings<bool> get isMain => $composableBuilder(
    column: $table.isMain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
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

  GeneratedColumn<bool> get isMain =>
      $composableBuilder(column: $table.isMain, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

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
                Value<bool> isMain = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<String?> backgroundColor = const Value.absent(),
                Value<String?> backgroundPic = const Value.absent(),
              }) => UserCompanion(
                id: id,
                username: username,
                email: email,
                fullName: fullName,
                profilePic: profilePic,
                isMain: isMain,
                status: status,
                bio: bio,
                createdAt: createdAt,
                updatedAt: updatedAt,
                colorCode: colorCode,
                backgroundColor: backgroundColor,
                backgroundPic: backgroundPic,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String username,
                required String email,
                Value<String?> fullName = const Value.absent(),
                Value<String?> profilePic = const Value.absent(),
                Value<bool> isMain = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<String?> backgroundColor = const Value.absent(),
                Value<String?> backgroundPic = const Value.absent(),
              }) => UserCompanion.insert(
                id: id,
                username: username,
                email: email,
                fullName: fullName,
                profilePic: profilePic,
                isMain: isMain,
                status: status,
                bio: bio,
                createdAt: createdAt,
                updatedAt: updatedAt,
                colorCode: colorCode,
                backgroundColor: backgroundColor,
                backgroundPic: backgroundPic,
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
      Value<int?> userId,
      required int friendId,
      Value<bool> isAccepted,
      Value<bool> isBlocked,
      Value<bool> isFavorite,
      Value<bool> isRejected,
      Value<bool> isPending,
      required String status,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });
typedef $FreindUpdateCompanionBuilder =
    FreindCompanion Function({
      Value<int?> userId,
      Value<int> friendId,
      Value<bool> isAccepted,
      Value<bool> isBlocked,
      Value<bool> isFavorite,
      Value<bool> isRejected,
      Value<bool> isPending,
      Value<String> status,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $FreindFilterComposer extends Composer<_$AppDatabase, Freind> {
  $FreindFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendId => $composableBuilder(
    column: $table.friendId,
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

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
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
  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendId => $composableBuilder(
    column: $table.friendId,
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

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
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
  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get friendId =>
      $composableBuilder(column: $table.friendId, builder: (column) => column);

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

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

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
                Value<int?> userId = const Value.absent(),
                Value<int> friendId = const Value.absent(),
                Value<bool> isAccepted = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isRejected = const Value.absent(),
                Value<bool> isPending = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FreindCompanion(
                userId: userId,
                friendId: friendId,
                isAccepted: isAccepted,
                isBlocked: isBlocked,
                isFavorite: isFavorite,
                isRejected: isRejected,
                isPending: isPending,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int?> userId = const Value.absent(),
                required int friendId,
                Value<bool> isAccepted = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isRejected = const Value.absent(),
                Value<bool> isPending = const Value.absent(),
                required String status,
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FreindCompanion.insert(
                userId: userId,
                friendId: friendId,
                isAccepted: isAccepted,
                isBlocked: isBlocked,
                isFavorite: isFavorite,
                isRejected: isRejected,
                isPending: isPending,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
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
typedef $MessageCreateCompanionBuilder =
    MessageCompanion Function({
      Value<String?> id,
      required int reciverId,
      required int senderId,
      Value<int?> replyToMessageId,
      required String content,
      Value<bool> isRead,
      Value<bool> isDelivered,
      Value<int> createdAt,
      Value<int> rowid,
    });
typedef $MessageUpdateCompanionBuilder =
    MessageCompanion Function({
      Value<String?> id,
      Value<int> reciverId,
      Value<int> senderId,
      Value<int?> replyToMessageId,
      Value<String> content,
      Value<bool> isRead,
      Value<bool> isDelivered,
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

  ColumnFilters<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDelivered => $composableBuilder(
    column: $table.isDelivered,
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

  ColumnOrderings<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDelivered => $composableBuilder(
    column: $table.isDelivered,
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

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<bool> get isDelivered => $composableBuilder(
    column: $table.isDelivered,
    builder: (column) => column,
  );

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
                Value<int> reciverId = const Value.absent(),
                Value<int> senderId = const Value.absent(),
                Value<int?> replyToMessageId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<bool> isDelivered = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessageCompanion(
                id: id,
                reciverId: reciverId,
                senderId: senderId,
                replyToMessageId: replyToMessageId,
                content: content,
                isRead: isRead,
                isDelivered: isDelivered,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required int reciverId,
                required int senderId,
                Value<int?> replyToMessageId = const Value.absent(),
                required String content,
                Value<bool> isRead = const Value.absent(),
                Value<bool> isDelivered = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessageCompanion.insert(
                id: id,
                reciverId: reciverId,
                senderId: senderId,
                replyToMessageId: replyToMessageId,
                content: content,
                isRead: isRead,
                isDelivered: isDelivered,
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $CounterTableManager get counter => $CounterTableManager(_db, _db.counter);
  $SyncTableManager get sync => $SyncTableManager(_db, _db.sync);
  $TextGroupTableManager get textGroup =>
      $TextGroupTableManager(_db, _db.textGroup);
  $RoleTableManager get role => $RoleTableManager(_db, _db.role);
  $PermissionTableManager get permission =>
      $PermissionTableManager(_db, _db.permission);
  $ChannelTableManager get channel => $ChannelTableManager(_db, _db.channel);
  $UserTableManager get user => $UserTableManager(_db, _db.user);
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
  $MessageTableManager get message => $MessageTableManager(_db, _db.message);
}

class GetFreindsByIdResult {
  final int? userId;
  final int friendId;
  final bool isAccepted;
  final bool isBlocked;
  final bool isFavorite;
  final bool isRejected;
  final bool isPending;
  final String status;
  final int createdAt;
  final int updatedAt;
  final int? id;
  final String? username;
  final String? email;
  final String? fullName;
  final String? profilePic;
  final bool? isMain;
  final String? status1;
  final String? bio;
  final int? createdAt1;
  final int? updatedAt1;
  final String? colorCode;
  final String? backgroundColor;
  final String? backgroundPic;
  GetFreindsByIdResult({
    this.userId,
    required this.friendId,
    required this.isAccepted,
    required this.isBlocked,
    required this.isFavorite,
    required this.isRejected,
    required this.isPending,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.id,
    this.username,
    this.email,
    this.fullName,
    this.profilePic,
    this.isMain,
    this.status1,
    this.bio,
    this.createdAt1,
    this.updatedAt1,
    this.colorCode,
    this.backgroundColor,
    this.backgroundPic,
  });
}

class GetMessageUnreadTotalResult {
  final int? id;
  final String? username;
  final String? email;
  final String? fullName;
  final String? profilePic;
  final bool? isMain;
  final String? status;
  final String? bio;
  final int? createdAt;
  final int? updatedAt;
  final String? colorCode;
  final String? backgroundColor;
  final String? backgroundPic;
  final bool isRead;
  final int total;
  final int? lastMessageTime;
  GetMessageUnreadTotalResult({
    this.id,
    this.username,
    this.email,
    this.fullName,
    this.profilePic,
    this.isMain,
    this.status,
    this.bio,
    this.createdAt,
    this.updatedAt,
    this.colorCode,
    this.backgroundColor,
    this.backgroundPic,
    required this.isRead,
    required this.total,
    this.lastMessageTime,
  });
}
