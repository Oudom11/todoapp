class Data {

final String? id ='1';
final String? name = 'John Doe';
final String? email = 'john.doe@example.com';
final String? phone = '123-456-7890';

  // Data({required this.id,
  //   required this.name, 
  //   required this.email, 
  //   required this.phone
  // });

  Function data() {
   
    return () {
      print('ID: $id');
      print('Name: $name');
      print('Email: $email');
      print('Phone: $phone');
    };
  }

}