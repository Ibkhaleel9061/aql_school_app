// All API URLs

import 'package:machinetestlqal/constants/global_varible.dart';

class ApiUrls {
  static String baseUrl = "https://entrance-test-api.datahex.co/api/v1";
  //enpoinds
  static String authlogin = "$baseUrl/auth/login";
  static String examResult = "$baseUrl/exam-result?student=$studentId";

}

//'https://entrance-test-api.datahex.co/api/v1/auth/login'
//https://entrance-test-api.datahex.co/api/v1/exam-result?student=671fbcf09c8c579c8621d077