import '../data/mock_data.dart';
import '../models/bubble_plan.dart';
import '../models/enums.dart';
import '../models/place.dart';

class ItineraryService {
  static ItineraryPlan generate({
    required String query,
    required AppMode mode,
    required List<BubblePlan> bubbles,
    List<Place>? nearPlaces,
  }) {
    final q = query.toLowerCase();
    final places = nearPlaces ?? MockData.places(mode: mode);

    if (q.contains('near me') || q.contains('suggest near')) {
      return _nearYou(places, bubbles);
    }

    if (q.contains('tourist') && q.contains('food') || q.contains('traditional')) {
      return _foodTour(places, bubbles);
    }
    if (q.contains('tonight') || q.contains('20') || q.contains('fun')) {
      return _eveningPlan(places, bubbles, budget: 20);
    }
    if (q.contains('alone') || q.contains('meet') || q.contains('safe')) {
      return _safeSocial(places, bubbles);
    }
    if (q.contains('chill') || q.contains('music') || q.contains('evening')) {
      return _chillEvening(places, bubbles);
    }
    if (q.contains('move') || q.contains('transport')) {
      return _mobilityHelp(places);
    }
    return _surprise(places, bubbles);
  }

  static ItineraryPlan _foodTour(List<Place> places, List<BubblePlan> bubbles) {
    final food = places.firstWhere((p) => p.name.contains('Hani'));
    final cafe = places.firstWhere((p) => p.name.contains('Soma'));
    return ItineraryPlan(
      title: 'Traditional food & culture',
      summary: 'A tourist-friendly route through Prishtina — public spots only.',
      stops: [
        ItineraryStop(
          order: 1,
          title: 'Traditional lunch',
          subtitle: 'Try flija & local dishes',
          placeName: food.name,
          lat: food.lat,
          lng: food.lng,
          durationMinutes: 90,
          costEur: 15,
          safetyNote: 'Verified business · public dining room',
        ),
        ItineraryStop(
          order: 2,
          title: 'Coffee & city stories',
          subtitle: 'Relax and meet locals',
          placeName: cafe.name,
          lat: cafe.lat,
          lng: cafe.lng,
          durationMinutes: 60,
          costEur: 5,
          safetyNote: 'Great for first meetings · well-lit area',
        ),
      ],
      totalCostEur: 20,
      totalWalkMinutes: 18,
      safetyNotes: [
        'Meet only in public venues',
        'Share your plan with emergency contact',
        'Join open Bubbles from verified hosts',
      ],
      suggestedBubbleIds: bubbles
          .where((b) => b.title.toLowerCase().contains('tourist') || b.title.toLowerCase().contains('food'))
          .map((b) => b.id)
          .take(2)
          .toList(),
    );
  }

  static ItineraryPlan _eveningPlan(List<Place> places, List<BubblePlan> bubbles, {required double budget}) {
    final stops = <ItineraryStop>[];
    final cafe = places.where((p) => p.vibes.contains(VibeTag.chill)).first;
    stops.add(ItineraryStop(
      order: 1,
      title: 'Warm-up drinks',
      subtitle: cafe.name,
      placeName: cafe.name,
      lat: cafe.lat,
      lng: cafe.lng,
      durationMinutes: 60,
      costEur: 6,
    ));
    if (places.any((p) => p.hasLiveEvent)) {
      final club = places.firstWhere((p) => p.hasLiveEvent);
      stops.add(ItineraryStop(
        order: 2,
        title: 'Live music',
        subtitle: club.eventTitle ?? 'Event tonight',
        placeName: club.name,
        lat: club.lat,
        lng: club.lng,
        durationMinutes: 120,
        costEur: 12,
        safetyNote: '18+ · verified venue · stay in public areas',
      ));
    }
    return ItineraryPlan(
      title: 'Fun tonight under €${budget.toInt()}',
      summary: 'Chill start → live music. Walking route included.',
      stops: stops,
      totalCostEur: stops.fold(0.0, (s, e) => s + (e.costEur ?? 0)),
      totalWalkMinutes: 22,
      safetyNotes: ['Use well-lit streets', 'Share live location with a friend'],
      suggestedBubbleIds: bubbles.where((b) => b.category == BubbleCategory.music).map((b) => b.id).toList(),
    );
  }

  static ItineraryPlan _safeSocial(List<Place> places, List<BubblePlan> bubbles) {
    final cafe = places.firstWhere((p) => p.name.contains('Soma'));
    return ItineraryPlan(
      title: 'Meet people safely',
      summary: 'Public café meetup + optional group Bubble join.',
      stops: [
        ItineraryStop(
          order: 1,
          title: 'Public meetup spot',
          subtitle: 'Daylight-friendly café',
          placeName: cafe.name,
          lat: cafe.lat,
          lng: cafe.lng,
          durationMinutes: 75,
          costEur: 5,
          safetyNote: 'No private homes · verified hosts only for Bubbles',
        ),
      ],
      totalCostEur: 5,
      totalWalkMinutes: 8,
      safetyNotes: [
        'Verify host badge before joining',
        'Use in-app report if uncomfortable',
      ],
      suggestedBubbleIds: bubbles.where((b) => b.hostSafetyScore >= 4.0 || b.hostReviewCount == 0).map((b) => b.id).take(2).toList(),
    );
  }

  static ItineraryPlan _chillEvening(List<Place> places, List<BubblePlan> bubbles) {
    return _eveningPlan(places, bubbles, budget: 25);
  }

  static ItineraryPlan _mobilityHelp(List<Place> places) {
    final a = places[0];
    final b = places.length > 1 ? places[1] : places[0];
    return ItineraryPlan(
      title: 'Getting around Prishtina',
      summary: 'Multi-stop route with walk times · open in Google Maps.',
      stops: [
        ItineraryStop(order: 1, title: 'Start', subtitle: a.address, placeName: a.name, lat: a.lat, lng: a.lng, durationMinutes: 0),
        ItineraryStop(order: 2, title: 'Next stop', subtitle: b.address, placeName: b.name, lat: b.lat, lng: b.lng, durationMinutes: 15, safetyNote: '~15 min walk via main streets'),
      ],
      totalCostEur: 0,
      totalWalkMinutes: 15,
      safetyNotes: ['Prefer main roads after dark', 'Taxi & bus integration coming soon'],
      suggestedBubbleIds: [],
    );
  }

  static ItineraryPlan _nearYou(List<Place> places, List<BubblePlan> bubbles) {
    final top = places.take(3).toList();
    return ItineraryPlan(
      title: 'Near you right now',
      summary: 'Based on your live location in Prishtina.',
      stops: top.asMap().entries.map((e) {
        final p = e.value;
        return ItineraryStop(
          order: e.key + 1,
          title: p.name,
          subtitle: '${p.distanceKm} km · ${p.walkMinutes} min walk',
          placeName: p.name,
          lat: p.lat,
          lng: p.lng,
          durationMinutes: p.walkMinutes ?? 10,
          costEur: 5,
        );
      }).toList(),
      totalCostEur: 15,
      totalWalkMinutes: top.fold(0, (s, p) => s + (p.walkMinutes ?? 0)),
      safetyNotes: ['Public venues only'],
      suggestedBubbleIds: bubbles.take(2).map((b) => b.id).toList(),
    );
  }

  static ItineraryPlan _surprise(List<Place> places, List<BubblePlan> bubbles) {
    final gem = places.firstWhere((p) => p.vibes.contains(VibeTag.hiddenGem), orElse: () => places.first);
    return ItineraryPlan(
      title: 'Surprise me in Prishtina',
      summary: 'A curated hidden gem + nearby open Bubble.',
      stops: [
        ItineraryStop(
          order: 1,
          title: 'Hidden gem',
          subtitle: gem.description,
          placeName: gem.name,
          lat: gem.lat,
          lng: gem.lng,
          durationMinutes: 45,
          costEur: 3,
        ),
      ],
      totalCostEur: 3,
      totalWalkMinutes: 12,
      safetyNotes: ['Public location recommended'],
      suggestedBubbleIds: bubbles.isNotEmpty ? [bubbles.first.id] : [],
    );
  }
}
