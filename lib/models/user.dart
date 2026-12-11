class User{
   String id;
   String name;
   String email;
   String password;
   DateTime createdAt;
  User({required this.id, required this.name, required this.email, required this.password, required this.createdAt});


  String getInitials(){
    List<String> list = name.toUpperCase().split(" ");
    String initials = "";




    for(int i = 0; i < list.length; i++){
      if(list[i].length > 0)
     initials += list[i][0];
    }
    return initials;
  }



}
