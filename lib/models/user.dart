enum UserRole { owner, admin, contractor, teacher, employee }

enum RoleType { management, execution, academic, support }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  RoleType get roleType {
    switch (role) {
      case UserRole.owner:
      case UserRole.admin:
        return RoleType.management;
      case UserRole.contractor:
        return RoleType.execution;
      case UserRole.teacher:
        return RoleType.academic;
      case UserRole.employee:
        return RoleType.support;
    }
  }

  String get displayName {
    switch (role) {
      case UserRole.owner:
        return 'Owner';
      case UserRole.admin:
        return 'Administrator';
      case UserRole.contractor:
        return 'Contractor';
      case UserRole.teacher:
        return 'Teacher';
      case UserRole.employee:
        return 'Employee';
    }
  }
} 