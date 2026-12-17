import 'package:firebase_core/firebase_core.dart';

/// Explicit local configuration. No default project or account is connected.
FirebaseOptions? firebaseOptionsFrom(Map<String, String> values) {
  const required = ['apiKey', 'appId', 'messagingSenderId', 'projectId'];
  if (required.any((key) => (values[key] ?? '').trim().isEmpty)) return null;
  return FirebaseOptions(
    apiKey: values['apiKey']!,
    appId: values['appId']!,
    messagingSenderId: values['messagingSenderId']!,
    projectId: values['projectId']!,
    authDomain: values['authDomain'],
    storageBucket: values['storageBucket'],
  );
}

const localFirebaseValues = {
  'apiKey': String.fromEnvironment('FIREBASE_API_KEY'),
  'appId': String.fromEnvironment('FIREBASE_APP_ID'),
  'messagingSenderId': String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID'),
  'projectId': String.fromEnvironment('FIREBASE_PROJECT_ID'),
  'authDomain': String.fromEnvironment('FIREBASE_AUTH_DOMAIN'),
  'storageBucket': String.fromEnvironment('FIREBASE_STORAGE_BUCKET'),
};
