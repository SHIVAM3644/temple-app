// To parse this JSON data, do
//
//     final templeModel = templeModelFromJson(jsonString);

import 'dart:convert';

List<TempleModel> templeModelFromJson(String str) => List<TempleModel>.from(
  json.decode(str).map((x) => TempleModel.fromJson(x)),
);

String templeModelToJson(List<TempleModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TempleModel {
  int? id;
  String? name;
  String? primaryDeity;
  String? templeLocation;
  String? templeLat;
  String? templeLong;
  String? liveDarshanLink;
  String? visitorInfo;
  List<String>? templeImageUrl;
  String? festivalsAndEvents;
  String? historicalBg;
  String? mythologicalStory;
  String? spiritualSignificance;
  List<String>? videoLinks;
  List<Timing>? timings;
  List<Review>? reviews;

  TempleModel({
    this.id,
    this.name,
    this.primaryDeity,
    this.templeLocation,
    this.templeLat,
    this.templeLong,
    this.liveDarshanLink,
    this.visitorInfo,
    this.templeImageUrl,
    this.festivalsAndEvents,
    this.historicalBg,
    this.mythologicalStory,
    this.spiritualSignificance,
    this.videoLinks,
    this.timings,
    this.reviews,
  });

  factory TempleModel.fromJson(Map<String, dynamic> json) => TempleModel(
    id: json["id"],
    name: json["name"],
    primaryDeity: json["primaryDeity"],
    templeLocation: json["templeLocation"],
    templeLat: json["templeLat"],
    templeLong: json["templeLong"],
    liveDarshanLink: json["liveDarshanLink"],
    visitorInfo: json["visitorInfo"],
    templeImageUrl:
        json["templeImageUrl"] == null
            ? []
            : List<String>.from(json["templeImageUrl"]!.map((x) => x)),
    festivalsAndEvents: json["festivalsAndEvents"],
    historicalBg: json["historicalBg"],
    mythologicalStory: json["mythologicalStory"],
    spiritualSignificance: json["spiritualSignificance"],
    videoLinks:
        json["videoLinks"] == null
            ? []
            : List<String>.from(json["videoLinks"]!.map((x) => x)),
    timings:
        json["timings"] == null
            ? []
            : List<Timing>.from(
              json["timings"]!.map((x) => Timing.fromJson(x)),
            ),
    reviews:
        json["reviews"] == null
            ? []
            : List<Review>.from(
              json["reviews"]!.map((x) => Review.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "primaryDeity": primaryDeity,
    "templeLocation": templeLocation,
    "templeLat": templeLat,
    "templeLong": templeLong,
    "liveDarshanLink": liveDarshanLink,
    "visitorInfo": visitorInfo,
    "templeImageUrl":
        templeImageUrl == null
            ? []
            : List<dynamic>.from(templeImageUrl!.map((x) => x)),
    "festivalsAndEvents": festivalsAndEvents,
    "historicalBg": historicalBg,
    "mythologicalStory": mythologicalStory,
    "spiritualSignificance": spiritualSignificance,
    "videoLinks":
        videoLinks == null ? [] : List<dynamic>.from(videoLinks!.map((x) => x)),
    "timings":
        timings == null
            ? []
            : List<dynamic>.from(timings!.map((x) => x.toJson())),
    "reviews":
        reviews == null
            ? []
            : List<dynamic>.from(reviews!.map((x) => x.toJson())),
  };
}

class Review {
  int? id;
  String? review;
  int? userId;
  int? templeId;
  int? stars;
  User? user;

  Review({
    this.id,
    this.review,
    this.userId,
    this.templeId,
    this.stars,
    this.user,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json["id"],
    review: json["review"],
    userId: json["userId"],
    templeId: json["templeId"],
    stars: json["stars"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "review": review,
    "userId": userId,
    "templeId": templeId,
    "stars": stars,
    "user": user?.toJson(),
  };
}

class User {
  int? id;
  String? username;
  String? password;
  String? email;
  String? phoneNumber;
  int? customerId;
  Customer? customer;

  User({
    this.id,
    this.username,
    this.password,
    this.email,
    this.phoneNumber,
    this.customerId,
    this.customer,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    username: json["username"],
    password: json["password"],
    email: json["email"],
    phoneNumber: json["phoneNumber"],
    customerId: json["customerId"],
    customer:
        json["customer"] == null ? null : Customer.fromJson(json["customer"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "username": username,
    "password": password,
    "email": email,
    "phoneNumber": phoneNumber,
    "customerId": customerId,
    "customer": customer?.toJson(),
  };
}

class Customer {
  int? id;
  String? name;
  String? profileImageLink;

  Customer({this.id, this.name, this.profileImageLink});

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
    id: json["id"],
    name: json["name"],
    profileImageLink: json["profile_image_link"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "profile_image_link": profileImageLink,
  };
}

class Timing {
  int? id;
  String? name;
  String? startTime;
  String? endTime;
  Type? type;

  Timing({this.id, this.name, this.startTime, this.endTime, this.type});

  factory Timing.fromJson(Map<String, dynamic> json) => Timing(
    id: json["id"],
    name: json["name"],
    startTime: json["startTime"],
    endTime: json["endTime"],
    type: json["type"] == null ? null : Type.fromJson(json["type"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "startTime": startTime,
    "endTime": endTime,
    "type": type?.toJson(),
  };
}

class Type {
  int? id;
  String? name;

  Type({this.id, this.name});

  factory Type.fromJson(Map<String, dynamic> json) =>
      Type(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
