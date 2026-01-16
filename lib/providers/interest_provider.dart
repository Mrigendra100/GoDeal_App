import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/interest_model.dart';
import '../data/repositories/interest_repository.dart';

final interestRepositoryProvider = Provider((ref) => InterestRepository());

final receivedInterestsProvider = FutureProvider<List<InterestModel>>((
  ref,
) async {
  final repository = ref.watch(interestRepositoryProvider);
  return await repository.getReceivedInterests();
});

final sentInterestsProvider = FutureProvider<List<InterestModel>>((ref) async {
  final repository = ref.watch(interestRepositoryProvider);
  return await repository.getSentInterests();
});
