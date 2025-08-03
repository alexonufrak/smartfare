import 'package:flutter/material.dart';

class MockData {
  // User Profile
  static const Map<String, dynamic> userProfile = {
    'name': 'Sarah Johnson',
    'email': 'sarah.j@email.com',
    'profileImage': 'https://i.pravatar.cc/150?img=5',
    'memberSince': '2024',
    'tier': 'Silver',
    'totalSavings': 127.45,
    'tripsThisMonth': 42,
    'carbonSaved': '234 kg',
  };
  
  // Points and Rewards
  static const int currentPoints = 2450;
  static const int pointsToNextReward = 550;
  
  // Current Fare Status
  static const Map<String, dynamic> fareStatus = {
    'status': 'Off-Peak',
    'multiplier': 0.75,
    'nextChange': '5:00 PM',
    'savings': '\$0.50',
  };
  
  // Recent Trips
  static const List<Map<String, dynamic>> recentTrips = [
    {
      'from': 'Union Station',
      'to': 'Gallery Place',
      'time': '8:45 AM',
      'date': 'Today',
      'fare': 2.25,
      'points': 30,
      'status': 'Off-Peak',
    },
    {
      'from': 'Bethesda',
      'to': 'Foggy Bottom',
      'time': '6:30 PM',
      'date': 'Yesterday',
      'fare': 3.85,
      'points': 15,
      'status': 'Peak',
    },
    {
      'from': 'Arlington',
      'to': 'L\'Enfant Plaza',
      'time': '2:15 PM',
      'date': 'Monday',
      'fare': 2.75,
      'points': 25,
      'status': 'Off-Peak',
    },
  ];
  
  // Available Rewards
  static const List<Map<String, dynamic>> availableRewards = [
    {
      'id': '1',
      'title': '\$5 Off Next Trip',
      'points': 500,
      'icon': Icons.confirmation_number,
      'color': Colors.blue,
      'description': 'Get \$5 off your next metro trip',
    },
    {
      'id': '2',
      'title': 'Free Coffee',
      'points': 300,
      'icon': Icons.coffee,
      'color': Colors.brown,
      'description': 'Redeem at partner cafes near stations',
    },
    {
      'id': '3',
      'title': 'Weekend Pass',
      'points': 1000,
      'icon': Icons.weekend,
      'color': Colors.green,
      'description': 'Unlimited weekend travel',
    },
    {
      'id': '4',
      'title': '20% Off Lunch',
      'points': 200,
      'icon': Icons.restaurant,
      'color': Colors.orange,
      'description': 'At select downtown restaurants',
    },
  ];
  
  // Achievements/Badges
  static const List<Map<String, dynamic>> achievements = [
    {
      'id': '1',
      'title': 'Early Bird',
      'description': '10 trips before 7 AM',
      'icon': Icons.wb_sunny,
      'progress': 7,
      'total': 10,
      'earned': false,
      'color': Colors.orange,
    },
    {
      'id': '2',
      'title': 'Off-Peak Champion',
      'description': '50 off-peak trips',
      'icon': Icons.timer,
      'progress': 50,
      'total': 50,
      'earned': true,
      'color': Colors.green,
    },
    {
      'id': '3',
      'title': 'Weekend Warrior',
      'description': '20 weekend trips',
      'icon': Icons.weekend,
      'progress': 15,
      'total': 20,
      'earned': false,
      'color': Colors.purple,
    },
    {
      'id': '4',
      'title': 'Green Commuter',
      'description': 'Save 100kg of CO2',
      'icon': Icons.eco,
      'progress': 234,
      'total': 100,
      'earned': true,
      'color': Colors.teal,
    },
  ];
  
  // Trip Planning Routes
  static const List<Map<String, dynamic>> suggestedRoutes = [
    {
      'id': '1',
      'duration': '12 min',
      'transfers': 0,
      'baseFare': 2.75,
      'currentFare': 2.25,
      'savings': 0.50,
      'points': 25,
      'line': 'Red Line',
      'lineColor': Colors.red,
      'steps': ['Board at Union Station', 'Travel 4 stops', 'Exit at Gallery Place'],
    },
    {
      'id': '2',
      'duration': '18 min',
      'transfers': 1,
      'baseFare': 3.25,
      'currentFare': 2.50,
      'savings': 0.75,
      'points': 30,
      'line': 'Blue/Orange',
      'lineColor': Colors.blue,
      'steps': ['Board Blue Line at Union Station', 'Transfer at Metro Center', 'Exit at Gallery Place'],
    },
  ];
  
  // Popular Stations
  static const List<Map<String, dynamic>> popularStations = [
    {'name': 'Union Station', 'line': 'Red', 'color': Colors.red},
    {'name': 'Gallery Place', 'line': 'Multi', 'color': Colors.grey},
    {'name': 'Metro Center', 'line': 'Multi', 'color': Colors.grey},
    {'name': 'Dupont Circle', 'line': 'Red', 'color': Colors.red},
    {'name': 'L\'Enfant Plaza', 'line': 'Multi', 'color': Colors.grey},
  ];
  
  // Fare History for Chart
  static const List<Map<String, dynamic>> fareHistory = [
    {'time': '6 AM', 'fare': 3.85, 'type': 'Peak'},
    {'time': '9 AM', 'fare': 2.25, 'type': 'Off-Peak'},
    {'time': '12 PM', 'fare': 2.25, 'type': 'Off-Peak'},
    {'time': '5 PM', 'fare': 3.85, 'type': 'Peak'},
    {'time': '8 PM', 'fare': 2.75, 'type': 'Standard'},
    {'time': '11 PM', 'fare': 2.25, 'type': 'Off-Peak'},
  ];
}