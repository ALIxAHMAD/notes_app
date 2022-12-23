abstract class AuthRemoteDataSource {
  Future<void> signIn(String email, String password);
  Future<void> signUp(String email, String password, String username);
  Future<bool> isLoggedIn();
}
