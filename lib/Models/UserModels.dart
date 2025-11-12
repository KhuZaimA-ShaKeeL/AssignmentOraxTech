class Usermodel {
  String? image;
  String name;
  String message;
  String time;

  Usermodel({
    this.image,
    required this.name,
    required this.message,
    required this.time,
  });
  factory Usermodel.fromJson(Map<String, dynamic> json) {
    return Usermodel(
      image: json["Image"],
      name: json["name"],
      message: json["message"],
      time: json["time"],
    );
  }
  Map<String,dynamic> toJson(){
    return {
      "Image":image,
      "name":name,
      "message":message,
      "time":time,
    };
  }
  @override
  String toString(){
    return "Usermodel(Image:$image,name:$name,message:$message,time:$time)";
  }
}
