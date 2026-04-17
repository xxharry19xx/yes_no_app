import 'package:flutter/material.dart';
import 'package:yes_no_app/presentaion/widgets/chat/her_message_buble.dart';
import 'package:yes_no_app/presentaion/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentaion/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://d26oc3sg82pgk3.cloudfront.net/files/media/edit/image/34768/article_full%401x.png'),
          ),
        ),
        title: Text('Mi amor 🥰'),
      ),

      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7),
        child: Column(
          children: [
            Expanded(
              child:
              ListView.builder(
                itemCount: 100,
                itemBuilder: (context, index) {
                  return (index % 2 == 0) ?
                  HerMessageBubble():
                   MyMessageBubble();
              },)
            ),

            //Todo: caja de mensaje desde mi widgets/shared/message_field_box
            MessageFieldBox(),
          ],
        ),
      ),
    );
  }
}