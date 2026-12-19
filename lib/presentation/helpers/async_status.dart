import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AsyncStatus {
  AsyncStatus._();

  static AppContentStatus ofList<T>(AsyncValue<List<T>> value) {
    if (value.hasError && !value.isLoading) {
      return AppContentStatus.error;
    }
    final List<T>? items = value.value;
    if (items == null) {
      return AppContentStatus.loading;
    }
    return items.isEmpty ? AppContentStatus.empty : AppContentStatus.content;
  }

  static AppContentStatus ofItem<T>(AsyncValue<T> value) {
    if (value.hasError && !value.isLoading) {
      return AppContentStatus.error;
    }
    return value.hasValue ? AppContentStatus.content : AppContentStatus.loading;
  }
}
