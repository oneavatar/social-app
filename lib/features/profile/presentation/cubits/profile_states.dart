import 'package:social_app/features/profile/domain/entities/profile_user.dart';

abstract class ProfileStates {}

// Initial state
class ProfileInitial extends ProfileStates {}

// Loading state
class ProfileLoading extends ProfileStates {}

// Loaded state
class ProfileLoaded extends ProfileStates {
  final ProfileUser profileUser;

  ProfileLoaded(this.profileUser);
}

// Error state
class ProfileError extends ProfileStates {
  final String message;

  ProfileError(this.message);
}