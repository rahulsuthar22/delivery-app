import 'package:dartz/dartz.dart';
import '../../domain/entities/gig.dart';
import '../../domain/repositories/gigs_repository.dart';

class MockGigsRepositoryImpl implements GigsRepository {
  final List<Gig> _mockGigs = [];

  MockGigsRepositoryImpl() {
    _generateMockGigs();
  }

  void _generateMockGigs() {
    final now = DateTime.now();
    for (int i = 0; i < 7; i++) {
      final date = now.add(Duration(days: i));
      _mockGigs.add(
        Gig(
          id: 'gig_${i}_1',
          zoneName: 'Indiranagar',
          startTime: DateTime(date.year, date.month, date.day, 8, 0),
          endTime: DateTime(date.year, date.month, date.day, 12, 0),
          basePay: 450.0,
        ),
      );
      _mockGigs.add(
        Gig(
          id: 'gig_${i}_2',
          zoneName: 'Koramangala',
          startTime: DateTime(date.year, date.month, date.day, 13, 0),
          endTime: DateTime(date.year, date.month, date.day, 17, 0),
          basePay: 500.0,
        ),
      );
      _mockGigs.add(
        Gig(
          id: 'gig_${i}_3',
          zoneName: 'HSR Layout',
          startTime: DateTime(date.year, date.month, date.day, 18, 0),
          endTime: DateTime(date.year, date.month, date.day, 22, 0),
          basePay: 600.0,
        ),
      );
    }
  }

  @override
  Future<Either<String, List<Gig>>> getAvailableGigs(DateTime date) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return Right(
      _mockGigs
          .where(
            (g) =>
                g.startTime.year == date.year &&
                g.startTime.month == date.month &&
                g.startTime.day == date.day &&
                g.status == GigStatus.available,
          )
          .toList(),
    );
  }

  @override
  Future<Either<String, List<Gig>>> getBookedGigs() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return Right(_mockGigs.where((g) => g.status == GigStatus.booked).toList());
  }

  @override
  Future<Either<String, void>> bookGig(String gigId) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _mockGigs.indexWhere((g) => g.id == gigId);
    if (index != -1) {
      _mockGigs[index] = Gig(
        id: _mockGigs[index].id,
        zoneName: _mockGigs[index].zoneName,
        startTime: _mockGigs[index].startTime,
        endTime: _mockGigs[index].endTime,
        basePay: _mockGigs[index].basePay,
        status: GigStatus.booked,
      );
      return const Right(null);
    }
    return const Left('Gig not found');
  }

  @override
  Future<Either<String, void>> cancelGig(String gigId) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _mockGigs.indexWhere((g) => g.id == gigId);
    if (index != -1) {
      _mockGigs[index] = Gig(
        id: _mockGigs[index].id,
        zoneName: _mockGigs[index].zoneName,
        startTime: _mockGigs[index].startTime,
        endTime: _mockGigs[index].endTime,
        basePay: _mockGigs[index].basePay,
        status: GigStatus.available,
      );
      return const Right(null);
    }
    return const Left('Gig not found');
  }
}
