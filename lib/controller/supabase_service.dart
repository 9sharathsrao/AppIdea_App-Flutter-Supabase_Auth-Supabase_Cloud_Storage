import 'dart:io';

import 'package:appidea/model/idea.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
   final _client = Supabase.instance.client;

  //Below method creates ideas and insert's into table
   createIdea({required Idea idea}) async{
    //fetching client user_id
    final userId = _client.auth.currentUser?.id;
    final useremail = _client.auth.currentUser?.email;
    await _client.from('ideas').insert(idea.toMap(userId!, useremail!));   
   }

   Future<List<Idea>> fetchIdeas() async{
    final res = await _client.from('ideas').select().order('created_at', ascending: false);
    return List.generate(res.length, (i)=>Idea.fromMap(res[i]));
   }

   Future<List<Idea>> fetchMyIdeas() async{
    final userEmail = _client.auth.currentUser?.email;
    final res = await _client.from('ideas').select().eq('email', userEmail!).order('created_at', ascending: false);
    return List.generate(res.length, (i)=>Idea.fromMap(res[i]));
   }

   logout(){
    _client.auth.signOut();
   }

   Future<String?> voteIdea(String ideaId, String type) async{
    final userId = _client.auth.currentUser?.id;
    if(userId == null) return null;

    final response = await _client
        .from('votes')
        .select()
        .eq('user_id', userId)
        .eq('idea_id', ideaId)
        .maybeSingle();

    final existingVote = response;

    //Fetch current idea votes
    final ideaResponse = await _client 
        .from('ideas')
        .select('upvotes, downvotes')
        .eq('id', ideaId)
        .single();

    int upvotes = ideaResponse['upvotes'] ?? 0;
    int downvotes = ideaResponse['downvotes'] ?? 0;

    if(existingVote != null){
      final currentType = existingVote['vote_type'];
      if(currentType == type){
        //Remove the vote if same type is clicked again
        await _client.from('votes').delete().match({
          'user_id':userId,
          'idea_id':ideaId,
        });

        await _client.from('ideas').update({
          if(type == 'upvote') 'upvotes' : upvotes-1,
          if(type == 'downvote') 'downvotes' : downvotes-1,
        }).eq('id', ideaId);

        return type == 'upvote' ? 'removedUpvote' : 'removedDownvote';
      }
      else{
        //Change the vote type
        await _client.from('votes').update({
          'vote_type':type
        }).match({
          'user_id':userId,
          'idea_id':ideaId,
        });

        await _client.from('ideas').update({
          if(type == 'upvote')...{
            'upvotes': upvotes+1,
            'downvotes': downvotes-1,
          }
          else...{
            'upvotes' : upvotes - 1,
            'downvotes' : downvotes + 1,
          }
        }).eq('id', ideaId);

        return type == 'upvote' ? 'upvoted' : 'downvoted';
      }
    }
    else{
      //Insert new vote
      await _client.from('votes').insert({
        'user_id':userId,
        'idea_id':ideaId,
        'vote_type':type
      });

      await _client.from('ideas').update({
        if(type == 'upvote') 'upvotes' : upvotes + 1,
        if(type == 'downvote') 'downvotes' : downvotes + 1,
      }).eq('id', ideaId);
      
      return type == 'upvote' ? 'upvoted' : 'downvoted';
    }
   }

   Future<String> uploadThumbnail(File file) async{
    final fileName = '${DateTime.now().microsecondsSinceEpoch}_${file.path.split('/').last}';
    //And then access the supabase storage instance
    final storage = _client.storage;
    final response = await storage.from('ideathumbnail').upload(fileName, file);
    final url = storage.from('thumbnails').getPublicUrl(fileName);
    return url;
  }
}