import 'package:demo/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:demo/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:demo/ui/views/home/home_view.dart';
import 'package:demo/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:demo/ui/views/timeline/timeline_view.dart';
import 'package:demo/services/posts_service.dart';
import 'package:demo/ui/views/todolist/todolist_view.dart';
import 'package:demo/services/todolist_service.dart';
import 'package:demo/ui/views/login/login_view.dart';
import 'package:demo/services/authentication_service.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    MaterialRoute(page: TimelineView),
    MaterialRoute(page: TodolistView),
    MaterialRoute(page: LoginView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: PostsService),
    LazySingleton(classType: TodolistService),
    LazySingleton(classType: AuthenticationService),
// @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
