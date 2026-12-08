import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/booking/data/data_source/booking_data_source.dart';
import 'package:soor_app/features/booking/domain/entities/booking/bookings_entity.dart';
import 'package:soor_app/features/booking/domain/entities/rating/rating_entity.dart';
import 'package:soor_app/features/booking/domain/repository/booking_repo.dart';

@Injectable(as: BookingRepo)
class BookingRepoImp implements BookingRepo {
  BookingDataSource bookingDataSource;

  BookingRepoImp({required this.bookingDataSource});

  @override
  Future<Either<Failure, RatingEntity>> addRating({
    required Map<String, int> ratings,
    required int bookingId,
  }) async {
    try {
      final response = await bookingDataSource.addRating(
        ratings: ratings,
        bookingId: bookingId,
      );
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, BookingsEntity>> getBookingDetails({
    required int page,
  }) async {
    try {
      final response = await bookingDataSource.getAllBookings(page: page);
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, RatingEntity>> getRating() async {
    try {
      final response = await bookingDataSource.getRating();
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
