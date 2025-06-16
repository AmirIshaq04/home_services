import 'package:beatask_flutter/features/professional/domain/usecases/add_service_usecase.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/add_service_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddServiceCubit extends Cubit<AddServiceState> {
  final AddServiceUsecase _usecase;

  AddServiceCubit(
    this._usecase,
  ) : super(AddServiceInitial());
  final Map<String, List<String>> categorySkillsMap = {
    'Home Improvement': [
      'Residential Cleaning Services',
      'Lawn Care and Trimming',
      'Interior Decorating and Design',
      'Home Repair and Handyman Services',
      'Roofing Repair and Maintenance',
      'General Construction Services',
      'Environmental and Air Quality Testing',
      'Appliance Setup and Installation',
      'Appliance Maintenance and Repair',
    ],
    'Wellness': [
      'Fitness Coaching',
      'Personal Development Coaching',
      'Yoga Sessions',
      'Pilates Sessions',
      'Nutritional Guidance',
      'Family Therapy',
      'Health and Wellness',
      'Marriage and Relationship Therapy',
      'Rehabilitation Therapy',
      'Mental Health Therapy and Counseling',
    ],
    'Pets': [
      'Dog Walking',
      'Pet Sitting',
      'Grooming',
      'Dog Daycare',
      'Dog Training',
    ],
    'Business': [
      'Accounting',
      'Corporate Law Attorney',
      'Business Tax Preparation',
      'Business Consulting',
      'Criminal Defense Attorney',
      'Divorce Attorney',
      'Intellectual Property Attorney',
      'Marketing',
      'Personal Financial Planning',
      'Real Estate Attorney',
    ],
    'IT and Graphic Design': [
      'Animation',
      'Graphic Design',
      'Logo Design',
      'Presentation Design',
      'Software Development',
      'Social Media Marketing',
      'Web Design',
      'Writing and Editing Services',
    ],
    'Events': [
      'DJ',
      'Wedding planner',
      'Wedding and Event Catering',
      'Wedding and Event Makeup',
      'Photo Booth Rental',
      'Bartending',
      'Event Planning',
      'Event Security & Bouncer Services',
      'Music Entertainment',
      'Personal Chef',
      'Wedding Cakes',
      'Wedding Coordination',
      'Wedding Florist',
      'Wedding Planning',
      'Wedding and Event Hair Styling',
      'Wedding and Event Photography',
      'Wedding and Event Venue Rental',
      'Wedding and Event Videography',
    ],
    'Lessons': [
      'Singing',
      'Piano',
      'Personal Self-Defense Training',
      'Literacy Tutoring',
      'Mathematics Tutoring',
      'Individual Yoga Sessions',
      'Acting Coaching',
      'Guitar Instruction',
      'Science Tutoring',
      'Language Lessons',
      'Test Preparation Services',
    ],
    'Legal': [
      'Business Law',
      'Contract Negotiation',
      'Legal Interpretation',
      'Disability Rights',
      'Estate Planning',
      'Immigration',
      'Intellectual Property',
      'Global Law',
      'Workplace Rights',
      'Legal Documentation',
      'Conflict Resolution',
      'Injury Claims',
      'Legal Process',
      'Property Law',
      'Tax Regulation',
      'Traffic Violations',
      'Wills and Trusts',
    ],
    'Troubleshooting and Repair': [
      'Computer Troubleshooting',
      'Data Retrieval',
      'Mobile Device Repair',
      'Fitness Equipment Fix',
      'Repair',
      'Appliance Setup',
      'Network Support',
    ],
    'Personal': [
      'CV writing',
      'House and Dog sitter',
      'Private Investigation',
      'Photography',
      'Individual Tax Preparation',
    ],
  };

  void selectedCategory(String category) {
    final skills = categorySkillsMap[category] ?? [];
    emit(AddServiceFormState(
      selectedCategory: category,
      skillOptions: skills,
      selectedSkill: null,
    ));
  }

  void selectSkill(String skill) {
    final current = state as AddServiceFormState;
    emit(current.copyWith(selectedSkill: skill));
  }
}
