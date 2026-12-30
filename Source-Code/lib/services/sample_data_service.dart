import '../models/appointment_item.dart';
import '../models/child_profile.dart';
import '../models/resource_item.dart';
import '../models/routine_item.dart';

abstract final class SampleDataService {
  static const ChildProfile childProfile = ChildProfile(
    name: 'Maya Patel',
    age: 7,
    careFocus: 'Speech & Sensory Support',
    communicationStyle: 'Visual cards & short spoken phrases',
    caregiverName: 'Priya Patel',
    emergencyContact: '+1 (555) 234-8910',
    notes: 'Prefers quiet transitions and a 5-minute countdown before leaving home.',
  );

  static List<RoutineItem> initialRoutines() => const [
        RoutineItem(
          id: 'r1',
          title: 'Morning visual schedule check',
          category: 'Morning',
          timeLabel: '7:30 AM',
          isCompleted: true,
        ),
        RoutineItem(
          id: 'r2',
          title: 'Speech practice with picture cards',
          category: 'Therapy',
          timeLabel: '9:00 AM',
          isCompleted: true,
        ),
        RoutineItem(
          id: 'r3',
          title: 'Sensory break & stretching',
          category: 'Sensory',
          timeLabel: '11:30 AM',
        ),
        RoutineItem(
          id: 'r4',
          title: 'Occupational therapy hand exercises',
          category: 'Therapy',
          timeLabel: '3:30 PM',
        ),
        RoutineItem(
          id: 'r5',
          title: 'Calm bedtime reading routine',
          category: 'Evening',
          timeLabel: '7:45 PM',
        ),
      ];

  static List<ResourceItem> initialResources() => const [
        ResourceItem(
          id: 'res1',
          title: 'Building Calm Visual Schedules',
          category: 'Routines',
          summary: 'Step-by-step tips for using simple picture cards to make daily transitions easier.',
          readTime: '4 min read',
          isSaved: true,
        ),
        ResourceItem(
          id: 'res2',
          title: 'Everyday Speech & Play Activities',
          category: 'Speech',
          summary: 'Low-pressure games you can weave into mealtime, bath time, and walks.',
          readTime: '5 min read',
        ),
        ResourceItem(
          id: 'res3',
          title: 'Preparing for Your Child’s IEP Meeting',
          category: 'School',
          summary: 'A practical checklist of questions, goals, and notes to bring with you.',
          readTime: '6 min read',
          isSaved: true,
        ),
        ResourceItem(
          id: 'res4',
          title: 'Quick Reset Ideas for Busy Caregivers',
          category: 'Self-Care',
          summary: 'Small 5-minute pauses to help parents and caregivers recharge each day.',
          readTime: '3 min read',
        ),
      ];

  static List<AppointmentItem> appointments() => const [
        AppointmentItem(
          id: 'a1',
          title: 'Speech Therapy Session',
          specialist: 'Dr. Elena Morales',
          dateLabel: 'Thu, Jan 2',
          timeLabel: '10:00 AM',
          location: 'Community Care Clinic · Room 204',
        ),
        AppointmentItem(
          id: 'a2',
          title: 'Occupational Therapy Check-in',
          specialist: 'Jordan Lee, OTR/L',
          dateLabel: 'Mon, Jan 6',
          timeLabel: '2:15 PM',
          location: 'BrightSteps Center',
        ),
        AppointmentItem(
          id: 'a3',
          title: 'School Support Planning',
          specialist: 'Ms. Hannah Brooks',
          dateLabel: 'Fri, Jan 10',
          timeLabel: '11:00 AM',
          location: 'Video Call',
        ),
      ];
}
