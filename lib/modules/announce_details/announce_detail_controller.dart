import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/transactions/notification_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';

class AnnounceDetailController extends GetxController {
  final loading = true.obs;
  final String? id = Get.parameters['id'];

  final gql = GraphQLHelper();
  final dialogC = Get.find<DialogMessageConttroler>();

  final data = {}.obs;

  @override
  void onReady() {
    fetchDetails(withLoading: true);
    super.onReady();
  }

  Future<void> fetchDetails({bool withLoading = false}) async {
    try {
      if (withLoading) loading.value = true;

      final fetch = await gql.run(
        NotificationQuery.announceDetails,
        showError: false,
        showQuery: true,
        variables: {
          'id': id,
        },
      );


      if (fetch == null ||
          fetch['__typename'] != 'Notification' ||
          (fetch['type'] ?? '').toUpperCase() != 'ANNOUNCEMENT') {
        throw Exception('Failed to fetch notification details');
      }

      data.value = fetch['mNotif'] ?? {};

      // Process fetch result if needed
    } catch (e) {
      Get.back();
      dialogC.add(DialogMessageModel(
        message: 'Data tidak ditemukan atau terjadi kesalahan',
        typeMsg: DialogMessageType.error,
      ));
      // Handle error
    } finally {
      if (withLoading) loading.value = false;
    }
  }
}
