import 'package:appidea/view/createIdea.dart';
import 'package:appidea/view/myIdeaScreen.dart';
import 'package:appidea/view/widgets/toastmsg.dart';
import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
            Container(
                alignment: Alignment.bottomCenter,
                height: 300,
                decoration: BoxDecoration(                    
                    image: DecorationImage(
                            fit: BoxFit.cover, 
                            image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqwWFLhp6I-R1l8IKPJs6mt0_zTonEyaWAPA&s")
                        )
                    ),
                child: ListTile(
                    title: Text("Sharath", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),), 
                    subtitle: Text("rao4529@gmail.com", style: TextStyle(color: Colors.white),),),
            ),

            SizedBox(height: 10,),
            ListTile(
                title: Text("Got Idea"), 
                leading: Icon(Icons.create_rounded),
                onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateIdeaScreen()));
                },
                ),
            Divider(),
            ListTile(
                onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>MyIdeaScreen()));
                },
                title: Text("My Ideas"), 
                leading: Icon(Icons.menu),
                ),
            Divider(),

            ListTile(
              onTap: (){
                launchLink("https://developers.android.com/guide/playcore/in-app-review");
              },
              title: Text("Rate Us"), 
              leading: Icon(Icons.star),
            ),
            Divider(),

            ListTile(
              onTap: (){
                launchLink("https://developers.android.com/guide/playcore/in-app-review");
              },
              title: Text("About Us"), 
              leading: Icon(Icons.question_mark),),
            Divider(),

            ListTile(
              onTap: (){
                launchLink("https://developers.android.com/guide/playcore/in-app-review");
              },
              title: Text("Share App"), 
              leading: Icon(Icons.share),),
            Divider(),

            Spacer(),
            Text("Version 1.0.4"),
            SizedBox(height: 20,)
        ],
    );
  }
}