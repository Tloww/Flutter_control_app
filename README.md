# Flutter_control_app


##  Project Description
This project is a **Flutter-based robotic arm controller** that connects to a **PHP + MySQL** backend and communicates with an **ESP32** board over **Wi-Fi**.  
The app allows users to move servo motors, save positions, and send commands wirelessly.


##  Project Idea
The main idea is to create a wireless robotic arm controller using **Flutter**, **Wi-Fi**, and **ESP32**.  
The system provides:
- 4 sliders to control the servo angles.
- Buttons to **Save**, **Reset**, and **Send** angles.
- A database (`controlpositions`) to store all saved positions.
- A clean interface that shows all stored angles with their IDs.

##  System Components
### 1. **Flutter App (Frontend)**
- Built using three Dart files:
  - `main.dart`
  - `welcome_screen.dart`
  - `wifi_control.dart`
- Connects to the backend using the **HTTP** package.
- Displays a control panel UI with servo sliders.
- 
### 2. **Backend (PHP + MySQL)**
- `save_position.php`: Stores servo positions in the database.
- `get_positions.php`: Fetches all saved servo angles.
- `Angles.php`: Sends selected angles to the ESP32 board.


### 3. **Database**
- Name: `controlpositions`
- Columns: `id`, `servo1`, `servo2`, `servo3`, `servo4 `
![](https://github.com/Tloww/Flutter_control_app/blob/main/Screenshot%202025-11-06%20024209.png)




##  Configuration and Permissions
###  Dependencies
We added this dependency to `pubspec.yaml`:
```yaml
dependencies:
  flutter:
    sdk: flutter

  http: ^1.2.1
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter

  flutter_lints: ^3.0.0

```


##  User Interface
The app consists of two main screens:

- **Welcome Screen**  
## Screenshots

![](https://github.com/Tloww/Flutter_control_app/blob/main/Screenshot%202025-11-06%20020655.png)

- **Wi-Fi Control Panel**  

![](https://github.com/Tloww/Flutter_control_app/blob/main/Screenshot%202025-11-06%20020706.png)
![](https://github.com/Tloww/Flutter_control_app/blob/main/Screenshot%202025-11-06%20015922.png)

---

##  Workflow Summary
1. The user adjusts the servo angles using the sliders.  
2. The user can **Save** these values, which are stored in the MySQL database via a PHP API.  
3. The saved positions are displayed below, each with an individual **Send** button.  
4. When **Send** is pressed, the selected servo angles are sent through the backend to the ESP32.  
5. The ESP32 interprets the received angles and moves the servos accordingly.






