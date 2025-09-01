import 'package:get/get.dart';
import 'package:wedding_app/modals/checklist_modal.dart' show Task, Guest;

class ChecklistController extends GetxController {
  // --------Checklist--------
  var tasks = <Task>[
    Task(title: "Venue Booking"),
    Task(title: "Photography"),
    Task(title: "Catering"),
    Task(title: "Mehendi"),
    Task(title: "Sangeet"),
    Task(title: "Honeymoon Booking"),
  ].obs;

  // add
  void addTask(String title) {
    if (title.isNotEmpty) tasks.add(Task(title: title));
  }

  // edit
  void editTask(int index, String newTitle) {
    tasks[index].title = newTitle;
    tasks.refresh();
  }

  // toggle
  void toggleTask(int index) {
    tasks[index].isDone = !tasks[index].isDone;
    tasks.refresh();
  }

  // delete
  void deleteTask(int index) {
    tasks.removeAt(index);
  }

  // Budget
  var totalBudget = 0.0.obs;

  void setBudget(double value) {
    totalBudget.value = value;
  }

  double get venue => totalBudget.value * 0.4;
  double get catering => totalBudget.value * 0.35;
  double get decor => totalBudget.value * 0.25;

  // -------Guest List--------
  var guests = <Guest>[].obs;

  void addGuest(String name) {
    if (name.isNotEmpty) guests.add(Guest(name: name));
  }

  void toggleRSVP(int index) {
    guests[index].isAttending = !guests[index].isAttending;
    guests.refresh();
  }

  // delete
  void deleteGuest(int index) {
    guests.removeAt(index);
  }
}
