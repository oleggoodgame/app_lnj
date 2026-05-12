import 'dart:convert';

class AchievementEntity {
  final String id;
  final String name;
  final String description;
  final String iconKey; 
  AchievementEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.iconKey,
  });

  AchievementEntity copyWith({
    String? id,
    String? name,
    String? description,
    String? iconKey,
  }) {
    return AchievementEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconKey: iconKey ?? this.iconKey,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'iconKey': iconKey,
    };
  }

  factory AchievementEntity.fromMap(Map<String, dynamic> map) {
    return AchievementEntity(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      iconKey: map['iconKey'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AchievementEntity.fromJson(String source) => AchievementEntity.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AchievementEntity(id: $id, name: $name, description: $description, iconKey: $iconKey)';
  }

  @override
  bool operator ==(covariant AchievementEntity other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.name == name &&
      other.description == description &&
      other.iconKey == iconKey;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      description.hashCode ^
      iconKey.hashCode;
  }
}
