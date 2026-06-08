import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/notification_model.dart';
import '../../view_model/notification_view_model.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<NotificationViewModel>().fetchNotifications();
    });
  }

  String formatTime(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} mins ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }

  bool isCompleted(NotificationModel item) {
    return item.type == 'booking_completed';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NotificationViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: const Color(0xffF6F6F6),
          appBar: AppBar(
            backgroundColor: const Color(0xffF6F6F6),
            elevation: 0,
            centerTitle: false,
            iconTheme: const IconThemeData(color: Color(0xff26324A)),
            title: const Text(
              'Notifications',
              style: TextStyle(
                color: Color(0xff26324A),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (viewModel.notifications.isNotEmpty)
                IconButton(
                  onPressed: () {
                    viewModel.clearAllNotifications();
                  },
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Color(0xff26324A),
                  ),
                ),
            ],
          ),
          body: viewModel.isLoading
              ? const SizedBox()
              : viewModel.notifications.isEmpty
                  ? const Center(
                      child: Text(
                        'No notifications found',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: viewModel.notifications.length,
                      itemBuilder: (context, index) {
                        final item = viewModel.notifications[index];
                        final completed = isCompleted(item);

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 14,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: completed
                                    ? const Color(0xffFFF0B8)
                                    : const Color(0xffFFE5E5),
                                child: Icon(
                                  completed
                                      ? Icons.check_circle_outline
                                      : Icons.cancel_outlined,
                                  size: 34,
                                  color: completed
                                      ? const Color(0xff26324A)
                                      : Colors.red,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff26324A),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      item.message,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade700,
                                        height: 1.4,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      formatTime(item.createdAt),
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade500,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  viewModel.deleteNotification(item.id);
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
        );
      },
    );
  }
}