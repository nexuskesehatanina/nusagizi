import 'package:flutter_test/flutter_test.dart';
import 'package:nusagizi/features/mother/profile/data/models/child_model.dart';
import 'package:nusagizi/features/mother/profile/data/models/child_profile_request_model.dart';

void main() {
  ChildProfileRequestModel request(Map<String, List<String>> allergies) =>
      ChildProfileRequestModel(
        fullName: 'Test',
        birthDate: '01-01-2025',
        gender: 'male',
        allergies: allergies,
      );

  test('serializes all API allergy categories', () {
    final allergies = {
      'food': ['Telur'],
      'medicine': ['Penisilin'],
      'animal': ['Kucing'],
      'others': ['Debu'],
    };
    expect(request(allergies).toJson()['allergies'], allergies);
  });

  test('always includes all four allergy categories', () {
    expect(request({}).toJson()['allergies'], {
      'food': <String>[],
      'medicine': <String>[],
      'animal': <String>[],
      'others': <String>[],
    });
  });

  test('detail response preserves API keys for edit form', () {
    final child = ChildModel.fromJson({
      'allergies': {
        'food': ['Telur'],
        'animal': ['Kucing'],
      },
    });
    expect(child.allergies, {
      'food': ['Telur'],
      'animal': ['Kucing'],
    });
    expect(request(child.allergies).toJson()['allergies']['food'], ['Telur']);
  });
}
