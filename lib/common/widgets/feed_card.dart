import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/presentation/general/feeds/bloc/feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/pages/single_feed.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class FeedCard extends StatefulWidget {
  final Feed feed;
  const FeedCard({super.key, required this.feed});

  @override
  State<FeedCard> createState() => _FeedCardState(feed);
}

class _FeedCardState extends State<FeedCard> {
  Feed? feed;
  _FeedCardState(this.feed);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => SingleFeed(feed: widget.feed,feedIndex: context.read<FeedBloc>().feeds.indexOf(feed!))));
      },
      child: SizedBox(
        width: double.maxFinite,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 5.0),
          decoration: ThemeHelper().containerDecoration2(),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Constants().primaryBackground,
                                width: 2.0)),
                        child: UserCircularImage(id: widget.feed.userId)),
                    const SizedBox(width: 10.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.6,
                          child:
                              MediumText(text: "${widget.feed.title.toUpperCase()}"),
                        ),
                        StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection("users")
                                .where("uid", isEqualTo: widget.feed.userId)
                                .snapshots(),
                            builder: (context,
                                AsyncSnapshot<QuerySnapshot> authorStream) {
                              if (authorStream.hasData) {
                                final DocumentSnapshot author =
                                    authorStream.data!.docs[0];

                                return SmallText(
                                    text:
                                        "By ${author["title"]} ${author["name"]}");
                              } else {
                                return const SizedBox();
                              }
                            })
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                widget.feed.image != ""
                    ? Column(
                        children: [
                          CachedNetworkImage(
                            imageUrl: widget.feed.image,
                            imageBuilder: (context, feedImage) {
                              return Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.2,
                                width: double.maxFinite,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: feedImage, fit: BoxFit.cover),
                                    borderRadius: BorderRadius.circular(10.0)),
                              );
                            },
                          ),
                          const SizedBox(height: 10.0),
                        ],
                      )
                    : const SizedBox(),
                Row(
                  children: [
                    Expanded(
                      child: widget.feed.content.length > 50
                          ? SmallText(
                              text: "${widget.feed.content.substring(0, 45)}.....")
                          : SmallText(text: "${widget.feed.content}"),
                    )
                  ],
                ),
                const SizedBox(height: 15.0),
                Row(
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.0, vertical: 3.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        border: Border.all(
                            color: Constants().primaryBackground, width: 1.0),
                      ),
                      child: SmallText(text: "${widget.feed.views} views"),
                    ),
                    const SizedBox(width: 15.0),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.0, vertical: 3.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        border: Border.all(
                            color: Constants().primaryBackground, width: 1.0),
                      ),
                      child: SmallText(text: "${widget.feed.comments} comments"),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
