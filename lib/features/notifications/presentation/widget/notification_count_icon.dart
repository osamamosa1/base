import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/routes/app_routes.dart';
import '/features/notifications/domain/entities/get_notifications_response.dart';
import '/features/notifications/presentation/cubits/notifications_count_cubit/notifications_count_cubit.dart';
import '/injection_container.dart';

class NotifyCountIcon extends StatelessWidget {
  const NotifyCountIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCountCubit, NotificationsCountState>(
      builder: (context, state) {
        if (state is NotificationsCountLoadingState) {
          return Center(
            child: CircularProgressIndicator(color: colors.textColor),
          );
        } else if (state is NotificationsCountSuccessState) {
          NotificationData data = state.response.data as NotificationData;
          int count = data.unreadCount ?? 0;
          if (count < 1) {
            return InkWell(
              onTap:
                  () => Navigator.pushNamed(
                    context,
                    Routes.notificationsScreenRoute,
                  ),
              child: Icon(
                Icons.notifications,
                color: colors.textColor,
                size: 36.r,
              ),
            );
          } else {
            return InkWell(
              onTap:
                  () => Navigator.pushNamed(
                    context,
                    Routes.notificationsScreenRoute,
                  ),
              child: badges.Badge(
                badgeContent: Text(
                  count.toString(),
                  style: const TextStyle(color: Colors.white),
                ),
                badgeStyle: badges.BadgeStyle(
                  badgeColor: colors.review, // Badge color
                ),
                position: badges.BadgePosition.topStart(top: -5, start: -5),
                child: Icon(
                  Icons.notifications,
                  color: colors.textColor,
                  size: 36.r,
                ),
              ),
            );
          }
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
