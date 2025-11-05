# lib/data/ Coding Rules & Guidelines

## 1. Database Tables (lib/data/database/tables/)

### Drift File Structure
```drift
import 'related_table.drift';

CREATE TABLE table_name (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    column_name TYPE CONSTRAINTS,
    foreign_key INTEGER REFERENCES other_table ON DELETE CASCADE,
    created_at INTEGER DEFAULT (strftime('%s', 'now')) NOT NULL,
    updated_at INTEGER DEFAULT (strftime('%s', 'now')) NOT NULL
);

-- Create Query (MUST include RETURNING *)
createTableName: INSERT OR REPLACE INTO table_name (column1, column2, ...)
    VALUES (:column1, :column2, ...) RETURNING *;

-- Read Queries
getAllTableNames: SELECT * FROM table_name;
getTableNameById: SELECT * FROM table_name WHERE id = :id;

-- Update Query
updateTableName: UPDATE table_name SET column = :value, updated_at = strftime('%s', 'now') WHERE id = :id;

-- Delete Query
deleteTableName: DELETE FROM table_name WHERE id = :id;
softDeleteTableName: UPDATE table_name SET is_deleted = TRUE WHERE id = :id;
```

### Important Rules for Drift Files:
1. **ALWAYS use `RETURNING *`** in all INSERT queries
2. Use `INTEGER` for timestamps (Unix epoch in seconds)
3. Use `strftime('%s', 'now')` for default timestamps
4. Add `ON DELETE CASCADE` for foreign keys where child should be deleted
5. Add `ON DELETE SET NULL` for foreign keys where reference should be nullified
6. Use `is_deleted BOOLEAN DEFAULT FALSE` for soft deletes
7. Name conventions:
   - Table names: lowercase with underscore (e.g., `server_member`)
   - Column names: snake_case (e.g., `created_at`)
   - Query names: camelCase (e.g., `createServerMember`)

---

## 2. Repository Services (lib/data/repo/)

### Service File Structure
```dart
import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class TableNameService {
  // Singleton pattern
  static final _instance = TableNameService._internal();
  factory TableNameService() => _instance;
  TableNameService._internal();

  // CREATE - Returns the created object
  Future<TableNameData> createTableName({
    required Type param1,
    Type? optionalParam,
  }) async {
    final result = await db.createTableName(param1, optionalParam);
    return result.first; // Extract first element from RETURNING * list
  }

  // READ - Stream for reactive updates
  Stream<List<TableNameData>> getAllTableNames() {
    return db.getAllTableNames().watch();
  }

  // READ - Single item stream
  Stream<TableNameData?> getTableNameById(int id) {
    return db.getTableNameById(id).watchSingleOrNull();
  }

  // READ - Selectable for one-time queries
  Selectable<TableNameData> getTableNamesByFilter(int filterId) {
    return db.getTableNamesByFilter(filterId);
  }

  // UPDATE
  Future<bool> updateTableName({
    required int id,
    required Type newValue,
  }) async {
    return await db.updateTableName(newValue, id) > 0;
  }

  // DELETE
  Future<int> deleteTableName(int id) async {
    return await db.deleteTableName(id);
  }

  // SOFT DELETE
  Future<int> softDeleteTableName(int id) async {
    return await db.softDeleteTableName(id);
  }
}
```

### Important Rules for Service Files:

#### CREATE Methods:
1. **Return Type**: `Future<XxxData>` (NOT `Future<int>`)
2. **Pattern**:
   ```dart
   Future<TableNameData> createTableName(...) async {
     final result = await db.createTableName(...);
     return result.first; // MUST use .first to extract from list
   }
   ```
3. Name format: `createXxx` (e.g., `createServer`, `createMessage`)

#### READ Methods:
1. **For Lists (reactive)**:
   - Return Type: `Stream<List<XxxData>>`
   - Use `.watch()` for real-time updates
   ```dart
   Stream<List<UserData>> getAllUsers() {
     return db.getAllUsers().watch();
   }
   ```

2. **For Single Item (reactive)**:
   - Return Type: `Stream<XxxData?>`
   - Use `.watchSingleOrNull()`
   ```dart
   Stream<UserData?> getUserById(int id) {
     return db.getUserById(id).watchSingleOrNull();
   }
   ```

3. **For One-time Queries**:
   - Return Type: `Selectable<XxxData>`
   - No `.watch()`, let caller decide
   ```dart
   Selectable<MessageData> getMessagesByUserId(int userId) {
     return db.getMessagesByUserId(userId);
   }
   ```

#### UPDATE Methods:
1. Return Type: `Future<bool>` or `Future<int>`
2. Return `> 0` check for boolean result
   ```dart
   Future<bool> updateUser(...) async {
     return await db.updateUser(...) > 0;
   }
   ```

#### DELETE Methods:
1. Return Type: `Future<int>` (number of rows affected)
2. Provide both hard and soft delete when applicable

#### Silent Mode Support:
For operations that shouldn't trigger reactive updates:
```dart
Future<UserData> createUser({
  required String username,
  bool isSilent = false,
}) async {
  final mydb = isSilent ? silentDb : db;
  final result = await mydb.createUser(username);
  return result.first;
}
```

---

## 3. General Best Practices

### Naming Conventions:
- **Files**: `snake_case.dart` (e.g., `server_member_service.dart`)
- **Classes**: `PascalCase` (e.g., `ServerMemberService`)
- **Methods**: `camelCase` (e.g., `createServerMember`)
- **Variables**: `camelCase` (e.g., `serverId`, `isDeleted`)
- **Constants**: `UPPER_SNAKE_CASE` (e.g., `MAX_RETRIES`)

### Error Handling:
```dart
Future<UserData?> createUser(...) async {
  try {
    final result = await db.createUser(...);
    return result.first;
  } catch (e) {
    print('Error creating user: $e');
    return null;
  }
}
```

### Transaction Support:
For operations involving multiple tables:
```dart
Future<ChannelData> createChannel(...) async {
  return await db.transaction(() async {
    final channel = await db.createChannel(...);
    // Additional operations
    await db.createChannelPermission(...);
    return channel.first;
  });
}
```

### Type Safety:
- Always use nullable types (`?`) for optional parameters
- Use `required` keyword for mandatory parameters
- Specify default values where appropriate

### Documentation:
Add comments for complex business logic:
```dart
/// Creates a new server with default role and owner permissions
///
/// Returns the created server data including auto-generated ID
/// Throws [DatabaseException] if creation fails
Future<ServerData> createServer({...}) async {
  // Implementation
}
```

---

## 4. Common Patterns

### Pagination:
```dart
Selectable<MessageData> getMessagesPaginated({
  required int limit,
  required int offset,
}) {
  return (db.select(db.message)
    ..limit(limit, offset: offset)
    ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
}
```

### Filtering:
```dart
Selectable<UserData> getActiveUsers() {
  return (db.select(db.user)
    ..where((tbl) => tbl.isDeleted.equals(false))).get();
}
```

### Joins:
```dart
Selectable<GetServerMembersResult> getServerMembers(int serverId) {
  return db.getServerMembersByServerId(serverId); // Defined in drift
}
```

---

## 5. Testing Checklist

Before committing changes to `lib/data/`:

- [ ] All CREATE queries have `RETURNING *`
- [ ] All service create methods return `XxxData` type
- [ ] All service create methods use `.first` to extract data
- [ ] Streams use `.watch()` for reactive queries
- [ ] Single items use `.watchSingleOrNull()`
- [ ] Foreign keys have proper `ON DELETE` clauses
- [ ] Soft delete columns added where needed
- [ ] Timestamps use Unix epoch (seconds)
- [ ] Silent mode supported for bulk operations
- [ ] Proper error handling implemented
- [ ] Code follows naming conventions

---

## 6. Example: Complete Implementation

### Drift File (`server.drift`):
```drift
CREATE TABLE server (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL,
    owner_id INTEGER NOT NULL REFERENCES user ON DELETE CASCADE,
    is_deleted BOOLEAN DEFAULT FALSE,
    created_at INTEGER DEFAULT (strftime('%s', 'now')) NOT NULL,
    updated_at INTEGER DEFAULT (strftime('%s', 'now')) NOT NULL
);

createServer: INSERT OR REPLACE INTO server (id, name, owner_id)
    VALUES (:id, :name, :owner_id) RETURNING *;

getAllServers: SELECT * FROM server WHERE is_deleted = FALSE;
getServerById: SELECT * FROM server WHERE id = :id;
updateServer: UPDATE server SET name = :name, updated_at = strftime('%s', 'now') WHERE id = :id;
deleteServer: DELETE FROM server WHERE id = :id;
softDeleteServer: UPDATE server SET is_deleted = TRUE WHERE id = :id;
```

### Service File (`server_service.dart`):
```dart
import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ServerService {
  static final _instance = ServerService._internal();
  factory ServerService() => _instance;
  ServerService._internal();

  Future<ServerData> createServer({
    required int id,
    required String name,
    required int ownerId,
  }) async {
    final result = await db.createServer(id, name, ownerId);
    return result.first;
  }

  Stream<List<ServerData>> getAllServers() {
    return db.getAllServers().watch();
  }

  Stream<ServerData?> getServerById(int id) {
    return db.getServerById(id).watchSingleOrNull();
  }

  Future<bool> updateServer({
    required int id,
    required String name,
  }) async {
    return await db.updateServer(name, id) > 0;
  }

  Future<int> deleteServer(int id) async {
    return await db.deleteServer(id);
  }

  Future<int> softDeleteServer(int id) async {
    return await db.softDeleteServer(id);
  }
}
```

---

## 7. Quick Reference

| Operation | Return Type | Pattern |
|-----------|-------------|---------|
| Create | `Future<XxxData>` | `result.first` |
| Get All (Stream) | `Stream<List<XxxData>>` | `.watch()` |
| Get One (Stream) | `Stream<XxxData?>` | `.watchSingleOrNull()` |
| Get (Query) | `Selectable<XxxData>` | Return query directly |
| Update | `Future<bool>` | `await db.update() > 0` |
| Delete | `Future<int>` | `await db.delete()` |

---

**Remember**: Consistency is key! Follow these patterns throughout the entire `lib/data/` directory.
