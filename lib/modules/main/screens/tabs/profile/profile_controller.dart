import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/profile_query.dart';
import 'package:trustmedis_careezy/common/queries/upload_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/widgets/profile_photo_bottom_sheet.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
// ignore: library_prefixes
import "package:http/http.dart" as HttpMultipartFile;
import "package:http_parser/http_parser.dart" show MediaType;

class ProfileController extends GetxController {
  final double maxWidth = 720;
  final double maxHeight = 480;
  final int quality = 70;

  final ImagePicker imgPicker = ImagePicker();
  final graphql = GraphQLHelper();

  final profilePics = <XFile>[].obs;

  final authC = Get.find<AuthCredentialController>();
  final loadingC = Get.find<LoadingController>();

  Future<void> logout() async {
    Get.back();
    final fetch = await graphql.run(
      AuthQuery.logout,
      loadingKey: LoadingKeys.global,
    );

    if (fetch == null || fetch['__typename'] != 'Success') return;

    authC.removeAuth();
  }

  Future<void> getProfiles() async {
    final fetch = await graphql.run(
      ProfileQuery.details,
    );

    if (fetch == null) return;
    final employee = fetch['pegawai'] ?? {};
    // final photo = (fetch['profilePhotoFile'] ?? {})['pathUrl'];
    final photo = employee?['filePhoto']?['pathUrl'];
    final String? email = fetch['email'];
    final name = employee['pegawaiNama'];

    Logger().info({photo, name, email});

    authC.updateProfile(
      photo: photo,
      name: name,
      email: email,
    );
  }

  void openProfilePhotoBottomSheet() {
    profilePics.value = [];
    Get.bottomSheet(const ProfilePhotoBottomSheet());
  }

  String? getProfilePicMime() {
    return profilePics.isNotEmpty ? lookupMimeType(profilePics[0].path) : null;
  }

  bool isImageLocalPhone(String? filepath) {
    return filepath == null || filepath.startsWith('image/');
  }

  void onUpdateProfilePicture(
    ImageSource source, {
    required BuildContext context,
  }) async {
    Get.back();

    final XFile? media = await imgPicker.pickImage(
      source: source,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      imageQuality: quality,
    );

    if (media != null) {
      profilePics.value = [media];

      final [setType, ext] = getProfilePicMime()!.split('/');

      final imgFile = await HttpMultipartFile.MultipartFile.fromPath(
        'imageProfil',
        media.path,
        contentType: MediaType(setType, ext),
      );

      loadingC.setTrue(LoadingKeys.global);

      final [uploadFetch, userDetailFetch] = await Future.wait([
        graphql.run(
          UploadQuery.upload,
          isMutate: true,
          showQuery: true,
          variables: {
            "input": {'file': imgFile}
          },
        ),
        graphql.run(
          ProfileQuery.details,
        )
      ]);

      if (uploadFetch == null ||
          uploadFetch['__typename'] != 'FileManagement') {
        loadingC.setFalse(LoadingKeys.global);
        return;
      }

      if (userDetailFetch == null || userDetailFetch['__typename'] != 'User') {
        loadingC.setFalse(LoadingKeys.global);
        return;
      }

      final fileId = uploadFetch['id'].toString();
      final employeeId = userDetailFetch['pegawai']?['id'].toString();

      final updateFetch = await graphql.run(
        ProfileQuery.updateSpesificData,
        isMutate: true,
        showQuery: true,
        variables: {
          'input': {
            'id': int.parse(employeeId ?? ''),
            'update': {'filePhotoId': int.parse(fileId.toString())}
          }
        },
      );

      loadingC.setFalse(LoadingKeys.global);

      if (updateFetch == null || updateFetch['__typename'] != 'Employee') {
        loadingC.setFalse(LoadingKeys.global);
        return;
      }

      final photo = (updateFetch['filePhoto'])['pathUrl'];
      final name = updateFetch['pegawaiNama'];
      final email = updateFetch['pegawaiEmail'];

      authC.updateProfile(
        email: email,
        name: name,
        photo: photo,
      );
    }
  }
}
