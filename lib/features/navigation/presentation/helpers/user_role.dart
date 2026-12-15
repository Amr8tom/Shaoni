import '../../../auth/domain/entities/user_entity.dart';

extension UserRole on UserEntity? {
  /// Same rule as the "submitted requests" tab and the manager requests
  /// (job title == 'manager'): managers see the approvals tab.
  bool get isManager => this?.jobTitle?.toLowerCase() == 'manager';
}
