import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Service {
  static final Service _instance = Service._internal();
  late Dio _dio;

  factory Service() {
    return _instance;
  }

  /// asosiy servir nastroyka
  Service._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: "http://194.146.13.93",
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {"Content-type": "application/json"},
      ),
    );

    ///interceptorlar uchun token tekshirish

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString("access");
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (e.response?.statusCode == 401) {
            print("token yuq");
          }
        },
      ),
    );
  }

  Dio get dio => _dio;

  /// CRUD aprotonlar

  //regniki
  Future<Response> register(Map<String, dynamic> data) async {
    return await _dio.post('/accounts/register/', data: data);
  }

  //login
  Future<Response> login(Map<String, dynamic> data) async {
    return await _dio.post('/accounts/login/', data: data);
  }

  //tasklarni olish
  Future<Response> getTaskList() async {
    return await _dio.get('/task/get_task_list/');
  }

  //task qushish
  Future<Response> addTask(Map<String, dynamic> data) async {
    return await _dio.post('/task/add_task/', data: data);
  }

  // taskni yangilash
  Future<Response> updateTask(int id, Map<String, dynamic> data) async {
    return await _dio.put('/task/update_task/$id/', data: data);
  }

  //taskni uchirish
  Future<Response> deleteTask(int id) async {
    return await _dio.delete('/task/delete_task/$id/');
  }

  Future<Response> getProgramList() async {
    return await _dio.get('/task/get_program_list/');
  }

  // mashqlar uchun
  Future<Response> getDoList() async {
    return await _dio.get('/task/get_do_list/');
  }

  // bugun bajarilgan tasklar
  Future<Response> getTodayCompletedCount() async {
    return await _dio.get('/task/tasks/completed/today-count/');
  }

  // bugun sarflangan vaqt
  Future<Response> getTodayTimeCount() async {
    return await _dio.get('/task/tasks/completed/time/today-count/');
  }

  // user malumotlari
  Future<Response> getUserDetail() async {
    return await _dio.get('/accounts/user/detail');
  }

  // golabl reating
  Future<Response> getGlobalRatings() async {
    return await _dio.get('/accounts/ratings/global');
  }

  // oylik rayting
  Future<Response> getMonthlyRatings() async {
    return await _dio.get('/accounts/ratings/monthly/');
  }

  // streak reating
  Future<Response> getStreakRatings() async {
    return await _dio.get('/accounts/ratings/streak/');
  }

  // haftalik statistika
  Future<Response> getWeeklyStats() async {
    return await _dio.get('/task/stats/weekly/');
  }

  //yolik statistika
  Future<Response> getMonthlyStats() async {
    return await _dio.get('/task/stats/monthly/');
  }

  // yillik statistika
  Future<Response> getYearlyStats() async {
    return await _dio.get('/task/stats/yearly/');
  }
}
