# HRIS Mobile Application for PT Nusantara Medika Utama (NMU)

## Introduction

This project is a Human Resource Information System (HRIS) mobile application developed for PT Nusantara Medika Utama (NMU). NMU is a healthcare company that provides a wide range of medical services and facilities. The HRIS mobile application is designed to streamline and automate various HR processes, making it easier for employees and HR personnel to manage tasks such as attendance, leave requests, payroll, and employee records. The application aims to enhance efficiency and improve the overall HR management experience for NMU.

## Features

The HRIS mobile application includes the following features:

- **Attendance**: Allows employees to clock in and out, track their working hours, and view attendance records.
- **Overtime**: Enables employees to request and log overtime hours, and allows HR to approve or reject these requests.
- **Dispensation**: Provides a way for employees to request special permissions or dispensations for various needs.
- **Leave Requests**: Allows employees to apply for leave, view their leave balance, and track the status of their leave requests.
- **Shift Swapping**: Facilitates employees to request shift swaps with their colleagues and get approval from HR.
- **Business Trips**: Enables employees to log and manage their business trips, including travel details and expenses.
- **Others**: Includes additional HR-related functionalities to support various administrative tasks and improve overall HR management.

## Installation

To get started with this HRIS mobile application, follow these steps:

1. **Prerequisites**:

   - Ensure you have Flutter version `3.19.0` installed. You can download it from the [official Flutter website](https://flutter.dev/docs/get-started/install).
   - Ensure you have Dart version `3.3.0` installed. Dart is included with Flutter, but you can also download it separately from the [official Dart website](https://dart.dev/get-dart).

2. **Clone the Repository**:
   Clone the project repository to your local machine using the following command:

   ```sh
   git clone https://gitlab.com/your-username/your-project.git
   cd your-project
   ```

3. **Clean Generated Files**: Run the following command to clean any previously generated files:

```sh
flutter pub run build_runner clean
```

4. **Generate GraphQL Models**: Run the following command to generate the GraphQL models:

```sh
dart run build_runner build
```

5. **Run the Application**: Finally, start the Flutter application using the following command:

```sh
flutter run
```

## Usage

To use the HRIS mobile application, follow these steps:

1. **Running the Application**:
   Start the Flutter application using the following command:
   ```sh
   flutter run
   ```
2. **Accessing Features**: Once the application is running, you can access various HR features such as attendance, overtime, leave requests, shift swapping, and more through the app's user interface.

## Scripts

The project includes several scripts to help with development and maintenance:

| Parameter                                                         | Description                                                                               |
| :---------------------------------------------------------------- | :---------------------------------------------------------------------------------------- |
| `npm install`                                                     | [deprecated] Installs the required npm dependencies.                                      |
| `npm run gen:schema`                                              | [deprecated] Generates GraphQL schema from the `/graphql` endpoint (using the NodeJS way) |
| `flutter pub run lib/download_schema.dart`                        | Generates GraphQL schema from the `/graphql` endpoint (using the Flutter way)             |
| `flutter pub run build_runner clean`                              | Cleans any previously generated of GraphQL files.                                         |
| `flutter pub run build_runner build --delete-conflicting-outputs` | Generates GraphQL models from the GraphQL schema files.                                   |

## Contributing

If you would like to contribute to this project, please follow these steps:

1. **Fork the Repository**:
   Fork the repository on GitLab.

2. **Create a New Branch**:
   Create a new branch for your feature or bugfix following this naming convention:

   ```
   <type>/hris-<task-code>_<task-name>
   ```

   - **type**: The type of change. Examples include:
     - `feat`: New feature
     - `fix`: Bug fix
     - `chore`: Maintenance or chore tasks
     - `docs`: Documentation changes
     - `style`: Code style changes (formatting, missing semi-colons, etc.)
     - `ref`: Code refactoring
     - `test`: Adding or updating tests
   - **hris-<task-code>**: The task code from the task plane (e.g., `hris-401`).
   - **<task-name>**: A brief description of the task (e.g., `add-login-feature`).

   **Example**:

   ```sh
   git checkout -b feat/hris-401_add-login-feature
   ```

## License

This project is licensed under the MIT License. See the [LICENSE](https://gitlab.trustmedis.com/trustmedis/engineering/cloud-hospital/hris-mobile/-/blob/develop/LICENSE?ref_type=heads) file for details.

## Contact

If you have any questions or suggestions, feel free to reach out to:

| Name        | Email                                             | GitLab Repository                      |
| ----------- | ------------------------------------------------- | -------------------------------------- |
| Fahmi Rizky | [fahmirizky@ts.co.id](mailto:fahmirizky@ts.co.id) | [fm](https://gitlab.trustmedis.com/fm) |
