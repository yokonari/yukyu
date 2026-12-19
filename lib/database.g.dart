// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $GrantsTable extends Grants with TableInfo<$GrantsTable, Grant> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grantDateMeta = const VerificationMeta(
    'grantDate',
  );
  @override
  late final GeneratedColumn<DateTime> grantDate = GeneratedColumn<DateTime>(
    'grant_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grantedDaysMeta = const VerificationMeta(
    'grantedDays',
  );
  @override
  late final GeneratedColumn<double> grantedDays = GeneratedColumn<double>(
    'granted_days',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expireDateMeta = const VerificationMeta(
    'expireDate',
  );
  @override
  late final GeneratedColumn<DateTime> expireDate = GeneratedColumn<DateTime>(
    'expire_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grantKindMeta = const VerificationMeta(
    'grantKind',
  );
  @override
  late final GeneratedColumn<String> grantKind = GeneratedColumn<String>(
    'grant_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('regular'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    grantDate,
    grantedDays,
    expireDate,
    grantKind,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grants';
  @override
  VerificationContext validateIntegrity(
    Insertable<Grant> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('grant_date')) {
      context.handle(
        _grantDateMeta,
        grantDate.isAcceptableOrUnknown(data['grant_date']!, _grantDateMeta),
      );
    } else if (isInserting) {
      context.missing(_grantDateMeta);
    }
    if (data.containsKey('granted_days')) {
      context.handle(
        _grantedDaysMeta,
        grantedDays.isAcceptableOrUnknown(
          data['granted_days']!,
          _grantedDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grantedDaysMeta);
    }
    if (data.containsKey('expire_date')) {
      context.handle(
        _expireDateMeta,
        expireDate.isAcceptableOrUnknown(data['expire_date']!, _expireDateMeta),
      );
    } else if (isInserting) {
      context.missing(_expireDateMeta);
    }
    if (data.containsKey('grant_kind')) {
      context.handle(
        _grantKindMeta,
        grantKind.isAcceptableOrUnknown(data['grant_kind']!, _grantKindMeta),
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
  Grant map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Grant(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      grantDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}grant_date'],
      )!,
      grantedDays: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}granted_days'],
      )!,
      expireDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expire_date'],
      )!,
      grantKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grant_kind'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $GrantsTable createAlias(String alias) {
    return $GrantsTable(attachedDatabase, alias);
  }
}

class Grant extends DataClass implements Insertable<Grant> {
  final String id;
  final DateTime grantDate;
  final double grantedDays;
  final DateTime expireDate;
  final String grantKind;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Grant({
    required this.id,
    required this.grantDate,
    required this.grantedDays,
    required this.expireDate,
    required this.grantKind,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['grant_date'] = Variable<DateTime>(grantDate);
    map['granted_days'] = Variable<double>(grantedDays);
    map['expire_date'] = Variable<DateTime>(expireDate);
    map['grant_kind'] = Variable<String>(grantKind);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  GrantsCompanion toCompanion(bool nullToAbsent) {
    return GrantsCompanion(
      id: Value(id),
      grantDate: Value(grantDate),
      grantedDays: Value(grantedDays),
      expireDate: Value(expireDate),
      grantKind: Value(grantKind),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Grant.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Grant(
      id: serializer.fromJson<String>(json['id']),
      grantDate: serializer.fromJson<DateTime>(json['grantDate']),
      grantedDays: serializer.fromJson<double>(json['grantedDays']),
      expireDate: serializer.fromJson<DateTime>(json['expireDate']),
      grantKind: serializer.fromJson<String>(json['grantKind']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'grantDate': serializer.toJson<DateTime>(grantDate),
      'grantedDays': serializer.toJson<double>(grantedDays),
      'expireDate': serializer.toJson<DateTime>(expireDate),
      'grantKind': serializer.toJson<String>(grantKind),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Grant copyWith({
    String? id,
    DateTime? grantDate,
    double? grantedDays,
    DateTime? expireDate,
    String? grantKind,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Grant(
    id: id ?? this.id,
    grantDate: grantDate ?? this.grantDate,
    grantedDays: grantedDays ?? this.grantedDays,
    expireDate: expireDate ?? this.expireDate,
    grantKind: grantKind ?? this.grantKind,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Grant copyWithCompanion(GrantsCompanion data) {
    return Grant(
      id: data.id.present ? data.id.value : this.id,
      grantDate: data.grantDate.present ? data.grantDate.value : this.grantDate,
      grantedDays: data.grantedDays.present
          ? data.grantedDays.value
          : this.grantedDays,
      expireDate: data.expireDate.present
          ? data.expireDate.value
          : this.expireDate,
      grantKind: data.grantKind.present ? data.grantKind.value : this.grantKind,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Grant(')
          ..write('id: $id, ')
          ..write('grantDate: $grantDate, ')
          ..write('grantedDays: $grantedDays, ')
          ..write('expireDate: $expireDate, ')
          ..write('grantKind: $grantKind, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    grantDate,
    grantedDays,
    expireDate,
    grantKind,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Grant &&
          other.id == this.id &&
          other.grantDate == this.grantDate &&
          other.grantedDays == this.grantedDays &&
          other.expireDate == this.expireDate &&
          other.grantKind == this.grantKind &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GrantsCompanion extends UpdateCompanion<Grant> {
  final Value<String> id;
  final Value<DateTime> grantDate;
  final Value<double> grantedDays;
  final Value<DateTime> expireDate;
  final Value<String> grantKind;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const GrantsCompanion({
    this.id = const Value.absent(),
    this.grantDate = const Value.absent(),
    this.grantedDays = const Value.absent(),
    this.expireDate = const Value.absent(),
    this.grantKind = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GrantsCompanion.insert({
    required String id,
    required DateTime grantDate,
    required double grantedDays,
    required DateTime expireDate,
    this.grantKind = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       grantDate = Value(grantDate),
       grantedDays = Value(grantedDays),
       expireDate = Value(expireDate);
  static Insertable<Grant> custom({
    Expression<String>? id,
    Expression<DateTime>? grantDate,
    Expression<double>? grantedDays,
    Expression<DateTime>? expireDate,
    Expression<String>? grantKind,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (grantDate != null) 'grant_date': grantDate,
      if (grantedDays != null) 'granted_days': grantedDays,
      if (expireDate != null) 'expire_date': expireDate,
      if (grantKind != null) 'grant_kind': grantKind,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GrantsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? grantDate,
    Value<double>? grantedDays,
    Value<DateTime>? expireDate,
    Value<String>? grantKind,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return GrantsCompanion(
      id: id ?? this.id,
      grantDate: grantDate ?? this.grantDate,
      grantedDays: grantedDays ?? this.grantedDays,
      expireDate: expireDate ?? this.expireDate,
      grantKind: grantKind ?? this.grantKind,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (grantDate.present) {
      map['grant_date'] = Variable<DateTime>(grantDate.value);
    }
    if (grantedDays.present) {
      map['granted_days'] = Variable<double>(grantedDays.value);
    }
    if (expireDate.present) {
      map['expire_date'] = Variable<DateTime>(expireDate.value);
    }
    if (grantKind.present) {
      map['grant_kind'] = Variable<String>(grantKind.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrantsCompanion(')
          ..write('id: $id, ')
          ..write('grantDate: $grantDate, ')
          ..write('grantedDays: $grantedDays, ')
          ..write('expireDate: $expireDate, ')
          ..write('grantKind: $grantKind, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UsagesTable extends Usages with TableInfo<$UsagesTable, Usage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountDayMeta = const VerificationMeta(
    'amountDay',
  );
  @override
  late final GeneratedColumn<double> amountDay = GeneratedColumn<double>(
    'amount_day',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountHourMeta = const VerificationMeta(
    'amountHour',
  );
  @override
  late final GeneratedColumn<int> amountHour = GeneratedColumn<int>(
    'amount_hour',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
    'memo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isInitialMeta = const VerificationMeta(
    'isInitial',
  );
  @override
  late final GeneratedColumn<bool> isInitial = GeneratedColumn<bool>(
    'is_initial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_initial" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    type,
    amountDay,
    amountHour,
    memo,
    isInitial,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Usage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount_day')) {
      context.handle(
        _amountDayMeta,
        amountDay.isAcceptableOrUnknown(data['amount_day']!, _amountDayMeta),
      );
    }
    if (data.containsKey('amount_hour')) {
      context.handle(
        _amountHourMeta,
        amountHour.isAcceptableOrUnknown(data['amount_hour']!, _amountHourMeta),
      );
    }
    if (data.containsKey('memo')) {
      context.handle(
        _memoMeta,
        memo.isAcceptableOrUnknown(data['memo']!, _memoMeta),
      );
    }
    if (data.containsKey('is_initial')) {
      context.handle(
        _isInitialMeta,
        isInitial.isAcceptableOrUnknown(data['is_initial']!, _isInitialMeta),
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
  Usage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Usage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      amountDay: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount_day'],
      ),
      amountHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_hour'],
      ),
      memo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memo'],
      ),
      isInitial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_initial'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UsagesTable createAlias(String alias) {
    return $UsagesTable(attachedDatabase, alias);
  }
}

class Usage extends DataClass implements Insertable<Usage> {
  final String id;
  final DateTime date;
  final String type;
  final double? amountDay;
  final int? amountHour;
  final String? memo;
  final bool isInitial;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Usage({
    required this.id,
    required this.date,
    required this.type,
    this.amountDay,
    this.amountHour,
    this.memo,
    required this.isInitial,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || amountDay != null) {
      map['amount_day'] = Variable<double>(amountDay);
    }
    if (!nullToAbsent || amountHour != null) {
      map['amount_hour'] = Variable<int>(amountHour);
    }
    if (!nullToAbsent || memo != null) {
      map['memo'] = Variable<String>(memo);
    }
    map['is_initial'] = Variable<bool>(isInitial);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UsagesCompanion toCompanion(bool nullToAbsent) {
    return UsagesCompanion(
      id: Value(id),
      date: Value(date),
      type: Value(type),
      amountDay: amountDay == null && nullToAbsent
          ? const Value.absent()
          : Value(amountDay),
      amountHour: amountHour == null && nullToAbsent
          ? const Value.absent()
          : Value(amountHour),
      memo: memo == null && nullToAbsent ? const Value.absent() : Value(memo),
      isInitial: Value(isInitial),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Usage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Usage(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      type: serializer.fromJson<String>(json['type']),
      amountDay: serializer.fromJson<double?>(json['amountDay']),
      amountHour: serializer.fromJson<int?>(json['amountHour']),
      memo: serializer.fromJson<String?>(json['memo']),
      isInitial: serializer.fromJson<bool>(json['isInitial']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'type': serializer.toJson<String>(type),
      'amountDay': serializer.toJson<double?>(amountDay),
      'amountHour': serializer.toJson<int?>(amountHour),
      'memo': serializer.toJson<String?>(memo),
      'isInitial': serializer.toJson<bool>(isInitial),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Usage copyWith({
    String? id,
    DateTime? date,
    String? type,
    Value<double?> amountDay = const Value.absent(),
    Value<int?> amountHour = const Value.absent(),
    Value<String?> memo = const Value.absent(),
    bool? isInitial,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Usage(
    id: id ?? this.id,
    date: date ?? this.date,
    type: type ?? this.type,
    amountDay: amountDay.present ? amountDay.value : this.amountDay,
    amountHour: amountHour.present ? amountHour.value : this.amountHour,
    memo: memo.present ? memo.value : this.memo,
    isInitial: isInitial ?? this.isInitial,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Usage copyWithCompanion(UsagesCompanion data) {
    return Usage(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      type: data.type.present ? data.type.value : this.type,
      amountDay: data.amountDay.present ? data.amountDay.value : this.amountDay,
      amountHour: data.amountHour.present
          ? data.amountHour.value
          : this.amountHour,
      memo: data.memo.present ? data.memo.value : this.memo,
      isInitial: data.isInitial.present ? data.isInitial.value : this.isInitial,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Usage(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type, ')
          ..write('amountDay: $amountDay, ')
          ..write('amountHour: $amountHour, ')
          ..write('memo: $memo, ')
          ..write('isInitial: $isInitial, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    type,
    amountDay,
    amountHour,
    memo,
    isInitial,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Usage &&
          other.id == this.id &&
          other.date == this.date &&
          other.type == this.type &&
          other.amountDay == this.amountDay &&
          other.amountHour == this.amountHour &&
          other.memo == this.memo &&
          other.isInitial == this.isInitial &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UsagesCompanion extends UpdateCompanion<Usage> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<String> type;
  final Value<double?> amountDay;
  final Value<int?> amountHour;
  final Value<String?> memo;
  final Value<bool> isInitial;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UsagesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.type = const Value.absent(),
    this.amountDay = const Value.absent(),
    this.amountHour = const Value.absent(),
    this.memo = const Value.absent(),
    this.isInitial = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsagesCompanion.insert({
    required String id,
    required DateTime date,
    required String type,
    this.amountDay = const Value.absent(),
    this.amountHour = const Value.absent(),
    this.memo = const Value.absent(),
    this.isInitial = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       type = Value(type);
  static Insertable<Usage> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<String>? type,
    Expression<double>? amountDay,
    Expression<int>? amountHour,
    Expression<String>? memo,
    Expression<bool>? isInitial,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (type != null) 'type': type,
      if (amountDay != null) 'amount_day': amountDay,
      if (amountHour != null) 'amount_hour': amountHour,
      if (memo != null) 'memo': memo,
      if (isInitial != null) 'is_initial': isInitial,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsagesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<String>? type,
    Value<double?>? amountDay,
    Value<int?>? amountHour,
    Value<String?>? memo,
    Value<bool>? isInitial,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UsagesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      type: type ?? this.type,
      amountDay: amountDay ?? this.amountDay,
      amountHour: amountHour ?? this.amountHour,
      memo: memo ?? this.memo,
      isInitial: isInitial ?? this.isInitial,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amountDay.present) {
      map['amount_day'] = Variable<double>(amountDay.value);
    }
    if (amountHour.present) {
      map['amount_hour'] = Variable<int>(amountHour.value);
    }
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    if (isInitial.present) {
      map['is_initial'] = Variable<bool>(isInitial.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsagesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type, ')
          ..write('amountDay: $amountDay, ')
          ..write('amountHour: $amountHour, ')
          ..write('memo: $memo, ')
          ..write('isInitial: $isInitial, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimeBankTable extends TimeBank
    with TableInfo<$TimeBankTable, TimeBankData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimeBankTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _remainingHoursMeta = const VerificationMeta(
    'remainingHours',
  );
  @override
  late final GeneratedColumn<int> remainingHours = GeneratedColumn<int>(
    'remaining_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    enabled,
    remainingHours,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'time_bank';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimeBankData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('remaining_hours')) {
      context.handle(
        _remainingHoursMeta,
        remainingHours.isAcceptableOrUnknown(
          data['remaining_hours']!,
          _remainingHoursMeta,
        ),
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
  TimeBankData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimeBankData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      remainingHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remaining_hours'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TimeBankTable createAlias(String alias) {
    return $TimeBankTable(attachedDatabase, alias);
  }
}

class TimeBankData extends DataClass implements Insertable<TimeBankData> {
  final int id;
  final bool enabled;
  final int remainingHours;
  final DateTime updatedAt;
  const TimeBankData({
    required this.id,
    required this.enabled,
    required this.remainingHours,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['enabled'] = Variable<bool>(enabled);
    map['remaining_hours'] = Variable<int>(remainingHours);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TimeBankCompanion toCompanion(bool nullToAbsent) {
    return TimeBankCompanion(
      id: Value(id),
      enabled: Value(enabled),
      remainingHours: Value(remainingHours),
      updatedAt: Value(updatedAt),
    );
  }

  factory TimeBankData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimeBankData(
      id: serializer.fromJson<int>(json['id']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      remainingHours: serializer.fromJson<int>(json['remainingHours']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'enabled': serializer.toJson<bool>(enabled),
      'remainingHours': serializer.toJson<int>(remainingHours),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TimeBankData copyWith({
    int? id,
    bool? enabled,
    int? remainingHours,
    DateTime? updatedAt,
  }) => TimeBankData(
    id: id ?? this.id,
    enabled: enabled ?? this.enabled,
    remainingHours: remainingHours ?? this.remainingHours,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TimeBankData copyWithCompanion(TimeBankCompanion data) {
    return TimeBankData(
      id: data.id.present ? data.id.value : this.id,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      remainingHours: data.remainingHours.present
          ? data.remainingHours.value
          : this.remainingHours,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimeBankData(')
          ..write('id: $id, ')
          ..write('enabled: $enabled, ')
          ..write('remainingHours: $remainingHours, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, enabled, remainingHours, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimeBankData &&
          other.id == this.id &&
          other.enabled == this.enabled &&
          other.remainingHours == this.remainingHours &&
          other.updatedAt == this.updatedAt);
}

class TimeBankCompanion extends UpdateCompanion<TimeBankData> {
  final Value<int> id;
  final Value<bool> enabled;
  final Value<int> remainingHours;
  final Value<DateTime> updatedAt;
  const TimeBankCompanion({
    this.id = const Value.absent(),
    this.enabled = const Value.absent(),
    this.remainingHours = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TimeBankCompanion.insert({
    this.id = const Value.absent(),
    this.enabled = const Value.absent(),
    this.remainingHours = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<TimeBankData> custom({
    Expression<int>? id,
    Expression<bool>? enabled,
    Expression<int>? remainingHours,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (enabled != null) 'enabled': enabled,
      if (remainingHours != null) 'remaining_hours': remainingHours,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TimeBankCompanion copyWith({
    Value<int>? id,
    Value<bool>? enabled,
    Value<int>? remainingHours,
    Value<DateTime>? updatedAt,
  }) {
    return TimeBankCompanion(
      id: id ?? this.id,
      enabled: enabled ?? this.enabled,
      remainingHours: remainingHours ?? this.remainingHours,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (remainingHours.present) {
      map['remaining_hours'] = Variable<int>(remainingHours.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimeBankCompanion(')
          ..write('id: $id, ')
          ..write('enabled: $enabled, ')
          ..write('remainingHours: $remainingHours, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notifyEnabledMeta = const VerificationMeta(
    'notifyEnabled',
  );
  @override
  late final GeneratedColumn<bool> notifyEnabled = GeneratedColumn<bool>(
    'notify_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyAtMeta = const VerificationMeta(
    'notifyAt',
  );
  @override
  late final GeneratedColumn<String> notifyAt = GeneratedColumn<String>(
    'notify_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('09:00'),
  );
  static const VerificationMeta _notifyOffsetsJsonMeta = const VerificationMeta(
    'notifyOffsetsJson',
  );
  @override
  late final GeneratedColumn<String> notifyOffsetsJson =
      GeneratedColumn<String>(
        'notify_offsets_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[30,7]'),
      );
  static const VerificationMeta _badgeEnabledMeta = const VerificationMeta(
    'badgeEnabled',
  );
  @override
  late final GeneratedColumn<bool> badgeEnabled = GeneratedColumn<bool>(
    'badge_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("badge_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('light'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    notifyEnabled,
    notifyAt,
    notifyOffsetsJson,
    badgeEnabled,
    themeMode,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('notify_enabled')) {
      context.handle(
        _notifyEnabledMeta,
        notifyEnabled.isAcceptableOrUnknown(
          data['notify_enabled']!,
          _notifyEnabledMeta,
        ),
      );
    }
    if (data.containsKey('notify_at')) {
      context.handle(
        _notifyAtMeta,
        notifyAt.isAcceptableOrUnknown(data['notify_at']!, _notifyAtMeta),
      );
    }
    if (data.containsKey('notify_offsets_json')) {
      context.handle(
        _notifyOffsetsJsonMeta,
        notifyOffsetsJson.isAcceptableOrUnknown(
          data['notify_offsets_json']!,
          _notifyOffsetsJsonMeta,
        ),
      );
    }
    if (data.containsKey('badge_enabled')) {
      context.handle(
        _badgeEnabledMeta,
        badgeEnabled.isAcceptableOrUnknown(
          data['badge_enabled']!,
          _badgeEnabledMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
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
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      notifyEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_enabled'],
      )!,
      notifyAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notify_at'],
      )!,
      notifyOffsetsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notify_offsets_json'],
      )!,
      badgeEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}badge_enabled'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final int id;
  final bool notifyEnabled;
  final String notifyAt;
  final String notifyOffsetsJson;
  final bool badgeEnabled;
  final String themeMode;
  final DateTime updatedAt;
  const Setting({
    required this.id,
    required this.notifyEnabled,
    required this.notifyAt,
    required this.notifyOffsetsJson,
    required this.badgeEnabled,
    required this.themeMode,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['notify_enabled'] = Variable<bool>(notifyEnabled);
    map['notify_at'] = Variable<String>(notifyAt);
    map['notify_offsets_json'] = Variable<String>(notifyOffsetsJson);
    map['badge_enabled'] = Variable<bool>(badgeEnabled);
    map['theme_mode'] = Variable<String>(themeMode);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      notifyEnabled: Value(notifyEnabled),
      notifyAt: Value(notifyAt),
      notifyOffsetsJson: Value(notifyOffsetsJson),
      badgeEnabled: Value(badgeEnabled),
      themeMode: Value(themeMode),
      updatedAt: Value(updatedAt),
    );
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      id: serializer.fromJson<int>(json['id']),
      notifyEnabled: serializer.fromJson<bool>(json['notifyEnabled']),
      notifyAt: serializer.fromJson<String>(json['notifyAt']),
      notifyOffsetsJson: serializer.fromJson<String>(json['notifyOffsetsJson']),
      badgeEnabled: serializer.fromJson<bool>(json['badgeEnabled']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'notifyEnabled': serializer.toJson<bool>(notifyEnabled),
      'notifyAt': serializer.toJson<String>(notifyAt),
      'notifyOffsetsJson': serializer.toJson<String>(notifyOffsetsJson),
      'badgeEnabled': serializer.toJson<bool>(badgeEnabled),
      'themeMode': serializer.toJson<String>(themeMode),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Setting copyWith({
    int? id,
    bool? notifyEnabled,
    String? notifyAt,
    String? notifyOffsetsJson,
    bool? badgeEnabled,
    String? themeMode,
    DateTime? updatedAt,
  }) => Setting(
    id: id ?? this.id,
    notifyEnabled: notifyEnabled ?? this.notifyEnabled,
    notifyAt: notifyAt ?? this.notifyAt,
    notifyOffsetsJson: notifyOffsetsJson ?? this.notifyOffsetsJson,
    badgeEnabled: badgeEnabled ?? this.badgeEnabled,
    themeMode: themeMode ?? this.themeMode,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      id: data.id.present ? data.id.value : this.id,
      notifyEnabled: data.notifyEnabled.present
          ? data.notifyEnabled.value
          : this.notifyEnabled,
      notifyAt: data.notifyAt.present ? data.notifyAt.value : this.notifyAt,
      notifyOffsetsJson: data.notifyOffsetsJson.present
          ? data.notifyOffsetsJson.value
          : this.notifyOffsetsJson,
      badgeEnabled: data.badgeEnabled.present
          ? data.badgeEnabled.value
          : this.badgeEnabled,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('id: $id, ')
          ..write('notifyEnabled: $notifyEnabled, ')
          ..write('notifyAt: $notifyAt, ')
          ..write('notifyOffsetsJson: $notifyOffsetsJson, ')
          ..write('badgeEnabled: $badgeEnabled, ')
          ..write('themeMode: $themeMode, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    notifyEnabled,
    notifyAt,
    notifyOffsetsJson,
    badgeEnabled,
    themeMode,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting &&
          other.id == this.id &&
          other.notifyEnabled == this.notifyEnabled &&
          other.notifyAt == this.notifyAt &&
          other.notifyOffsetsJson == this.notifyOffsetsJson &&
          other.badgeEnabled == this.badgeEnabled &&
          other.themeMode == this.themeMode &&
          other.updatedAt == this.updatedAt);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<int> id;
  final Value<bool> notifyEnabled;
  final Value<String> notifyAt;
  final Value<String> notifyOffsetsJson;
  final Value<bool> badgeEnabled;
  final Value<String> themeMode;
  final Value<DateTime> updatedAt;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.notifyEnabled = const Value.absent(),
    this.notifyAt = const Value.absent(),
    this.notifyOffsetsJson = const Value.absent(),
    this.badgeEnabled = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.notifyEnabled = const Value.absent(),
    this.notifyAt = const Value.absent(),
    this.notifyOffsetsJson = const Value.absent(),
    this.badgeEnabled = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<Setting> custom({
    Expression<int>? id,
    Expression<bool>? notifyEnabled,
    Expression<String>? notifyAt,
    Expression<String>? notifyOffsetsJson,
    Expression<bool>? badgeEnabled,
    Expression<String>? themeMode,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (notifyEnabled != null) 'notify_enabled': notifyEnabled,
      if (notifyAt != null) 'notify_at': notifyAt,
      if (notifyOffsetsJson != null) 'notify_offsets_json': notifyOffsetsJson,
      if (badgeEnabled != null) 'badge_enabled': badgeEnabled,
      if (themeMode != null) 'theme_mode': themeMode,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<bool>? notifyEnabled,
    Value<String>? notifyAt,
    Value<String>? notifyOffsetsJson,
    Value<bool>? badgeEnabled,
    Value<String>? themeMode,
    Value<DateTime>? updatedAt,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      notifyEnabled: notifyEnabled ?? this.notifyEnabled,
      notifyAt: notifyAt ?? this.notifyAt,
      notifyOffsetsJson: notifyOffsetsJson ?? this.notifyOffsetsJson,
      badgeEnabled: badgeEnabled ?? this.badgeEnabled,
      themeMode: themeMode ?? this.themeMode,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (notifyEnabled.present) {
      map['notify_enabled'] = Variable<bool>(notifyEnabled.value);
    }
    if (notifyAt.present) {
      map['notify_at'] = Variable<String>(notifyAt.value);
    }
    if (notifyOffsetsJson.present) {
      map['notify_offsets_json'] = Variable<String>(notifyOffsetsJson.value);
    }
    if (badgeEnabled.present) {
      map['badge_enabled'] = Variable<bool>(badgeEnabled.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('notifyEnabled: $notifyEnabled, ')
          ..write('notifyAt: $notifyAt, ')
          ..write('notifyOffsetsJson: $notifyOffsetsJson, ')
          ..write('badgeEnabled: $badgeEnabled, ')
          ..write('themeMode: $themeMode, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HourCarryoverEventsTable extends HourCarryoverEvents
    with TableInfo<$HourCarryoverEventsTable, HourCarryoverEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HourCarryoverEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expireDateMeta = const VerificationMeta(
    'expireDate',
  );
  @override
  late final GeneratedColumn<DateTime> expireDate = GeneratedColumn<DateTime>(
    'expire_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hoursMeta = const VerificationMeta('hours');
  @override
  late final GeneratedColumn<int> hours = GeneratedColumn<int>(
    'hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    expireDate,
    hours,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hour_carryover_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<HourCarryoverEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('expire_date')) {
      context.handle(
        _expireDateMeta,
        expireDate.isAcceptableOrUnknown(data['expire_date']!, _expireDateMeta),
      );
    }
    if (data.containsKey('hours')) {
      context.handle(
        _hoursMeta,
        hours.isAcceptableOrUnknown(data['hours']!, _hoursMeta),
      );
    } else if (isInserting) {
      context.missing(_hoursMeta);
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
  HourCarryoverEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HourCarryoverEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      expireDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expire_date'],
      ),
      hours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hours'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HourCarryoverEventsTable createAlias(String alias) {
    return $HourCarryoverEventsTable(attachedDatabase, alias);
  }
}

class HourCarryoverEvent extends DataClass
    implements Insertable<HourCarryoverEvent> {
  final String id;
  final DateTime date;
  final DateTime? expireDate;
  final int hours;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HourCarryoverEvent({
    required this.id,
    required this.date,
    this.expireDate,
    required this.hours,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || expireDate != null) {
      map['expire_date'] = Variable<DateTime>(expireDate);
    }
    map['hours'] = Variable<int>(hours);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HourCarryoverEventsCompanion toCompanion(bool nullToAbsent) {
    return HourCarryoverEventsCompanion(
      id: Value(id),
      date: Value(date),
      expireDate: expireDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expireDate),
      hours: Value(hours),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HourCarryoverEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HourCarryoverEvent(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      expireDate: serializer.fromJson<DateTime?>(json['expireDate']),
      hours: serializer.fromJson<int>(json['hours']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'expireDate': serializer.toJson<DateTime?>(expireDate),
      'hours': serializer.toJson<int>(hours),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HourCarryoverEvent copyWith({
    String? id,
    DateTime? date,
    Value<DateTime?> expireDate = const Value.absent(),
    int? hours,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HourCarryoverEvent(
    id: id ?? this.id,
    date: date ?? this.date,
    expireDate: expireDate.present ? expireDate.value : this.expireDate,
    hours: hours ?? this.hours,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HourCarryoverEvent copyWithCompanion(HourCarryoverEventsCompanion data) {
    return HourCarryoverEvent(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      expireDate: data.expireDate.present
          ? data.expireDate.value
          : this.expireDate,
      hours: data.hours.present ? data.hours.value : this.hours,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HourCarryoverEvent(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('expireDate: $expireDate, ')
          ..write('hours: $hours, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, expireDate, hours, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HourCarryoverEvent &&
          other.id == this.id &&
          other.date == this.date &&
          other.expireDate == this.expireDate &&
          other.hours == this.hours &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HourCarryoverEventsCompanion extends UpdateCompanion<HourCarryoverEvent> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<DateTime?> expireDate;
  final Value<int> hours;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const HourCarryoverEventsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.expireDate = const Value.absent(),
    this.hours = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HourCarryoverEventsCompanion.insert({
    required String id,
    required DateTime date,
    this.expireDate = const Value.absent(),
    required int hours,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       hours = Value(hours);
  static Insertable<HourCarryoverEvent> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<DateTime>? expireDate,
    Expression<int>? hours,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (expireDate != null) 'expire_date': expireDate,
      if (hours != null) 'hours': hours,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HourCarryoverEventsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<DateTime?>? expireDate,
    Value<int>? hours,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return HourCarryoverEventsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      expireDate: expireDate ?? this.expireDate,
      hours: hours ?? this.hours,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (expireDate.present) {
      map['expire_date'] = Variable<DateTime>(expireDate.value);
    }
    if (hours.present) {
      map['hours'] = Variable<int>(hours.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HourCarryoverEventsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('expireDate: $expireDate, ')
          ..write('hours: $hours, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GrantsTable grants = $GrantsTable(this);
  late final $UsagesTable usages = $UsagesTable(this);
  late final $TimeBankTable timeBank = $TimeBankTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $HourCarryoverEventsTable hourCarryoverEvents =
      $HourCarryoverEventsTable(this);
  late final GrantsDao grantsDao = GrantsDao(this as AppDatabase);
  late final UsagesDao usagesDao = UsagesDao(this as AppDatabase);
  late final TimeBankDao timeBankDao = TimeBankDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  late final HourCarryoverEventsDao hourCarryoverEventsDao =
      HourCarryoverEventsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    grants,
    usages,
    timeBank,
    settings,
    hourCarryoverEvents,
  ];
}

typedef $$GrantsTableCreateCompanionBuilder =
    GrantsCompanion Function({
      required String id,
      required DateTime grantDate,
      required double grantedDays,
      required DateTime expireDate,
      Value<String> grantKind,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$GrantsTableUpdateCompanionBuilder =
    GrantsCompanion Function({
      Value<String> id,
      Value<DateTime> grantDate,
      Value<double> grantedDays,
      Value<DateTime> expireDate,
      Value<String> grantKind,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$GrantsTableFilterComposer
    extends Composer<_$AppDatabase, $GrantsTable> {
  $$GrantsTableFilterComposer({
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

  ColumnFilters<DateTime> get grantDate => $composableBuilder(
    column: $table.grantDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grantedDays => $composableBuilder(
    column: $table.grantedDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expireDate => $composableBuilder(
    column: $table.expireDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grantKind => $composableBuilder(
    column: $table.grantKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GrantsTableOrderingComposer
    extends Composer<_$AppDatabase, $GrantsTable> {
  $$GrantsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get grantDate => $composableBuilder(
    column: $table.grantDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grantedDays => $composableBuilder(
    column: $table.grantedDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expireDate => $composableBuilder(
    column: $table.expireDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grantKind => $composableBuilder(
    column: $table.grantKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GrantsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrantsTable> {
  $$GrantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get grantDate =>
      $composableBuilder(column: $table.grantDate, builder: (column) => column);

  GeneratedColumn<double> get grantedDays => $composableBuilder(
    column: $table.grantedDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expireDate => $composableBuilder(
    column: $table.expireDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grantKind =>
      $composableBuilder(column: $table.grantKind, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$GrantsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GrantsTable,
          Grant,
          $$GrantsTableFilterComposer,
          $$GrantsTableOrderingComposer,
          $$GrantsTableAnnotationComposer,
          $$GrantsTableCreateCompanionBuilder,
          $$GrantsTableUpdateCompanionBuilder,
          (Grant, BaseReferences<_$AppDatabase, $GrantsTable, Grant>),
          Grant,
          PrefetchHooks Function()
        > {
  $$GrantsTableTableManager(_$AppDatabase db, $GrantsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> grantDate = const Value.absent(),
                Value<double> grantedDays = const Value.absent(),
                Value<DateTime> expireDate = const Value.absent(),
                Value<String> grantKind = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GrantsCompanion(
                id: id,
                grantDate: grantDate,
                grantedDays: grantedDays,
                expireDate: expireDate,
                grantKind: grantKind,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime grantDate,
                required double grantedDays,
                required DateTime expireDate,
                Value<String> grantKind = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GrantsCompanion.insert(
                id: id,
                grantDate: grantDate,
                grantedDays: grantedDays,
                expireDate: expireDate,
                grantKind: grantKind,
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

typedef $$GrantsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GrantsTable,
      Grant,
      $$GrantsTableFilterComposer,
      $$GrantsTableOrderingComposer,
      $$GrantsTableAnnotationComposer,
      $$GrantsTableCreateCompanionBuilder,
      $$GrantsTableUpdateCompanionBuilder,
      (Grant, BaseReferences<_$AppDatabase, $GrantsTable, Grant>),
      Grant,
      PrefetchHooks Function()
    >;
typedef $$UsagesTableCreateCompanionBuilder =
    UsagesCompanion Function({
      required String id,
      required DateTime date,
      required String type,
      Value<double?> amountDay,
      Value<int?> amountHour,
      Value<String?> memo,
      Value<bool> isInitial,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$UsagesTableUpdateCompanionBuilder =
    UsagesCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<String> type,
      Value<double?> amountDay,
      Value<int?> amountHour,
      Value<String?> memo,
      Value<bool> isInitial,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UsagesTableFilterComposer
    extends Composer<_$AppDatabase, $UsagesTable> {
  $$UsagesTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amountDay => $composableBuilder(
    column: $table.amountDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountHour => $composableBuilder(
    column: $table.amountHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isInitial => $composableBuilder(
    column: $table.isInitial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsagesTableOrderingComposer
    extends Composer<_$AppDatabase, $UsagesTable> {
  $$UsagesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amountDay => $composableBuilder(
    column: $table.amountDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountHour => $composableBuilder(
    column: $table.amountHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isInitial => $composableBuilder(
    column: $table.isInitial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsagesTable> {
  $$UsagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get amountDay =>
      $composableBuilder(column: $table.amountDay, builder: (column) => column);

  GeneratedColumn<int> get amountHour => $composableBuilder(
    column: $table.amountHour,
    builder: (column) => column,
  );

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);

  GeneratedColumn<bool> get isInitial =>
      $composableBuilder(column: $table.isInitial, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UsagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsagesTable,
          Usage,
          $$UsagesTableFilterComposer,
          $$UsagesTableOrderingComposer,
          $$UsagesTableAnnotationComposer,
          $$UsagesTableCreateCompanionBuilder,
          $$UsagesTableUpdateCompanionBuilder,
          (Usage, BaseReferences<_$AppDatabase, $UsagesTable, Usage>),
          Usage,
          PrefetchHooks Function()
        > {
  $$UsagesTableTableManager(_$AppDatabase db, $UsagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<double?> amountDay = const Value.absent(),
                Value<int?> amountHour = const Value.absent(),
                Value<String?> memo = const Value.absent(),
                Value<bool> isInitial = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsagesCompanion(
                id: id,
                date: date,
                type: type,
                amountDay: amountDay,
                amountHour: amountHour,
                memo: memo,
                isInitial: isInitial,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required String type,
                Value<double?> amountDay = const Value.absent(),
                Value<int?> amountHour = const Value.absent(),
                Value<String?> memo = const Value.absent(),
                Value<bool> isInitial = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsagesCompanion.insert(
                id: id,
                date: date,
                type: type,
                amountDay: amountDay,
                amountHour: amountHour,
                memo: memo,
                isInitial: isInitial,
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

typedef $$UsagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsagesTable,
      Usage,
      $$UsagesTableFilterComposer,
      $$UsagesTableOrderingComposer,
      $$UsagesTableAnnotationComposer,
      $$UsagesTableCreateCompanionBuilder,
      $$UsagesTableUpdateCompanionBuilder,
      (Usage, BaseReferences<_$AppDatabase, $UsagesTable, Usage>),
      Usage,
      PrefetchHooks Function()
    >;
typedef $$TimeBankTableCreateCompanionBuilder =
    TimeBankCompanion Function({
      Value<int> id,
      Value<bool> enabled,
      Value<int> remainingHours,
      Value<DateTime> updatedAt,
    });
typedef $$TimeBankTableUpdateCompanionBuilder =
    TimeBankCompanion Function({
      Value<int> id,
      Value<bool> enabled,
      Value<int> remainingHours,
      Value<DateTime> updatedAt,
    });

class $$TimeBankTableFilterComposer
    extends Composer<_$AppDatabase, $TimeBankTable> {
  $$TimeBankTableFilterComposer({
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

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remainingHours => $composableBuilder(
    column: $table.remainingHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TimeBankTableOrderingComposer
    extends Composer<_$AppDatabase, $TimeBankTable> {
  $$TimeBankTableOrderingComposer({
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

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remainingHours => $composableBuilder(
    column: $table.remainingHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TimeBankTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimeBankTable> {
  $$TimeBankTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get remainingHours => $composableBuilder(
    column: $table.remainingHours,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TimeBankTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimeBankTable,
          TimeBankData,
          $$TimeBankTableFilterComposer,
          $$TimeBankTableOrderingComposer,
          $$TimeBankTableAnnotationComposer,
          $$TimeBankTableCreateCompanionBuilder,
          $$TimeBankTableUpdateCompanionBuilder,
          (
            TimeBankData,
            BaseReferences<_$AppDatabase, $TimeBankTable, TimeBankData>,
          ),
          TimeBankData,
          PrefetchHooks Function()
        > {
  $$TimeBankTableTableManager(_$AppDatabase db, $TimeBankTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimeBankTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimeBankTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimeBankTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> remainingHours = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TimeBankCompanion(
                id: id,
                enabled: enabled,
                remainingHours: remainingHours,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> remainingHours = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TimeBankCompanion.insert(
                id: id,
                enabled: enabled,
                remainingHours: remainingHours,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TimeBankTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimeBankTable,
      TimeBankData,
      $$TimeBankTableFilterComposer,
      $$TimeBankTableOrderingComposer,
      $$TimeBankTableAnnotationComposer,
      $$TimeBankTableCreateCompanionBuilder,
      $$TimeBankTableUpdateCompanionBuilder,
      (
        TimeBankData,
        BaseReferences<_$AppDatabase, $TimeBankTable, TimeBankData>,
      ),
      TimeBankData,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<bool> notifyEnabled,
      Value<String> notifyAt,
      Value<String> notifyOffsetsJson,
      Value<bool> badgeEnabled,
      Value<String> themeMode,
      Value<DateTime> updatedAt,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<bool> notifyEnabled,
      Value<String> notifyAt,
      Value<String> notifyOffsetsJson,
      Value<bool> badgeEnabled,
      Value<String> themeMode,
      Value<DateTime> updatedAt,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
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

  ColumnFilters<bool> get notifyEnabled => $composableBuilder(
    column: $table.notifyEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notifyAt => $composableBuilder(
    column: $table.notifyAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notifyOffsetsJson => $composableBuilder(
    column: $table.notifyOffsetsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get badgeEnabled => $composableBuilder(
    column: $table.badgeEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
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

  ColumnOrderings<bool> get notifyEnabled => $composableBuilder(
    column: $table.notifyEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notifyAt => $composableBuilder(
    column: $table.notifyAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notifyOffsetsJson => $composableBuilder(
    column: $table.notifyOffsetsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get badgeEnabled => $composableBuilder(
    column: $table.badgeEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get notifyEnabled => $composableBuilder(
    column: $table.notifyEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notifyAt =>
      $composableBuilder(column: $table.notifyAt, builder: (column) => column);

  GeneratedColumn<String> get notifyOffsetsJson => $composableBuilder(
    column: $table.notifyOffsetsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get badgeEnabled => $composableBuilder(
    column: $table.badgeEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> notifyEnabled = const Value.absent(),
                Value<String> notifyAt = const Value.absent(),
                Value<String> notifyOffsetsJson = const Value.absent(),
                Value<bool> badgeEnabled = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                notifyEnabled: notifyEnabled,
                notifyAt: notifyAt,
                notifyOffsetsJson: notifyOffsetsJson,
                badgeEnabled: badgeEnabled,
                themeMode: themeMode,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> notifyEnabled = const Value.absent(),
                Value<String> notifyAt = const Value.absent(),
                Value<String> notifyOffsetsJson = const Value.absent(),
                Value<bool> badgeEnabled = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SettingsCompanion.insert(
                id: id,
                notifyEnabled: notifyEnabled,
                notifyAt: notifyAt,
                notifyOffsetsJson: notifyOffsetsJson,
                badgeEnabled: badgeEnabled,
                themeMode: themeMode,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $$HourCarryoverEventsTableCreateCompanionBuilder =
    HourCarryoverEventsCompanion Function({
      required String id,
      required DateTime date,
      Value<DateTime?> expireDate,
      required int hours,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$HourCarryoverEventsTableUpdateCompanionBuilder =
    HourCarryoverEventsCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<DateTime?> expireDate,
      Value<int> hours,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$HourCarryoverEventsTableFilterComposer
    extends Composer<_$AppDatabase, $HourCarryoverEventsTable> {
  $$HourCarryoverEventsTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expireDate => $composableBuilder(
    column: $table.expireDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hours => $composableBuilder(
    column: $table.hours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HourCarryoverEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $HourCarryoverEventsTable> {
  $$HourCarryoverEventsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expireDate => $composableBuilder(
    column: $table.expireDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hours => $composableBuilder(
    column: $table.hours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HourCarryoverEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HourCarryoverEventsTable> {
  $$HourCarryoverEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get expireDate => $composableBuilder(
    column: $table.expireDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hours =>
      $composableBuilder(column: $table.hours, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$HourCarryoverEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HourCarryoverEventsTable,
          HourCarryoverEvent,
          $$HourCarryoverEventsTableFilterComposer,
          $$HourCarryoverEventsTableOrderingComposer,
          $$HourCarryoverEventsTableAnnotationComposer,
          $$HourCarryoverEventsTableCreateCompanionBuilder,
          $$HourCarryoverEventsTableUpdateCompanionBuilder,
          (
            HourCarryoverEvent,
            BaseReferences<
              _$AppDatabase,
              $HourCarryoverEventsTable,
              HourCarryoverEvent
            >,
          ),
          HourCarryoverEvent,
          PrefetchHooks Function()
        > {
  $$HourCarryoverEventsTableTableManager(
    _$AppDatabase db,
    $HourCarryoverEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HourCarryoverEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HourCarryoverEventsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HourCarryoverEventsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<DateTime?> expireDate = const Value.absent(),
                Value<int> hours = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HourCarryoverEventsCompanion(
                id: id,
                date: date,
                expireDate: expireDate,
                hours: hours,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                Value<DateTime?> expireDate = const Value.absent(),
                required int hours,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HourCarryoverEventsCompanion.insert(
                id: id,
                date: date,
                expireDate: expireDate,
                hours: hours,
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

typedef $$HourCarryoverEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HourCarryoverEventsTable,
      HourCarryoverEvent,
      $$HourCarryoverEventsTableFilterComposer,
      $$HourCarryoverEventsTableOrderingComposer,
      $$HourCarryoverEventsTableAnnotationComposer,
      $$HourCarryoverEventsTableCreateCompanionBuilder,
      $$HourCarryoverEventsTableUpdateCompanionBuilder,
      (
        HourCarryoverEvent,
        BaseReferences<
          _$AppDatabase,
          $HourCarryoverEventsTable,
          HourCarryoverEvent
        >,
      ),
      HourCarryoverEvent,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GrantsTableTableManager get grants =>
      $$GrantsTableTableManager(_db, _db.grants);
  $$UsagesTableTableManager get usages =>
      $$UsagesTableTableManager(_db, _db.usages);
  $$TimeBankTableTableManager get timeBank =>
      $$TimeBankTableTableManager(_db, _db.timeBank);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$HourCarryoverEventsTableTableManager get hourCarryoverEvents =>
      $$HourCarryoverEventsTableTableManager(_db, _db.hourCarryoverEvents);
}
