import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notification/main.dart';
import 'package:notification/widget/custom_button.dart';

class HomePage extends StatefulWidget{
  static const routeName = "/";

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NotificationHelper _notificationHelper = NotificationHelper();

  @override
  void initState() {
    super.initState();
    _notificationHelper.configureSelectNotificationSubject(context, DetailPage.routeName);
    _notificationHelper.configureDidReceiveLocalNotificationSubject(context, DetailPage.routeName);
  }

  @override
  void dispose() {
    selectNotificationSubject.close();
    DidReceiveLocalNotificationSubject.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('simple Notification'),
        ),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: <Widget>[
                CustomButton(
                  text: 'Show plain notification with payload',
                  onPressed: () async{
                    await _notificationHelper.showNotification(flutterLocalNotificationsPlugin);
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

