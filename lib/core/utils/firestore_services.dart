import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_app_c16_sat/models/event_data.dart';

class FirestoreServices {
  static const String collectionName = 'events_table';

  static CollectionReference<EventData> getCollectionRef() {
    return FirebaseFirestore.instance
        .collection(collectionName)
        .withConverter<EventData>(
          fromFirestore: (snapshot, _) =>
              EventData.fromFirestore(snapshot.data()!),
          toFirestore: (eventData, options) => eventData.toFirestore(),
        );
  }

  static Future<void> addNewEvent(EventData eventData) {
    final CollectionReference<EventData> collectionRef = getCollectionRef();
    final DocumentReference<EventData> docRef = collectionRef.doc();
    eventData.eventId = docRef.id;
    return docRef.set(eventData);
  }

  static Future<List<EventData>> getAllEvens() async {
    final CollectionReference<EventData> collectionRef = getCollectionRef();
    final QuerySnapshot<EventData> data = await collectionRef.get();

    return data.docs.map((e) {
      return e.data();
    }).toList();
  }

  static Stream<QuerySnapshot<EventData>> getStreamOfEvent(String categoryId) {
    final Query<EventData> collectionRef = getCollectionRef().where(
      "categoryId",
      isEqualTo: categoryId,
    );
    return collectionRef.snapshots();
  }

  static Stream<QuerySnapshot<EventData>> getFavouriteOfEvent() {
    final Query<EventData> collectionRef = getCollectionRef().where(
      "isFavourite",
      isEqualTo: true,
    );
    return collectionRef.snapshots();
  }

  static Future<void> updateEvent(EventData eventData) {
    final CollectionReference<EventData> collectionRef = getCollectionRef();
    final DocumentReference<EventData> docRef = collectionRef.doc(
      eventData.eventId,
    );
    return docRef.update(eventData.toFirestore());
  }

  static Future<void> deleteEvent(EventData eventData) {
    final CollectionReference<EventData> collectionRef = getCollectionRef();
    final DocumentReference<EventData> docRef = collectionRef.doc(
      eventData.eventId,
    );
    return docRef.delete();
  }
}
