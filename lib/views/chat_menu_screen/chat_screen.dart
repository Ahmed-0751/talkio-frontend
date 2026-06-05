import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';
import 'package:talkio/widgets/custom_text.dart';

// Chat Controller
class ChatController extends GetxController {
  var messages = <Message>[
    Message(sender: "Brooklyn Simmons", text: "Hi", isMe: false),
    Message(sender: "Me", text: "Hey\nNo I haven't. Is it good?", isMe: true),
    Message(
      sender: "Brooklyn Simmons",
      text:
          "Yes and If you are free tonight\nWe can watch it together, So what do you say?",
      isMe: false,
    ),
  ].obs;

  void sendMessage(String text) {
    messages.add(Message(sender: "Me", text: text, isMe: true));
  }
  var selectedIndexes = <int>[].obs;

  void toggleSelection(int index) {
    if (selectedIndexes.contains(index)) {
      selectedIndexes.remove(index);
    } else {
      selectedIndexes.add(index);
    }
  }

  void clearSelection() {
    selectedIndexes.clear();
  }

  bool isSelected(int index) {
    return selectedIndexes.contains(index);
  }
}

class Message {
  final String sender;
  final String text;
  final bool isMe;

  Message({required this.sender, required this.text, required this.isMe});
}

// Chat Screen
class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final ChatController controller = Get.put(ChatController());
  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 5.5.h,),
          Row(
            children: [
              SizedBox(width: 4.w,),
              InkWell(onTap: ()=> Get.back(), child: Icon(Icons.arrow_back, size: 18.sp)),
              SizedBox(width: 3.w),
              Container(
                height: 4.5.h,
                width: 4.5.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: greyColor
                ),
              ),
              SizedBox(width: 3.w),
              customText(
                text: "Ahmed",
                fontSize: 15.5.sp,
                fontWeight: FontWeight.w500,
              ),
              Spacer(),
              PopupMenuButton<String>(
                offset: (Offset(-22,30)),
                color: whiteColor,
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.more_vert),
                onSelected: (value) {
                  if (value == 'share') {
                    // Share logic
                  } else if (value == 'delete') {
                    // Delete logic
                  } else if (value == 'clear') {
                    // Clear chat logic
                  }
                },
                itemBuilder: (BuildContext context) => [
                  const PopupMenuItem(
                    value: 'share',
                    child: Text('Share'),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete'),
                  ),
                  const PopupMenuItem(
                    value: 'clear',
                    child: Text('Clear Chat'),
                  ),
                ],
              ),

              SizedBox(width: 4.w),
            ],
          ),
          Divider(),
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.h),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return Align(
                    alignment: message.isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Obx(
                        ()=> InkWell(
                        onLongPress: () {
                          controller.toggleSelection(index);
                          print("Shhhh: ${controller.selectedIndexes}");
                        },
                        onTap: () {
                          if (controller.selectedIndexes.isNotEmpty) {
                            controller.toggleSelection(index);
                            print("Shhhh: ${controller.selectedIndexes}");

                          }},
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 1.h,
                            horizontal: 3.w,
                          ),
                          margin: EdgeInsets.symmetric(vertical: 0.5.h),
                          constraints: BoxConstraints(maxWidth: 70.w),
                          decoration: BoxDecoration(
                            color: controller.isSelected(index)? blueColor: message.isMe
                                ? secondaryColor.withValues(alpha: 0.5)
                                : greyColor.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:
                              message.text ==
                                  "OK" // For image sticker
                              ? Image.asset('assets/images/ok.png', width: 20.w)
                              : customText(text: message.text, fontSize: 14.5.sp),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SafeArea(
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 1.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.2.h),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.image_outlined),
                          ),
                          SizedBox(
                            width: 64.w,
                            child: TextField(
                              controller: textController,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Message..",
                              ),
                            ),
                          ),
                          textButton(
                            "SEND",
                            ontap: () {
                              if (textController.text.isNotEmpty) {
                                controller.sendMessage(textController.text);
                                textController.clear();
                              }
                            },
                          ),
                          SizedBox(width: 1.5.w),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ),
        ],
      ),
    );
  }
}
