//Copy the Home Screens code only. 
import 'package:appidea/controller/supabase_service.dart';
import 'package:appidea/model/idea.dart';
import 'package:appidea/view/widgets/ideaCard.dart';
import 'package:flutter/material.dart';

class MyIdeaScreen extends StatefulWidget {
  const MyIdeaScreen({super.key});

  @override
  State<MyIdeaScreen> createState() => _MyIdeaScreenState();
}

class _MyIdeaScreenState extends State<MyIdeaScreen> {

  late List<Idea> _ideasList;

  bool isLoading = true;

  final SupabaseService _service = SupabaseService();
  Future<List<Idea>> _loadIdeas() async{
    return await _service.fetchMyIdeas();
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

      appBar: AppBar(
        elevation: 1, 
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("My Ideas", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),),
          Text("Developed by Rao", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),)
        ],
      ),),
      body: RefreshIndicator(
        onRefresh: _refreshIdeas,
        child: isLoading ? Center(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: LinearProgressIndicator(),
        ),) : Padding(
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