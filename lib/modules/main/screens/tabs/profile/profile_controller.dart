import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/loading_keys.dart';
import 'package:simfonia_hcis/common/controllers/auth_global_controller.dart';
import 'package:simfonia_hcis/common/queries/auth_query.dart';
import 'package:simfonia_hcis/common/queries/profile_query.dart';
import 'package:simfonia_hcis/common/utils/graphql_helpers.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/widgets/profile_photo_bottom_sheet.dart';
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
    final photo = (fetch['profilePhotoFile'] ?? {})['pathUrl'];
    final String? email = employee['pegawaiEmail'];
    final name = employee['pegawaiNama'];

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

      final fetch = await graphql.run(
        ProfileQuery.updateProfilePic,
        loadingKey: LoadingKeys.global,
        isMutate: true,
        showQuery: true,
        variables: {'file': imgFile},
      );

      if (fetch == null) return;

      final photo = (fetch['profilePhotoFile'] ?? {})['pathUrl'];
      final employee = fetch['pegawai'] ?? {};
      final name = employee['pegawaiNama'];
      final email = employee['pegawaiEmail'];

      authC.updateProfile(
        email: email,
        name: name,
        photo: photo,
      );
    }
  }
}
