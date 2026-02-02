class Idea {
  int? id;
  String title;
  String description;
  List<String> tags;
  String thumbnail;
  int upvotes;
  int downvotes;

  String? email;
  DateTime? created_at;

  Idea({
    this.id,
    required this.title,
    required this.description,
    required this.tags,
    required this.thumbnail,
    required this.upvotes,
    required this.downvotes, 
    this.email,
    this.created_at,
  });

  //Below function converts the data from DB to application class format
  factory Idea.fromMap(Map<String, dynamic> map){
    return Idea(
      id: map['id'], 
      title: map['title'], 
      description: map['description'], 
      tags: List<String>.from(map['tags']), 
      thumbnail: map['thumbnail'], 
      upvotes: map['upvotes'], 
      downvotes: map['downvotes'],
      email: map['email'],
      created_at: DateTime.parse(map['created_at'])
      );
  }

  //From application to DB
  Map<String,dynamic> toMap(String userId, String Useremail){
    return{
      "user_id": userId,
      'title':title,
      "description":description,
      "tags":tags,
      "thumbnail":thumbnail,
      "upvotes":upvotes,
      "downvotes":downvotes,
      "email":Useremail
   };
  }
}