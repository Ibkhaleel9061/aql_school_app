import 'package:flutter/material.dart';
import 'package:machinetestlqal/constants/api_urls.dart';
import 'package:machinetestlqal/model/exam_result.dart';

class ExameResultProvider with ChangeNotifier{ 


  StudentExamResult? studentExamResult;



  fetchExamResult(){
    final url = Uri.parse(ApiUrls.examResult);

    

  }
  
}