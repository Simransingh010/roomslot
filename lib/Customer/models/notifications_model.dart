import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NotificationModel extends Equatable {
  final String notification;
  final Icon icon;
  final String id;
  final String time;

  const NotificationModel({
    required this.notification,
    required this.icon,
    required this.id,
    required this.time,
  });

  static List<NotificationModel> notifications = [
    const NotificationModel(
        notification: 'Tour Booked Successfully',
        icon: Icon(Icons.calendar_month),
        id: '1',
        time: '1 hr'),
    const NotificationModel(
        notification: 'Exclusive Offer Out',
        icon: Icon(Icons.percent),
        id: '2',
        time: '1.5 hr'),
    const NotificationModel(
        notification: 'Property Review Request',
        icon: Icon(Icons.star),
        id: '3',
        time: '2 hr'),
    const NotificationModel(
        notification: 'Property Review Request',
        icon: Icon(Icons.star),
        id: '3',
        time: '2 hr'),
    const NotificationModel(
        notification: 'New Message Received',
        icon: Icon(Icons.message),
        id: '4',
        time: '2.5 hr'),
    const NotificationModel(
        notification: 'Password Changed Successfully',
        icon: Icon(Icons.lock),
        id: '5',
        time: '3 hr'),
    const NotificationModel(
        notification: 'Booking Reminder',
        icon: Icon(Icons.event),
        id: '6',
        time: '3.5 hr'),
    const NotificationModel(
        notification: 'New Comment on Your Post',
        icon: Icon(Icons.comment),
        id: '7',
        time: '4 hr'),
    const NotificationModel(
        notification: 'Friend Request Accepted',
        icon: Icon(Icons.person_add),
        id: '8',
        time: '4.5 hr'),
    const NotificationModel(
        notification: 'New Feature Released',
        icon: Icon(Icons.new_releases),
        id: '9',
        time: '5 hr'),
    const NotificationModel(
        notification: 'Payment Received',
        icon: Icon(Icons.payment),
        id: '10',
        time: '5.5 hr'),
    const NotificationModel(
        notification: 'App Update Available',
        icon: Icon(Icons.system_update),
        id: '11',
        time: '6 hr'),
    const NotificationModel(
        notification: 'Event Invitation',
        icon: Icon(Icons.event_available),
        id: '12',
        time: '6.5 hr'),
    const NotificationModel(
        notification: 'Survey Participation Request',
        icon: Icon(Icons.poll),
        id: '13',
        time: '7 hr'),
    const NotificationModel(
        notification: 'New Follower',
        icon: Icon(Icons.person),
        id: '14',
        time: '7.5 hr'),
    const NotificationModel(
        notification: 'Weekly Digest Ready',
        icon: Icon(Icons.article),
        id: '15',
        time: '8 hr'),
    const NotificationModel(
        notification: 'Welcome to the Community!',
        icon: Icon(Icons.group),
        id: '16',
        time: '8.5 hr'),
    const NotificationModel(
        notification: 'Subscription Renewed',
        icon: Icon(Icons.subscriptions),
        id: '17',
        time: '9 hr'),
    const NotificationModel(
        notification: 'Profile Picture Updated',
        icon: Icon(Icons.camera_alt),
        id: '18',
        time: '9.5 hr'),
    const NotificationModel(
        notification: 'Meeting Reminder',
        icon: Icon(Icons.schedule),
        id: '19',
        time: '10 hr'),
    const NotificationModel(
        notification: 'Weather Alert',
        icon: Icon(Icons.wb_sunny),
        id: '20',
        time: '10.5 hr'),
    const NotificationModel(
        notification: 'System Maintenance Scheduled',
        icon: Icon(Icons.build),
        id: '21',
        time: '11 hr'),
    const NotificationModel(
        notification: 'Security Alert',
        icon: Icon(Icons.security),
        id: '22',
        time: '11.5 hr'),
    const NotificationModel(
        notification: 'Battery Low',
        icon: Icon(Icons.battery_alert),
        id: '23',
        time: '12 hr'),
    const NotificationModel(
        notification: 'Friend Birthday Today',
        icon: Icon(Icons.cake),
        id: '24',
        time: '12.5 hr'),
    const NotificationModel(
        notification: 'Your Order is Out for Delivery',
        icon: Icon(Icons.local_shipping),
        id: '25',
        time: '13 hr'),
    const NotificationModel(
        notification: 'New Podcast Episode Available',
        icon: Icon(Icons.mic),
        id: '26',
        time: '13.5 hr'),
    const NotificationModel(
        notification: 'New Article Published',
        icon: Icon(Icons.library_books),
        id: '27',
        time: '14 hr'),
    const NotificationModel(
        notification: 'Service Interruption Notice',
        icon: Icon(Icons.error_outline),
        id: '28',
        time: '14.5 hr'),
    const NotificationModel(
        notification: 'New Like on Your Photo',
        icon: Icon(Icons.thumb_up),
        id: '29',
        time: '15 hr'),
    const NotificationModel(
        notification: 'Account Verification Needed',
        icon: Icon(Icons.verified_user),
        id: '30',
        time: '15.5 hr'),
    const NotificationModel(
        notification: 'You Have a New Match!',
        icon: Icon(Icons.favorite),
        id: '31',
        time: '16 hr'),
    const NotificationModel(
        notification: 'Flash Sale Starts Now!',
        icon: Icon(Icons.flash_on),
        id: '32',
        time: '16.5 hr'),
    const NotificationModel(
        notification: 'Invitation to Connect',
        icon: Icon(Icons.link),
        id: '33',
        time: '17 hr'),
    const NotificationModel(
        notification: 'Breaking News Alert',
        icon: Icon(Icons.announcement),
        id: '34',
        time: '17.5 hr'),
    const NotificationModel(
        notification: 'New Job Recommendation',
        icon: Icon(Icons.work),
        id: '35',
        time: '18 hr'),
    const NotificationModel(
        notification: 'Course Completion Congratulations',
        icon: Icon(Icons.school),
        id: '36',
        time: '18.5 hr'),
    const NotificationModel(
        notification: 'New Recipe Uploaded',
        icon: Icon(Icons.restaurant_menu),
        id: '37',
        time: '19 hr'),
    const NotificationModel(
        notification: 'Membership Benefits Updated',
        icon: Icon(Icons.card_membership),
        id: '38',
        time: '19.5 hr'),
    const NotificationModel(
        notification: 'Your Subscription is Expiring Soon',
        icon: Icon(Icons.warning),
        id: '39',
        time: '20 hr'),
    const NotificationModel(
        notification: 'Daily Exercise Reminder',
        icon: Icon(Icons.fitness_center),
        id: '40',
        time: '20.5 hr'),
    const NotificationModel(
        notification: 'Your Cart is Waiting',
        icon: Icon(Icons.shopping_cart),
        id: '41',
        time: '21 hr'),
    const NotificationModel(
        notification: 'Virtual Meeting Link',
        icon: Icon(Icons.link),
        id: '42',
        time: '21.5 hr'),
    const NotificationModel(
        notification: 'Update Your App',
        icon: Icon(Icons.update),
        id: '43',
        time: '22 hr')
  ];
  @override
  // TODO: implement props
  List<Object?> get props => [
        notification,
        icon,
        id,
        time,
      ];
}
