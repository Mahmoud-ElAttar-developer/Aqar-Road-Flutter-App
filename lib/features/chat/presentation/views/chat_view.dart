import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/chat/data/models/fake_message_model.dart';
import 'package:real_estate_app/features/chat/presentation/widgets/messages_widgets.dart';

class ChatView extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  int selectedFilter = 0;
  String searchQuery = '';

  final List<FakeMessageModel> messages = const [
    FakeMessageModel(
      name: 'محمد علي',
      property: 'شقة مدينة نصر - 3 غرف',
      appointment: 'موعد المعاينة بكرا الساعة 10 ص',
      isRead: false,
    ),
    FakeMessageModel(
      name: 'سالي إبراهيم',
      property: 'شقة مدينة نصر - 3 غرف',
      appointment: 'موعد المعاينة بكرا الساعة 10 ص',
      isRead: true,
    ),
    FakeMessageModel(
      name: 'فريدة أحمد',
      property: 'شقة مدينة نصر - 3 غرف',
      appointment: 'موعد المعاينة بكرا الساعة 10 ص',
      isRead: false,
    ),
  ];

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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F7F2),
        appBar: CustomAppBar(showBackButton: true),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                SizedBox(height: 12.h),

                // Search
                MessagesSearchBar(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),

                SizedBox(height: 16.h),

                // Filters
                MessagesFilterTabs(
                  selectedIndex: selectedFilter,
                  onChanged: (index) {
                    setState(() {
                      selectedFilter = index;
                    });
                  },
                ),

                SizedBox(height: 18.h),

                // Messages List
                Expanded(
                  child: filteredMessages.isEmpty
                      ? Center(
                          child: Text(
                            'لا توجد رسائل',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: EdgeInsets.only(bottom: 16.h),
                          itemCount: filteredMessages.length,
                          separatorBuilder: (_, __) => SizedBox(height: 10.h),
                          itemBuilder: (context, index) {
                            return MessageCard(
                              message: filteredMessages[index],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
