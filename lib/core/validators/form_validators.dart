import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Common Form Validators
/// Reusable validation functions for forms
class FormValidators {
  FormValidators._();

  /// Email validation
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }

  /// Password validation
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }
    
    return null;
  }

  /// Confirm password validation
  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (value != password) {
      return 'Passwords do not match';
    }
    
    return null;
  }

  /// Name validation
  static String? name(String? value, {bool required = false}) {
    if (value == null || value.isEmpty) {
      return required ? 'Name is required' : null;
    }
    
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    
    if (value.trim().length > 50) {
      return 'Name must be less than 50 characters';
    }
    
    return null;
  }

  /// Phone validation
  static String? phone(String? value, {bool required = false}) {
    if (value == null || value.isEmpty) {
      return required ? 'Phone number is required' : null;
    }
    
    final phoneRegex = RegExp(r'^[0-9]{10}$');
    
    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Phone number must be exactly 10 digits';
    }
    
    return null;
  }

  /// Birth date validation
  static String? birthDate(DateTime? value, {bool required = false}) {
    if (value == null) {
      return required ? 'Birth date is required' : null;
    }
    
    final now = DateTime.now();
    final minDate = DateTime(1900, 1, 1);
    
    if (value.isAfter(now)) {
      return 'Birth date cannot be in the future';
    }
    
    if (value.isBefore(minDate)) {
      return 'Birth date must be after 1900';
    }
    
    // Check if user is at least 13 years old
    final age = now.year - value.year;
    if (age < 13 || (age == 13 && now.month < value.month) || 
        (age == 13 && now.month == value.month && now.day < value.day)) {
      return 'You must be at least 13 years old';
    }
    
    return null;
  }

  /// Birth time validation
  static String? birthTime(String? value, {bool required = false}) {
    if (value == null || value.isEmpty) {
      return required ? 'Birth time is required' : null;
    }
    
    final timeRegex = RegExp(r'^([0-1][0-9]|2[0-3]):[0-5][0-9]$');
    
    if (!timeRegex.hasMatch(value.trim())) {
      return 'Birth time must be in HH:mm format (24-hour)';
    }
    
    return null;
  }

  /// Gender validation
  static String? gender(String? value, {bool required = false}) {
    if (value == null || value.isEmpty) {
      return required ? 'Gender is required' : null;
    }
    
    final validGenders = ['male', 'female', 'other'];
    if (!validGenders.contains(value.toLowerCase())) {
      return 'Gender must be Male, Female, or Other';
    }
    
    return null;
  }

  /// Format date to YYYY-MM-DD string
  static String formatDateToString(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Parse date from YYYY-MM-DD string
  static DateTime? parseDateFromString(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return null;
    }
    
    try {
      return DateFormat('yyyy-MM-dd').parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Format time to HH:mm string
  static String formatTimeToString(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  /// Parse time from HH:mm string
  static TimeOfDay? parseTimeFromString(String? timeString) {
    if (timeString == null || timeString.isEmpty) {
      return null;
    }
    
    try {
      final parts = timeString.split(':');
      if (parts.length != 2) return null;
      
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      
      if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
        return null;
      }
      
      return TimeOfDay(hour: hour, minute: minute);
    } catch (e) {
      return null;
    }
  }
}
