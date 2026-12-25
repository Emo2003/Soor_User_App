import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/features/chat/presentation/view/widget/chat_container.dart';
import 'package:soor_app/features/chat/presentation/view_model/chat_cubit.dart';
import 'package:soor_app/features/chat/presentation/view_model/chat_state.dart';

import '../../../../core/themes/color_manager.dart';
import '../../../confirm_location/widget/custom_app_bar.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: CustomAppBar(
          title: "Chats",
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is ChatRoomsLoading) {
            return const Center(
              child: CircularProgressIndicator(color: ColorManager.secondary),
            );
          }
          if (state is ChatRoomsError && state.message.isEmpty) {
            return Center(
              child: Text(state.message, style: StyleManager.whiteText),
            );
          }
          if (state is ChatRoomsSuccess && state.chatRooms.isNotEmpty) {
            return Padding(
              padding: EdgeInsets.all(15.w),
              child: ListView.separated(
                separatorBuilder: (context, index) => 10.verticalSpace,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return ChatContainer(isNewMessage: index == 0);
                },
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
