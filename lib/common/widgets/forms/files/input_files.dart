import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:image_picker/image_picker.dart';
import 'package:simfonia_hcis/common/constants/loading_keys.dart';
import 'package:simfonia_hcis/common/queries/upload_query.dart';
import 'package:simfonia_hcis/common/utils/form_helpers.dart';
import 'package:simfonia_hcis/common/utils/graphql_helpers.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_border.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_primary.dart';
import 'package:simfonia_hcis/common/widgets/dialogs/m_dialog_image_zoom.dart';
import 'package:simfonia_hcis/common/widgets/forms/files/input_files_model.dart';
import 'package:simfonia_hcis/common/widgets/forms/files/widgets/file_opt_bottom_sheet.dart';
import 'package:simfonia_hcis/common/widgets/forms/widgets/input_label.dart';
import 'package:simfonia_hcis/common/widgets/forms/widgets/input_message.dart';
import 'package:simfonia_hcis/common/widgets/forms/widgets/input_space.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_side.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:mime/mime.dart';
// ignore: library_prefixes
import "package:http/http.dart" as HttpMultipartFile;
import "package:http_parser/http_parser.dart" show MediaType;

// TODO:: HANDLE PDF, DOC, XLS, PPT
enum InputFileType { required, image, pdf, doc, xls, ppt }

class InputFiles extends StatelessWidget {
  const InputFiles({
    super.key,
    required this.label,
    this.hideLabel = false,
    this.rules = const [InputFileType.image],
    required this.name,
    this.withoutEnterSpace = false,
    this.isMultiple = false,
    required this.formHelpers,
    required this.values,
  });

  final String label;

  final String name;
  final bool? hideLabel;
  final List<InputFileType>? rules;
  final FormHelpers formHelpers;
  final bool? withoutEnterSpace;
  final bool? isMultiple;
  final RxList<InputFilesModel> values;

  @override
  Widget build(BuildContext context) {
    final ImagePicker imgPicker = ImagePicker();

    final graphql = GraphQLHelper();

    void addFile(InputFilesModel row) => values.add(row);

    void removeFile(InputFilesModel row) =>
        values.removeWhere((element) => element.value == row.value);

    void onUpdateValues(ImageSource source) async {
      Get.back();

      final XFile? media = await imgPicker.pickImage(
        source: source,
        maxWidth: 720,
        maxHeight: 480,
        imageQuality: 70,
      );

      if (media == null) return;

      final [setType, ext] = lookupMimeType(media.path)!.split('/');

      final imgFile = await HttpMultipartFile.MultipartFile.fromPath(
        'imageProfil',
        media.path,
        contentType: MediaType(setType, ext),
      );

      final fetch = await graphql.run(
        UploadQuery.upload,
        loadingKey: LoadingKeys.global,
        isMutate: true,
        variables: {
          "input": {'file': imgFile}
        },
      );

      if (fetch == null || fetch['__typename'] != 'FileManagement') {
        return;
      }

      formHelpers.getFileValues(name).value = [
        (InputFilesModel(
          url: fetch['pathUrl'].toString(),
          value: fetch['id'].toString(),
          label: fetch['originalName'] + '.' + fetch['extension'],
        ))
      ];
    }

    void openFileOptBottomSheet() {
      Get.bottomSheet(
        FileOptBottomSheet(onUpdateValues: (source) => onUpdateValues(source)),
        isScrollControlled: true,
      );
    }

    String typeFormat() {
      List<String> formats = [];

      if ((rules ?? []).contains(InputFileType.pdf)) {
        formats.add('PDF');
      }
      if ((rules ?? []).contains(InputFileType.doc)) {
        formats.add('DOC');
      }
      if ((rules ?? []).contains(InputFileType.xls)) {
        formats.add('XLS');
      }
      if ((rules ?? []).contains(InputFileType.ppt)) {
        formats.add('PPT');
      }

      if ((rules ?? []).contains(InputFileType.image) || formats.isEmpty) {
        formats = [...formats, 'PNG', 'JPEG'];
      }

      return formats
          .mapIndexed<String>(
              (i, e) => (i == (formats.length - 1) ? 'atau ' : '') + e)
          .join(',');
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      InputLabel(
        label: label,
        isRequired: (rules ?? []).contains(
          InputFileType.required,
        ),
        hideLabel: hideLabel ?? false,
      ),
      MText(
        text: "Format file menggunakan ${typeFormat()}",
        level: MTextLevel.xs,
        color: MColors.grey.l6,
      ),
      MSpacingSide(
        topLevel: SpacingLevel.l0_5,
        child: Obx(
          () => Skeleton.replace(
            width: values.isNotEmpty ? double.infinity : 150,
            height: values.isNotEmpty ? null : 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...values
                    .map((dt) => MSpacingSide(
                          bottomLevel: SpacingLevel.l0_5,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () => Get.dialog(MDialogImageZoom(
                                  imageUrl: dt.url,
                                )),
                                child: SizedBox(
                                  width: Get.width - 98,
                                  child: MText(
                                    text: dt.label,
                                    level: MTextLevel.sm,
                                    color: MColors.blue.l5,
                                    maxLines: 3,
                                    isElipsis: true,
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () => removeFile(dt),
                                child: IconifyIcon(
                                  icon: 'tabler:circle-x',
                                  size: spacingList[SpacingLevel.l2_5]!,
                                  color: MColors.red.l6,
                                ),
                              ),
                            ],
                          ),
                        ))
                    .toList(),

                // GAP
                if (values.isNotEmpty)
                  const MSpacingGap(level: SpacingLevel.l0_5),

                // BUTTON UNGGAH FILE
                if (values.isEmpty || (values.isNotEmpty && isMultiple == true))
                  ButtonBorder(
                    width: 150,
                    prefixIcon: IconifyIcon(
                      icon: 'tabler:paperclip',
                      size: spacingList[SpacingLevel.l2]! + 2,
                      color: MColors.dark.l6,
                    ),
                    textButton: 'Unggah File',
                    level: ButtonLevel.md,
                    onPressed: openFileOptBottomSheet,
                  ),
              ],
            ),
          ),
        ),
      ),

      // MESSAGE ERROR
      InputMessage(helpers: formHelpers, childrenKey: name),

      // GAP
      InputSpace(withoutEnterSpace: withoutEnterSpace ?? false)
    ]);
  }
}
