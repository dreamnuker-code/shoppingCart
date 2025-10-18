import 'dart:io';

void main() {
  List<Map<dynamic, dynamic>> cart = [];
  while (true) {
    switch(menu()) {
      case 1: addItem(cart); break;
      case 2: 
        removeItem(cart);
        break;
      case 3: print(cart); break;
      case 4: print("Goodbye!"); exit(0);
      default: print("Wrong choice!"); break;
    }
  }
}

int menu() {
  Process.runSync("cls", [], runInShell: true);
  print("[1] Add item");
  print("[2] Remove item");
  print("[3] View cart");
  print("[4] Exit application");

  int choice = int.parse(stdin.readLineSync() ?? '');
  return choice;
}

void addItem(cart) {
  Process.runSync("cls", [], runInShell: true);
  stdout.write("What item do you want to add? >> ");
  String item = stdin.readLineSync() ?? '';
  stdout.write("How much items do you want to add? >> ");
  int? value = int.tryParse(stdin.readLineSync() ?? '');

  if (value == null) {
    print("Item couldn't be added.");
    return;
  }
  else {
    print("Item ${item} was added successfully.");
    cart.add({"Item": item, "Amount": value});
    sleep(Duration(seconds: 2));
  }
}

void removeItem(cart) {
  Process.runSync("cls", [], runInShell: true);
  if (cart.isEmpty) {
    print("Your cart is empty.");
    sleep(Duration(seconds: 2));
    return;
  }

  stdout.write("What item do you want to remove? >> ");
  String item = stdin.readLineSync() ?? '';
  bool exists = false;
  int indexItem = 0;

  for (var i = 0; i < cart.length; i++) {
    if (item == cart[i]["Item"]) {
      indexItem = i;
      exists = true;
      break;
    }
    else {
      exists = false;
    }
  }

  if (exists == true) {
    stdout.write("How much items do you want to remove? >> ");
    int value = int.parse(stdin.readLineSync() ?? '');
    if (value < cart[indexItem]["Amount"]) {
      cart[indexItem]["Amount"] -= value;
      print("${value} of ${cart[indexItem]["Item"]} were successfully removed.");
      sleep(Duration(seconds: 2));
    }
    else if (value >= cart[indexItem]["Amount"]) {
      stdout.write("Do you want to perhaps remove whole item ${cart[indexItem]}? [Y/N]>> ");
      String choice = stdin.readLineSync() ?? '';
      switch(choice) {
        case "Y":
          cart.removeAt(indexItem);
          print("This item was successfully removed.");
          sleep(Duration(seconds: 2));
          break;
        case "N":
          sleep(Duration(seconds: 2));
          print("Removing procedure cancelled.");
      }
    }
  }
  else {
    print("Item doesn't exist.");
    sleep(Duration(seconds: 2));
  }
}