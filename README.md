<p align="center">
  <a href="https://trustmedis.com" target="blank"><img src="https://trustmedis.com/wp-content/uploads/2020/03/Brand-Guideline-trustmedis-1.png.webp" width="200" alt="Trustmedis Logo" /></a>
</p>

# Careezy Mobile Application
## Table of Contents
- [About the Project](#about-the-project)
	- [Introduction](#introduction)
	- [Built with](#built-with)
- [Getting Started](#getting-started)
	- [Prerequisites](#prerequisites)
	- [Installation](#installation)
	- [Build](#build)
- [Configuration](#configuration)
	- [Environment Variables](#environment-variables)
	- [Generated Key](#generated-key)
- [Contributing](#contributing)
	- [Git Workflow](#git-workflow)
	- [Git Conventions](#git-conventions)
- [License](#license)
- [Contact](#contact)

## About the Project

### Introduction
A powerful, extensible Human Resource Infromation System (HRIS) Apps for managing emplyoees, payroll, leave requests, and more. Built using NestJS, PostgreSQL, and GraphQL.

<div align="right"><a href="#careezy-mobile-application">Back to Top</a></div>

### Built with

The apps built with this stack.

* [![Flutter][flutter-shield]][flutter-url]
* [![GraphQL][graphql-shield]][graphql-url]
* [![Firebase][firebase-shield]][firebase-url]
* [![Sentry][sentry-shield]][sentry-url]
* ![Google Play][gplay-shield]

<div align="right"><a href="#careezy-mobile-application">Back to Top</a></div>

## Getting Started
Follow below instruction to setup the apps in your local machine.

### Prerequisites

This is list of prerequisites tech or library need to install if want to run this apps.

* Flutter v3.19.0
	- Follow [this](https://docs.flutter.dev/get-started/install) instruction to setup flutter in your local machine. And find SDK for version 3.19.0 [here](https://docs.flutter.dev/release/archive)
* or FVM
	- Follow [this](https://fvm.app/documentation/getting-started/installation) to setup FVM in your local machine. After install then run this command.
	```bash
	fvm use 3.19.0
	```
* Android Command Line (for Android)
	- You can download command line tools from [here](https://developer.android.com/studio#:~:text=Command%20line%20tools%20only). And register to your machine path.
* Emulator or Real Devices

### Installation

Below is step to setup the apps.

1. Clone the repo
	```sh
	$ git clone https://gitlab.trustmedis.com/trustmedis/trustmedis-people-app
	$ cd trustmedis-people-app
	```

2. Setup the `.env`. Create `.env` file from `.env.example` adjust the value with what you need. Reach out the contact below for specific environment.

3. Clean the flutter build (optional). Only run this when build is caching.
	```sh
	flutter clean
	```

4. Install dependencies.
	```sh
	flutter pub get
	```

5. Clear gradle cache (optional). Only run this when gradle cache need to clean.
	```sh
	cd android && ./gradlew clean && ..
	```

6. Run the application.
	```sh
	flutter run
	```

NB: If you use FVM, you can add fvm before run flutter script. (e.g. `fvm flutter pub get`)

### Build
For build the application is done use pipeline. But in case need to build manual you can follow this script.

1. Build debug version.
	```sh
	flutter build apk --debug
	```

2. Build release version.
	```sh
	flutter build apk
	```

3. Build app bundle version.
	```sh
	flutter build appbundle
	```

NB: All the build version can be found inside `build/app/outputs` directories.

## Configuration

In this section is explain all configuration needed to run the apps, from environment variables to generated key.

### Environment Variables

This is the list of available environment variables.

|	Key	| Description | Default | Required |
|-----|-------------|---------|----------|
| APP_NAME | App of the project, it is need to help gitlab pipeline to identified when upload in google drive. | Careezy | X |
| SHARED_DRIVE_ID | ID of drive folder directories in google drive for upload in mobile pipeline | 0AG-TJ_GhMEvFUk9PVA | X |
| GDRIVE_API_KEYSTORE | Google drive api keystore encoded in base64 format, for upload in mobile pipeline | | X |
| ANDROID_KEYSTORE | Android keystore encoded in base64 format, for build in gitlab pipeline | | X |
| KEY_PROPERTIES | Key properties encoded in base64 format, for build in gitlab pipeline | | X |
| BASE_API_URL | Base API Url | | V |

### Generated Key

This is required generated key not included in this repo because sensitive data. You can approach from [Contact](#contact) below to ask for the generated key.

| File | Description | Directory |
| ---- | ----------- | --------- |
| careezy-keystore.jks | Keystore file for android | android/app/ |
| key.properties | properties file for android | android/
| gdrive_key.json | google drive json key API | root project |

## Contributing

### Git Workflow

![git worklow](markdown/files/git_workflow.png)
Workflow based on Phoenix workflow. You can check in [this](https://docs.google.com/document/d/1HOkVq3NuJcd5nTILgI9mVuLSk7m3OlJwNlKKXGJSBqk/edit?tab=t.0#heading=h.pkl855fj3onu) document for the detail.

1. **Fork the Repository**:
   Fork the repository on GitLab.

2. **Branch Naming Convention**:
   Create a new branch for your feature or bugfix following this naming convention:

   `{type}/{task-code}-{task-subject}` (e.g., `feat/14021-update_table_master_users`).

   | Type   | Description                                                                  |
   | ------ | ---------------------------------------------------------------------------- |
   | feat   | Create feat branch when you do the new feature                               |
   | fix    | Create fix branch when any fixing bug that not urgent                        |
   | hotfix | Create hotfix branch when any fixing bug that urgent and need to deploy soon |

   **Example**:

   ```sh
   git fetch -a && git checkout $(git describe --tags \"$(git rev-list --tags --max-count=1)\") && git switch -c feat/14210-update_profile_page
   ```

3. **Commit Changes**:

   - Use clear, concise messages that describe the change.
   - Separate commit for changelog and changes files.
   - Use this format for commit. `{type}: {message}`

     | Type  | Description                                                            |
     | ----- | ---------------------------------------------------------------------- |
     | docs  | Commit type for update changelog, readme or any documentation files.   |
     | feat  | Commit type that adds a new feature                                    |
     | fix   | Commit type that fixes a bug from existing feature                     |
     | build | Commit type that contain change of build tool, ci pipeline, dockerfile |
     | chore | Miscellaneous commits e.g. modifying .gitignore                        |

   - Example:
     - `feat: Add validation for employee email`

4. **Merge Requests**:

   - Ensure all changes are made in feature branches.
   - Create a merge request (MR) from your feature branch to the `main` branch.
   - Fill label and milestone.
   - Add a detail description of the changes (just make it same as changelog).
   - Merge you're MR without delete the source branch, and make sure to squash the merge.
   - After QA testing phase, and got QA Passed status. You can create another merge request into `smoketest` branch.
   - Make sure to squash and delete source branch for MR into `smoketest`

5. **Code Reviews**:
   - Code reviews are optional for now. Due to lack of resource. Please be kind to your code and careful.

### Git Conventions

- All merge request must be merged into the `main` branch before they can be deployed to the `smoketest` environment.
- Only the project lead can merge into the `smoketest` branch after status of the ticket become QA passed.
- Release into `release` branch will do after published mobile apps by the lead tech.
- Except for the hotfix. Need to release ASAP. Max 3 hours from analysis of bug reports.



## License

This project is licensed under the MIT License. See the [LICENSE](https://gitlab.trustmedis.com/trustmedis/trustmedis-people-app/-/blob/main/LICENSE?ref_type=heads) file for details.

## Contact

If you have any questions or suggestions, feel free to reach out to:

| Name        | Email                                             | Discord                      |
| ----------- | ------------------------------------------------- | -------------------------------------- |
| Fahmi Rizky | [fahmirizky@ts.co.id](mailto:fahmirizky@ts.co.id) | `vreallyla` |
| Muhammad Rifqi | [m.rifqi@rnd.ts.co.id](mailto:m.rifqi@rnd.ts.co.id) | `_mrifqi__` |


<!-- MARKDOWN LINKS & IMAGES -->
[flutter-shield]: https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white
[flutter-url]: https://flutter.dev/
[graphql-shield]: https://img.shields.io/badge/GraphQl-E10098?style=for-the-badge&logo=graphql&logoColor=white
[graphql-url]: https://graphql.org/
[firebase-shield]: https://img.shields.io/badge/firebase-ffca28?style=for-the-badge&logo=firebase&logoColor=black
[firebase-url]: https://console.firebase.google.com/u/0/project/telemedis-mobile/overview?hl=id
[sentry-shield]: https://img.shields.io/badge/Sentry-black?style=for-the-badge&logo=Sentry&logoColor=#362D59
[sentry-url]: https://trustmedis.sentry.io/
[gplay-shield]: https://img.shields.io/badge/Google_Play-414141?style=for-the-badge&logo=google-play&logoColor=white