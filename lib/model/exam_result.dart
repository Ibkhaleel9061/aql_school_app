// To parse this JSON data, do
//
//     final studentExamResult = studentExamResultFromJson(jsonString);

import 'dart:convert';

StudentExamResult studentExamResultFromJson(String str) => StudentExamResult.fromJson(json.decode(str));

String studentExamResultToJson(StudentExamResult data) => json.encode(data.toJson());

class StudentExamResult {
    bool? success;
    String? message;
    List<Response>? response;
    int? count;
    int? totalCount;
    int? filterCount;

    StudentExamResult({
        this.success,
        this.message,
        this.response,
        this.count,
        this.totalCount,
        this.filterCount,
    });

    factory StudentExamResult.fromJson(Map<String, dynamic> json) => StudentExamResult(
        success: json["success"],
        message: json["message"],
        response: json["response"] == null ? [] : List<Response>.from(json["response"]!.map((x) => Response.fromJson(x))),
        count: json["count"],
        totalCount: json["totalCount"],
        filterCount: json["filterCount"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "response": response == null ? [] : List<dynamic>.from(response!.map((x) => x.toJson())),
        "count": count,
        "totalCount": totalCount,
        "filterCount": filterCount,
    };
}

class Response {
    String? id;
    String? name;
    Topic? topic;
    Student? student;
    String? date;
    String? responseSet;
    int? attempt;
    int? rightAnswers;
    int? wrongAnswers;
    int? totalAttended;
    int? totalQuestions;
    int? marksObtained;
    int? totalScore;
    int? duration;
    String? createdAt;
    String? updatedAt;
    int? v;

    Response({
        this.id,
        this.name,
        this.topic,
        this.student,
        this.date,
        this.responseSet,
        this.attempt,
        this.rightAnswers,
        this.wrongAnswers,
        this.totalAttended,
        this.totalQuestions,
        this.marksObtained,
        this.totalScore,
        this.duration,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Response.fromJson(Map<String, dynamic> json) => Response(
        id: json["_id"],
        name: json["name"],
        topic: json["topic"] == null ? null : Topic.fromJson(json["topic"]),
        student: json["student"] == null ? null : Student.fromJson(json["student"]),
        date: json["date"],
        responseSet: json["set"],
        attempt: json["attempt"],
        rightAnswers: json["rightAnswers"],
        wrongAnswers: json["wrongAnswers"],
        totalAttended: json["totalAttended"],
        totalQuestions: json["totalQuestions"],
        marksObtained: json["marksObtained"],
        totalScore: json["totalScore"],
        duration: json["duration"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "topic": topic?.toJson(),
        "student": student?.toJson(),
        "date": date,
        "set": responseSet,
        "attempt": attempt,
        "rightAnswers": rightAnswers,
        "wrongAnswers": wrongAnswers,
        "totalAttended": totalAttended,
        "totalQuestions": totalQuestions,
        "marksObtained": marksObtained,
        "totalScore": totalScore,
        "duration": duration,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Student {
    String? id;
    String? userDisplayName;
    String? email;
    String? mobile;
    String? userType;
    bool? enable;
    String? student;
    String? createdAt;
    String? updatedAt;
    int? v;

    Student({
        this.id,
        this.userDisplayName,
        this.email,
        this.mobile,
        this.userType,
        this.enable,
        this.student,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json["_id"],
        userDisplayName: json["userDisplayName"],
        email: json["email"],
        mobile: json["mobile"],
        userType: json["userType"],
        enable: json["enable"],
        student: json["student"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "userDisplayName": userDisplayName,
        "email": email,
        "mobile": mobile,
        "userType": userType,
        "enable": enable,
        "student": student,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Topic {
    String? id;
    String? title;
    int? chapterNo;
    bool? isFree;
    bool? enable;
    Subject? subject;
    String? createdAt;
    String? updatedAt;
    int? v;

    Topic({
        this.id,
        this.title,
        this.chapterNo,
        this.isFree,
        this.enable,
        this.subject,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Topic.fromJson(Map<String, dynamic> json) => Topic(
        id: json["_id"],
        title: json["title"],
        chapterNo: json["chapterNo"],
        isFree: json["isFree"],
        enable: json["enable"],
        subject: json["subject"] == null ? null : Subject.fromJson(json["subject"]),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "title": title,
        "chapterNo": chapterNo,
        "isFree": isFree,
        "enable": enable,
        "subject": subject?.toJson(),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Subject {
    String? id;
    String? name;
    String? description;
    bool? isFree;
    bool? enable;
    Stream? stream;
    String? createdAt;
    String? updatedAt;
    int? v;

    Subject({
        this.id,
        this.name,
        this.description,
        this.isFree,
        this.enable,
        this.stream,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Subject.fromJson(Map<String, dynamic> json) => Subject(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        isFree: json["isFree"],
        enable: json["enable"],
        stream: json["stream"] == null ? null : Stream.fromJson(json["stream"]),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "description": description,
        "isFree": isFree,
        "enable": enable,
        "stream": stream?.toJson(),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Stream {
    String? id;
    String? title;
    String? description;
    bool? isPaid;
    int? amount;
    int? taxPercentage;
    bool? enable;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? logo;

    Stream({
        this.id,
        this.title,
        this.description,
        this.isPaid,
        this.amount,
        this.taxPercentage,
        this.enable,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.logo,
    });

    factory Stream.fromJson(Map<String, dynamic> json) => Stream(
        id: json["_id"],
        title: json["title"],
        description: json["description"],
        isPaid: json["isPaid"],
        amount: json["amount"],
        taxPercentage: json["taxPercentage"],
        enable: json["enable"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        logo: json["logo"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "title": title,
        "description": description,
        "isPaid": isPaid,
        "amount": amount,
        "taxPercentage": taxPercentage,
        "enable": enable,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "logo": logo,
    };
}
