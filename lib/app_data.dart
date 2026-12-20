// The sample layer uses the same feature widgets without initializing Firebase.
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

const showcaseDemo = bool.fromEnvironment('SHOWCASE_DEMO');

class DataDocument {
  DataDocument(this.id, this.value);
  final String id;
  final Map<String, dynamic>? value;
  bool get exists => value != null;
  Map<String, dynamic>? data() => value;
}

class DataQuery {
  DataQuery(this.docs);
  final List<DataDocument> docs;
}

class AppData {
  static final changes = StreamController<int>.broadcast(sync: true);
  static int revision = 0;
  static final completed = <String>{};
  static final Map<String, List<Map<String, dynamic>>> records = {};
  static final exercises = <Map<String, dynamic>>[
    {
      'name': 'Sample wall push-up',
      'reps': '2 sets × 8 · fictional activity',
      'video': '',
    },
    {
      'name': 'Sample seated shoulder rotation',
      'reps': '2 sets × 10 · fictional activity',
      'video': '',
    },
  ];
  static void notify() => changes.add(++revision);
  static void reset() {
    records.clear();
    completed.clear();
    notify();
  }

  static void complete(String activity) {
    completed.add(activity);
    notify();
  }

  static Map<String, dynamic>? sampleDocument(String collection) {
    if (collection == 'users') {
      return {
        'joinDate': Timestamp.fromDate(
          DateTime.now().subtract(const Duration(days: 6)),
        ),
      };
    }
    if (collection == 'program' || collection == 'mobility') {
      return {
        for (final day in [
          'monday_workout',
          'tuesday_workout',
          'wednesday_workout',
          'thursday_workout',
          'friday_workout',
          'saturday_workout',
          'exercises',
        ])
          day: exercises,
      };
    }
    if (collection == 'nutrition_log') {
      return Map<String, dynamic>.from(
        records['nutrition_log']?.firstOrNull ??
            {
              'total_calories': 1800,
              'total_protein': 70,
              'water_liters': 1.5,
              'sleep_hours': 7,
            },
      );
    }
    return {};
  }

  static Stream<DataDocument> document(String collection, String id) {
    if (!showcaseDemo) {
      final actualId = collection == 'users'
          ? FirebaseAuth.instance.currentUser?.uid
          : id;
      return FirebaseFirestore.instance
          .collection(collection)
          .doc(actualId)
          .snapshots()
          .map((d) => DataDocument(d.id, d.data()));
    }
    return _sampleStream(() => DataDocument(id, sampleDocument(collection)));
  }

  static Stream<DataQuery> query(String collection) {
    if (!showcaseDemo) {
      return FirebaseFirestore.instance
          .collection(collection)
          .orderBy('timestamp', descending: false)
          .snapshots()
          .map(
            (q) => DataQuery(
              q.docs.map((d) => DataDocument(d.id, d.data())).toList(),
            ),
          );
    }
    return _sampleStream(() {
      final values =
          records[collection] ??
          (collection == 'progress_log'
              ? [
                  {
                    'weight': 72.0,
                    'chest': 94,
                    'arms': 30,
                    'waist': 80,
                    'thighs': 50,
                  },
                  {
                    'weight': 71.5,
                    'chest': 94,
                    'arms': 30,
                    'waist': 79,
                    'thighs': 50,
                  },
                ]
              : []);
      return DataQuery([
        for (var i = 0; i < values.length; i++)
          DataDocument('$i', Map<String, dynamic>.from(values[i])),
      ]);
    });
  }

  static Stream<T> _sampleStream<T>(T Function() read) async* {
    yield read();
    yield* changes.stream.map((_) => read());
  }

  static Future<void> add(String collection, Map<String, dynamic> value) async {
    if (!showcaseDemo) {
      await FirebaseFirestore.instance.collection(collection).add(value);
      return;
    }
    if (collection == 'progress_log' && !records.containsKey(collection)) {
      records[collection] = [
        {'weight': 72.0, 'chest': 94, 'arms': 30, 'waist': 80, 'thighs': 50},
        {'weight': 71.5, 'chest': 94, 'arms': 30, 'waist': 79, 'thighs': 50},
      ];
    }
    (records[collection] ??= []).add({...value, 'timestamp': Timestamp.now()});
    notify();
  }

  static Future<void> nutrition(
    String id,
    String field,
    num amount,
    bool increment,
  ) async {
    if (!showcaseDemo) {
      await FirebaseFirestore.instance.collection('nutrition_log').doc(id).set({
        field: increment ? FieldValue.increment(amount) : amount,
      }, SetOptions(merge: true));
      return;
    }
    final value = sampleDocument('nutrition_log')!;
    value[field] = increment ? (value[field] as num? ?? 0) + amount : amount;
    records['nutrition_log'] = [value];
    notify();
  }
}
