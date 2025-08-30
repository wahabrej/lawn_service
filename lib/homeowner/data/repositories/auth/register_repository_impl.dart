import '../../../domain/entities/auth/register/register_response.dart';
import '../../../domain/repositories/auth/register_repository.dart';
import '../../datasources/remote/auth/register_remote_data_source.dart';

class RegisterRepositoryImpl implements RegisterRepository {
  final RegisterRemoteDataSource remoteDataSource;

  RegisterRepositoryImpl(this.remoteDataSource);

  @override
  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final response = await remoteDataSource.register(
        name: name,
        email: email,
        password: password,
        role: role,
      );

      // Debugging print to check the response data
      print("Register response: $response");

      return response;
    } catch (e) {
      print("Error during registration: $e");
      rethrow; // Optionally, you can rethrow the error
    }
  }
}









// import '../../../domain/entities/auth/register/register_response.dart';
// import '../../../domain/repositories/auth/register_repository.dart';
// import '../../datasources/remote/auth/register_remote_data_source.dart';
//
// class RegisterRepositoryImpl implements RegisterRepository {
//   final RegisterRemoteDataSource remoteDataSource;
//
//   RegisterRepositoryImpl(this.remoteDataSource);
//
//   @override
//   Future<RegisterResponse> register({
//     required String name,
//     required String email,
//     required String password,
//     required String role,
//   }) {
//     return remoteDataSource.register(
//       name: name,
//       email: email,
//       password: password,
//       role: role,
//     );
//   }
// }
