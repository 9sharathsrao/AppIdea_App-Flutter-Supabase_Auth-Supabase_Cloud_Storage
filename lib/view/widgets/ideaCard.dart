import 'package:appidea/controller/supabase_service.dart';
import 'package:appidea/model/idea.dart';
import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

class ideaCard extends StatefulWidget {
  final Idea idea;

  const ideaCard({super.key, required this.idea});

  @override
  State<ideaCard> createState() => _ideaCardState();
}

class _ideaCardState extends State<ideaCard> {
  final SupabaseService _service = SupabaseService();

  late int upvotes;
  late int downvotes;

  @override
  void initState(){
    super.initState();
    upvotes = widget.idea.upvotes;
    downvotes = widget.idea.downvotes;
  }

  void _handleVote(String type) async{
    final result = await _service.voteIdea(widget.idea.id.toString(), type);

    setState(() {
      if(result == 'upvoted'){
        upvotes++;
        downvotes = downvotes > 0 ? downvotes-1 : 0;
      }
      else if(result == 'downvoted'){
        downvotes++;
        upvotes = upvotes > 0 ? upvotes-1 : 0;
      }
      else if(result == 'removedUpvote'){
        upvotes = upvotes > 0 ? upvotes-1 : 0;
      }
      else if(result == 'removedDownvote'){
        downvotes = downvotes > 0 ? downvotes-1 : 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final idea = widget.idea;
    return Card(
      child: Column(
        children: [
          // Thumbnail Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.network(
              widget.idea.thumbnail,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              // Error handling for the network image
              errorBuilder: (context, error, stackTrace) => Container(
                height: 300,
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 50),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      timeago.format(widget.idea.created_at!),
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      "By ${widget.idea.email}",
                      style: const TextStyle(fontSize: 13),
                    )
                  ],
                ),
                const Divider(),
                Text(
                  widget.idea.title,
                  style: const TextStyle(
                      fontSize: 23, fontWeight: FontWeight.bold),
                ),
                Text(
                  widget.idea.description,
                  maxLines: 7,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Upvote
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          minimumSize: const Size(150, 30)),
                      onPressed: () {
                        setState(() {
                          _service.voteIdea(widget.idea.id!.toString(), 'upvote');
                          widget.idea.upvotes++;
                        });
                      },
                      child: Text(
                        "${widget.idea.upvotes} Upvotes",
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                    // Downvote
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          minimumSize: const Size(150, 30)),
                      onPressed: () {
                        setState(() {
                          _service.voteIdea(widget.idea.id!.toString(), 'downvote');
                          widget.idea.downvotes++;
                        });
                      },
                      child: Text(
                        "${widget.idea.downvotes} Devotes",
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}