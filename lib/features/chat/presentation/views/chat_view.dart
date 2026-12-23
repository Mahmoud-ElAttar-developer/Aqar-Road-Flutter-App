import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/chat/data/models/fake_message_model.dart';
import 'package:real_estate_app/features/chat/presentation/widgets/messages_widgets.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  int selectedFilter = 0;
  String searchQuery = '';

  final List<FakeMessageModel> messages = [];

  List<FakeMessageModel> get filteredMessages {
    return messages.where((message) {
      final matchesSearch = message.name.contains(searchQuery.trim());

      final matchesFilter =
          selectedFilter == 0 ||
          (selectedFilter == 1 && message.isRead) ||
          (selectedFilter == 2 && !message.isRead);

      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F2),
      appBar: CustomAppBar(showBackButton: true),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              SizedBox(height: 12.h),

              MessagesSearchBar(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),

              SizedBox(height: 16.h),

              MessagesFilterTabs(
                selectedIndex: selectedFilter,
                onChanged: (index) {
                  setState(() {
                    selectedFilter = index;
                  });
                },
              ),

              SizedBox(height: 18.h),

              Expanded(
                child: filteredMessages.isEmpty
                    ? Center(
                        child: Text(
                          localization.noMessages,
                          style: TextStyle(fontSize: 13.sp, color: Colors.grey),
                        ),
                      )
                    : ListView.separated(
                        padding: EdgeInsets.only(bottom: 16.h),
                        itemCount: filteredMessages.length,
                        separatorBuilder: (_, __) => SizedBox(height: 10.h),
                        itemBuilder: (context, index) {
                          return MessageCard(message: filteredMessages[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
