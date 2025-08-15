import 'dart:io';

class Stadium {
  String name;
  String location;
  int capacity;

  Stadium({required this.name, required this.location, required this.capacity});

  @override
  String toString() {
    return 'Stadium: $name, Location: $location, Capacity: $capacity, ';
  }

  static Stadium inputStadium() {
    print('Enter stadium name:');
    String name = stdin.readLineSync()!;

    print('Enter stadium location:');
    String location = stdin.readLineSync()!;

    print('Enter stadium capacity:');
    String cap=stdin.readLineSync()!;
    int capacity = int.tryParse(cap)! ;

    return Stadium(name: name, location: location, capacity: capacity);
  }
}
