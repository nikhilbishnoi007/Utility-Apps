class User{
  final int id;
  final String name;
  final String city;
  final int age;

   User({
    required this.id,
    required this.name,
    required this.city,
    required this.age,
  });
  factory User.fromJson(Map<String,dynamic> json){
      return User(
        id:json['id']??0,
        name:json['name']??"",
        city:json['city']??"",
        age:json['age']??"",
      );
  }
}