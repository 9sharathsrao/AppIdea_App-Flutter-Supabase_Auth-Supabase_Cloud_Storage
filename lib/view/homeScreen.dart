import 'package:appidea/controller/supabase_service.dart';
import 'package:appidea/model/idea.dart';
import 'package:appidea/view/auth/auth_screen.dart';
import 'package:appidea/view/widgets/Custom_drawer.dart';
import 'package:appidea/view/widgets/ideaCard.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  late List<Idea> _ideasList;

  bool isLoading = true;

  final SupabaseService _service = SupabaseService();
  Future<List<Idea>> _loadIdeas() async{
    return await _service.fetchIdeas();
  }

  Future<void> _refreshIdeas() async{
    _ideasList = await _loadIdeas();
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _refreshIdeas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      drawer: Drawer(
        child: CustomDrawer(),
      ),

      appBar: AppBar(
        actions: [IconButton(onPressed: (){
          _service.logout();
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>AuthScreen()));
        }, icon: Icon(Icons.logout)
        )
        ],
        elevation: 1, 
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("AppIdea", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),),
          Text("Developed by Rao", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),)
        ],
      ),),
      body: RefreshIndicator(
        onRefresh: _refreshIdeas,
        child: isLoading ? Center(child: CircularProgressIndicator(),) : Padding(
          padding: const EdgeInsets.all(15.0),
          child: ListView.builder(
            itemCount: _ideasList.length,
            itemBuilder: (context, index){
            return ideaCard(idea: _ideasList[index]);
          }),
        ),
      ),
    );
  }
}