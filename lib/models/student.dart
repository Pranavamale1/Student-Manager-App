class Student {
  //id is kept nullable beacuse the DB can assign ID automatically so to avoid runtime exception we will make it nullable
  int? id;
  String name;
  int age;
  String course;

  //All the parameters are required (user has to compulsory enter it)
  Student({
    this.id,
    required this.name,
    required this.age,
    required this.course,
  });

  //sqflite needs Map to save the Data so we will convert the Object into Map
  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'age': age, 'course': course};
  }

  //Now to read the Data from Database we will convert the map into Object so flutter renders it easily when needed
  factory Student.fromMap(Map<String, dynamic> map) {
    //we can write our logic here to make changes in data while storing
    //We can do this because of "factory" constructor (allows logic writing)
    //Normal constructor - Makes Object Directly
    return Student(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      course: map['course'],
    );
  }
}
