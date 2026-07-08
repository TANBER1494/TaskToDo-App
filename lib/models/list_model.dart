class TaskList {
  final int id;
  final String name;
  
  final String userId;
  final bool isSynced;

  const TaskList({
    required this.id,
    required this.name,
    required this.userId,
    this.isSynced = false,
  });

  // ===========================
  // Convert TaskList -> Map
  // ===========================

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'userId': userId,
      'isSynced': isSynced ? 1 : 0,
    };
  }

  // ===========================
  // Convert Map -> TaskList
  // ===========================

  factory TaskList.fromMap(Map<String, dynamic> map) {
    return TaskList(
      id: map['id'] as int,
      name: map['name'] as String,
      userId: map['userId'] as String? ?? '',
      isSynced: map['isSynced'] == 1,
    );
  }

  // ===========================
  // CopyWith
  // ===========================

  TaskList copyWith({
    int? id,
    String? name,
    String? userId,
    bool? isSynced,
  }) {
    return TaskList(
      id: id ?? this.id,
      name: name ?? this.name,
      userId: userId ?? this.userId,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  String toString() {
    return 'TaskList(id: $id, name: $name, userId: $userId, isSynced: $isSynced)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TaskList &&
        other.id == id &&
        other.name == name &&
        other.userId == userId &&
        other.isSynced == isSynced;
  }

  @override
  int get hashCode => Object.hash(id, name, userId, isSynced);
}