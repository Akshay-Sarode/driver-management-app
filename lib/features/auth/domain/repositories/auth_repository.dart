import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> verifyPhoneNumber(String phoneNumber);
  Future<Either<Failure, bool>> verifyOtp(String verificationId, String smsCode);
  Future<Either<Failure, void>> signOut();
  Stream<String?> get authStateChanges;
}
