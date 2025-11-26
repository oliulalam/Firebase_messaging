import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseNotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  FirebaseNotificationService._();
  static final FirebaseNotificationService instance = FirebaseNotificationService._();

  Future<void> initialize() async{
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    //Foreground mode
    FirebaseMessaging.onMessage.listen(( RemoteMessage message){
      print(message.notification?.title);
      print(message.notification?.body);
      print(message.data);
    });


    //Background mode
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message){
      print(message.notification?.title);
      print(message.notification?.body);
      print(message.data);
    });

    //terminated
    FirebaseMessaging.onBackgroundMessage(doNothing);
    String? token = await getToken();
    print(token);
  }

  //user token get korar jonno 1 to 1 user notification
  Future<String?> getToken() async{
   String? token = await _firebaseMessaging.getToken();
   return token;
  }

  Future<void> onTokenRefresh() async{
    _firebaseMessaging.onTokenRefresh.listen((token){
      //call an api
      //send new token
    });
  }

  //terminate er function banate hoy
  Future<void> doNothing(RemoteMessage remoteMessage) async{

  }
  
}