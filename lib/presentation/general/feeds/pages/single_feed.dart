import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/light_text.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/modal_top.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/feed_comment.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/comments_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/delete_comment_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/load_feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/post_comment_bloc.dart';
import 'package:degesh/presentation/general/feeds/pages/author_profile.dart';
import 'package:degesh/presentation/general/feeds/states.dart/comments_states.dart';
import 'package:degesh/presentation/general/feeds/states.dart/delete_comment_states.dart';
import 'package:degesh/presentation/general/feeds/states.dart/load_feed_states.dart';
import 'package:degesh/presentation/general/feeds/states.dart/post_comment_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class SingleFeed extends StatefulWidget {
  final Feed feed;
  final int? feedIndex;
  const SingleFeed({super.key,required this.feed,required this.feedIndex});

  @override
  State<SingleFeed> createState() => _SingleFeedState(feed,feedIndex);
}

class _SingleFeedState extends State<SingleFeed> {
Feed? feed;
int? feedIndex;
 _SingleFeedState(this.feed,this.feedIndex);
 int? totalComents;
 final TextEditingController commentController = TextEditingController();
 AppUser? user;
 final GlobalKey<FormState> formkey = GlobalKey<FormState>();
 FeedComment? activeComment;
 int? commentIndex;



 confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this comment"),
      actions: [
      BlocConsumer<DeleteCommentBloc,DeleteCommentStates>(
        builder: (context,state){
          if(state is DeletingComment){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteCommentBloc = context.read<DeleteCommentBloc>();
              deleteCommentBloc.deleteComment(activeComment!,commentIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteCommentError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteCommentSuccess){
           final commentsBloc = context.read<CommentsBloc>();
          await commentsBloc.removeComment(state.indexOfComment);
            setstate((){
              activeComment = null;
              commentIndex = null;
            });

            Navigator.pop(context);
          }
        }) ,
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Cancel",style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.w500,fontSize:13.0)))
      ],
    );
   });
  }
  );
  setState((){});
}





 postComment() async{
  await showModalBottomSheet(
    isDismissible: true,
    isScrollControlled: true,
    context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Padding(
        padding: EdgeInsets.only(bottom:MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          height:MediaQuery.of(context).size.height * 0.6,
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 20.0),
          child: SingleChildScrollView(
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  const ModalTop(),
                 const  Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MediumText(text: "post comment below")
                    ],
                  ),
                  ThemeHelper().gap(context, 0.03),
              
              
                     
                   TextFormField(
                     keyboardType: TextInputType.text,
                     controller: commentController,
              maxLines: 20,
              minLines: 2,
                     style:inputStyle(),
                     decoration:InputDecoration(
               hintText:"comment",
                     ),
                     validator: (value){
              if(value!.isEmpty){
                return "please write a comment";
              }
              return null;
                     },
                   ),
              
                   ThemeHelper().gap(context,0.03),
              
                 BlocConsumer<PostCommentBloc,PostCommentStates>(
                  builder: (context,state){
                    if(state is PostingComment){
              return  SizedBox(
                width:double.maxFinite,
                child: BigButton(context, text: "Post", pressed: () async{}, isLoading: true));
                    }else{
              return  SizedBox(
                width:double.maxFinite,
                child: BigButton(context, text: "Post", pressed: () async{
                 if(!formkey.currentState!.validate()){
                  return;
                 }else{
                  formkey.currentState!.validate();
                  final postCommentBloc = context.read<PostCommentBloc>();
                    FeedComment comment = FeedComment(
                  comment: commentController.text, 
                  commentorId:user!.uid, feedId: feed!.id, id:DateTime.now().millisecondsSinceEpoch.toString());
                  postCommentBloc.postComment(comment);
                 }
                }, isLoading: false),
              );
                    }
                  }, listener:(context,state) async{
                    if(state is PostCommentError){
                      commentController.clear();
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }else if(state is PostCommentSuccess){
                      final commentsBloc = context.read<CommentsBloc>();
                      await commentsBloc.addComment(state.comment);
                       commentController.clear();
                      Navigator.pop(context);
                    }
                  } )
              
              
              
                ],
              ),
            ),
          ),
        ),
      );
    });
  });
  setState(() {
    
  });
 }


 @override
 void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
     totalComents = feed!.comments;
    });

    context.read<LoadFeedBloc>().loadFeed(feed!, feedIndex!);
    context.read<CommentsBloc>().getComments(feed!);
    
 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        iconTheme: const IconThemeData(color:Color(0xFFFFFFFF)),
        backgroundColor: Constants().primaryBackground,
        title: LightText(text: feed!.title),
        centerTitle: true,
      ),
      body:BlocConsumer<LoadFeedBloc,LoadFeedStates>(builder: (context,state){
        if(state is LoadingFeed){
          return ThemeHelper().pageLoader();
        }else if(state is LoadFeedError){
          return ErrorPage(message: state.error);
        }else if(state is LoadFeedSuccess){
          return  ListView(
        children: [
         feed!.image == "" ? const SizedBox() : CachedNetworkImage(
            imageUrl: feed!.image,
            imageBuilder: (context,SingleFeedimage){
              return Container(
                height:MediaQuery.of(context).size.height * 0.3,
                width:double.maxFinite,
                decoration: BoxDecoration(
                  image:DecorationImage(image:SingleFeedimage,fit:BoxFit.cover)
                )
              );
            },
            ),

            ThemeHelper().gap(context, 0.03),
            Container(
              width:double.maxFinite,
              padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
              child: Column(
                children: [
                   Row(
                    children: [
                      Expanded(
                        child: MediumText(text: feed!.title.toUpperCase()),
                      )
                    ],
                   ),

                   const SizedBox(height:10.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                       UserCircularImage(id: feed!.userId),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           MediumText(text: "${state.author.title} ${state.author.name.toUpperCase()}"),
                            SmallText(text: DateTime.fromMillisecondsSinceEpoch(feed!.created).toString())
                          ],
                        )
                    ],
                  ),

                  const SizedBox(height:20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SmallText(text: "${feed!.views} views"),
                          const SizedBox(width:20.0),
                          StreamBuilder(
                            stream: FirebaseFirestore.instance.collection("feed_comments").where("feed_id",isEqualTo: feed!.id).snapshots(),
                             builder: (context,AsyncSnapshot<QuerySnapshot>commentStream){
                              if(commentStream.hasData){
                                return SmallText(text: "${commentStream.data!.docs.length} comments");
                              }else{
                                return const SizedBox();
                              }
                             }
                             )
                        ],
                      ),


                      GestureDetector(
                        onTap: (){
                          Navigator.push(context,MaterialPageRoute(builder: (context) => AuthorProfile(author: state.author,feedId: feed!.id)));
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.0,vertical: 10.0),
                          decoration: BoxDecoration(
                            color:Colors.black12,
                            borderRadius: BorderRadius.circular(5.0)
                          ),
                          child: Text("View Author",style:GoogleFonts.nunitoSans(color:Colors.black,fontSize:12.0,fontWeight:FontWeight.w600)),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),

             ThemeHelper().gap(context,0.01),

             const Divider(height:20.0,thickness: 0.5,color:Colors.grey),

             Container(
              padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
               child: Row(
                children: [
                  Expanded(child: MediumText(text: feed!.content))
                ],
               ),
             ),


                ThemeHelper().gap(context,0.01),

             const Divider(height:20.0,thickness: 0.5,color:Colors.grey),


            Padding(padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
            child:  StreamBuilder(
                        stream: FirebaseFirestore.instance.collection("feed_comments").where("feed_id",isEqualTo: feed!.id).snapshots(),
                         builder: (context,AsyncSnapshot<QuerySnapshot>commentStream){
                          if(commentStream.hasData){
                            return MediumText(text: "${commentStream.data!.docs.length} comments");
                          }else{
                            return const SizedBox();
                          }
                         }
                         )
            ),

           BlocBuilder<CommentsBloc,CommentsStates>(builder: (context,state){
            if(state is GettingComments){
              return const SizedBox();
            }else if(state is GetCommentsError){
              return ErrorPage(message: state.message);
            }else if(state is GetCommentsSuccess){
              return Column(
                children: state.comments.map((comment){
                  return Container(
                  margin: const EdgeInsets.only(bottom:20.0),
                  child: ListTile(
                    leading: SizedBox(
                      width:MediaQuery.of(context).size.width * 0.2,
                      child: UserCircularImage(id:comment.commentorId),
                    ),

                    title: StreamBuilder(
                      stream:FirebaseFirestore.instance.collection("users").where("uid",isEqualTo: comment.commentorId).snapshots(),
                      builder:(context,AsyncSnapshot<QuerySnapshot>userStream){
                        if(userStream.hasData){
                          final DocumentSnapshot commentUser = userStream.data!.docs[0];
                          return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MediumText(text: "${commentUser["title"]} ${commentUser["name"].toUpperCase()}"),
                        comment.commentorId == user!.uid ? IconButton(onPressed:(){
                         setState(() {
                           activeComment = comment;
                           commentIndex = state.comments.indexOf(comment);
                         });
                         confirmDelete();
                        },icon:const Icon(Icons.delete,color:Colors.red,size:20.0)) : const SizedBox()
                      ],
                    );
                        }else{
                          return const SizedBox();
                        }
                      }
                    ),

                    subtitle: Row(
                      children: [
                        Expanded(
                          child: SmallText(text: comment.comment),
                        )
                      ],
                    ),
                  ),
                );
                }).toList(),
              );
            }else{
              return const SizedBox();
            }
           }),

           ThemeHelper().gap(context, 0.1),
        ],
      );
        }else{
          return const SizedBox();
        }
      },
      listener: (context,state) async{
        if(state is LoadFeedSuccess){
          final feedBloc = context.read<FeedBloc>();
          await feedBloc.updateFeed(state.feed, state.indexOfFeed);
        }
      },
      )
      
     ,
      floatingActionButton: FloatingActionButton(onPressed: (){
        postComment();
      },child: Icon(Icons.comment,color:Constants().primaryBackground),),
    );
  }
}