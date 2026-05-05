import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
class UserServices {
  Future<void> getUser() async {
    // Simula una llamada a una API para obtener datos del usuario
final dio=Dio();
final storage =FlutterSecureStorage(  );
final token=await storage.read(key: 'token');
final response=await dio.get('https://api.escuelajs.co/api/v1/auth/profile',);
 Options(
  headers: {
    'Authorization': 'Bearer ${token}', 
 }
);
print(response);
}
 }