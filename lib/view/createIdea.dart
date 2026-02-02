import 'dart:io';

import 'package:appidea/controller/supabase_service.dart';
import 'package:appidea/model/idea.dart';
import 'package:appidea/view/widgets/toastmsg.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; 

class CreateIdeaScreen extends StatefulWidget {
  const CreateIdeaScreen({super.key});

  @override
  State<CreateIdeaScreen> createState() => _CreateIdeaScreenState();
}

class _CreateIdeaScreenState extends State<CreateIdeaScreen> {

  List<String> _tags = ["Java", "HTML", "CSS", "JS", "React"];

  //File Object
  File? _imageFile;

  final SupabaseService _service = SupabaseService();

  _addTag(){
    final tag = _tagController.text.trim();
    if(tag.isNotEmpty && !_tags.contains(tag)){
      setState(() {
        _tags.add(tag);
        _tagController.clear();
      });
    }
  }

  

  final ImagePicker _picker = ImagePicker();
  _pickImage() async{
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if(picked != null){
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  TextEditingController _titleController = TextEditingController();
  TextEditingController _descController = TextEditingController();
  TextEditingController _tagController = TextEditingController();

  //While submitting the idea we need the thumbnail
  _submitIdea() async{
    if(_titleController.text.isEmpty || _descController.text.isEmpty || _tags.isEmpty){
      showMessage("Please fill all details", context);
      return;
    }
    
    try{
      String thumbnailUrl = '';
      if(_imageFile != null){
        thumbnailUrl = await _service.uploadThumbnail(_imageFile!);
      }
      await _service.createIdea(idea: Idea(
        title: _titleController.text.trim(), 
        description: _descController.text, 
        tags: _tags, 
        thumbnail: thumbnailUrl, 
        upvotes: 0, 
        downvotes: 0, 
      ));
      showMessage("Idea Submitted successfully", context);
      Navigator.pop(context);
    }
    catch(e){
      print(e.toString());
      showMessage("Error occurred ${e.toString()}", context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tell your idea"),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: _imageFile == null? Container(
                  height: 250,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: Center(child: Text("Tap to pick thumbail"),),
                ): Image.file(_imageFile!, height: 250, width: double.infinity, fit: BoxFit.cover,),
              ),
              SizedBox(height: 10,),
              TextField(controller:  _titleController, decoration: InputDecoration(labelText: "Idea Title", border: OutlineInputBorder(borderSide: BorderSide(color: Colors.purple, width: 0.6))),),
              SizedBox(height: 10,),
              TextField(
                controller: _descController,
                maxLines: 7 ,
                decoration: InputDecoration(labelText: "Idea Description", border: OutlineInputBorder(borderSide: BorderSide(color: Colors.purple, width: 0.6)
                )
                ),
              ),

              SizedBox(height: 10,),
              //To write tag and add plus sign
              Row(
                children: [
                  Expanded(child: TextField(
                    controller: _tagController,
                    decoration: InputDecoration(labelText: "Add Tags", hintText: "Only add relevant tags",border: OutlineInputBorder(borderSide: BorderSide(color: Colors.purple, width: 0.6)
                )
                ),
                  )),
                  //To add the tags
                  IconButton(onPressed: (){
                    _addTag();
                  }, icon: Icon(Icons.add))
                ],
              ),
              Wrap(
                spacing: 8,
                children: _tags.map((tag)=>Chip(label: Text(tag),
                onDeleted: (){
                  setState(() {
                    _tags.remove(tag);
                  });
                },
                )).toList(),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: _submitIdea, child: Text("Publish Your Idea"))
            ],
          ),
        ),
      ),
    );
  }
}