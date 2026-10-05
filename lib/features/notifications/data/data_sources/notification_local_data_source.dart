import 'dart:convert';

import 'package:shaoni/core/error/failure.dart';
import 'package:shaoni/core/local_storage/local_storage.dart';
import 'package:shaoni/core/local_storage/storage_keys.dart';

import '../models/notification_model.dart';

abstract class NotificationLocalDataSource {
  Future cacheNotifications({required NotificationsPageModel page});
  Future<NotificationsPageModel> getNotifications();
}

class NotificationLocalDataSourceImp implements NotificationLocalDataSource {
  final LocalStorage _storage;

  const NotificationLocalDataSourceImp(this._storage);

  @override
  Future cacheNotifications({required NotificationsPageModel page}) async {
    await _storage.cacheString(
      key: StorageKeys.notificationsPage.name,
      value: jsonEncode(page.toJson()),
    );
  }

  @override
  Future<NotificationsPageModel> getNotifications() async {
    final String? cached =
        _storage.getString(key: StorageKeys.notificationsPage.name);
    if (cached != null) {
      return NotificationsPageModel.fromJson(jsonDecode(cached));
    }
    throw CacheFailure();
  }
}
