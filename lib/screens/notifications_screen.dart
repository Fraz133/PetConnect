import 'package:flutter/material.dart';
import '../models/message_model.dart';
import '../utils/constants.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: NotificationModel.mockNotifications.length,
      itemBuilder: (context, index) {
        final notification = NotificationModel.mockNotifications[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingMedium,
            vertical: 6,
          ),
          leading: CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage(notification.userImage),
          ),
          title: RichText(
            text: TextSpan(
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyLarge!.color,
                fontSize: 13,
              ),
              children: [
                TextSpan(
                  text: notification.username,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(text: ' ${notification.message}'),
              ],
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              _formatTimestamp(notification.timestamp),
              style: const TextStyle(
                color: AppConstants.greyText,
                fontSize: 12,
              ),
            ),
          ),
          trailing: notification.postImage != null
              ? Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    image: DecorationImage(
                      image: NetworkImage(notification.postImage!),
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              : notification.type == 'follow'
                  ? TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Theme.of(context).brightness == Brightness.light
                            ? Colors.white
                            : Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'Follow',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : null,
        );
      },
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
