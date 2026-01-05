import 'package:dartz/dartz.dart';
import '../entities/gig.dart';

abstract class GigsRepository {
  Future<Either<String, List<Gig>>> getAvailableGigs(DateTime date);
  Future<Either<String, List<Gig>>> getBookedGigs();
  Future<Either<String, void>> bookGig(String gigId);
  Future<Either<String, void>> cancelGig(String gigId);
}
