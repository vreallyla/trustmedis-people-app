import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:image_picker/image_picker.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/upload_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_image_zoom.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/widgets/file_opt_bottom_sheet.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_message.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_space.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:mime/mime.dart';
// ignore: library_prefixes
import "package:http/http.dart" as HttpMultipartFile;
import "package:http_parser/http_parser.dart" show MediaType;
import 'package:url_launcher/url_launcher.dart';

// TODO:: HANDLE DOC, XLS, PPT
enum InputFileType { required, image, pdf, doc, xls, ppt }

class InputFiles extends StatefulWidget {
  const InputFiles({
    super.key,
    required this.label,
    this.maxFileSizeMB,
    this.hideLabel = false,
    this.disabled = false,
    this.rules = const [InputFileType.image],
    required this.name,
    this.withoutEnterSpace = false,
    this.isMultiple = false,
    required this.formHelpers,
    required this.values,
  });

  final String label;

  final String name;
  final num? maxFileSizeMB;
  final bool? hideLabel;
  final List<InputFileType>? rules;
  final FormHelpers formHelpers;
  final bool? withoutEnterSpace;
  final bool? isMultiple;
  final bool disabled;
  final RxList<InputFilesModel> values;

  @override
  State<InputFiles> createState() => _InputFilesState();
}

class _InputFilesState extends State<InputFiles> {
  final msg = Get.find<DialogMessageConttroler>();

  void initValidate() {
    Map<ValidateRuleType, dynamic> rules = {};

    if ((widget.rules ?? []).contains(InputFileType.required)) {
      rules = {ValidateRuleType.required: true};
    }

    // init
    widget.formHelpers.initValidate(ValidateRules(
      name: widget.name,
      label: widget.label.toLowerCase(),
      type: ValidateType.file,
      rules: rules,
    ));
  }

  @override
  void initState() {
    initValidate();

    super.initState();
  }

  @override
  void didUpdateWidget(covariant InputFiles oldWidget) {
    if (jsonEncode([
          oldWidget.rules.toString(),
        ]) !=
        jsonEncode([
          widget.rules.toString(),
        ])) {
      initValidate();
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final ImagePicker imgPicker = ImagePicker();

    final graphql = GraphQLHelper();

    void removeFile(InputFilesModel row) =>
        widget.values.removeWhere((element) => element.value == row.value);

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

      widget.formHelpers.getFileValues(widget.name).value = [
        (InputFilesModel(
          url: fetch['pathUrl'].toString(),
          value: fetch['id'].toString(),
          label: fetch['originalName'] + '.' + fetch['extension'],
        ))
      ];
    }

    void onPickFiles() async {
      List<String> formats = [];
      if ((widget.rules ?? []).contains(InputFileType.pdf)) {
        formats.add('pdf');
      }
      if ((widget.rules ?? []).contains(InputFileType.doc)) {
        formats.add('doc');
        formats.add('docx');
      }
      if ((widget.rules ?? []).contains(InputFileType.xls)) {
        formats.add('xls');
        formats.add('xlsx');
      }
      if ((widget.rules ?? []).contains(InputFileType.ppt)) {
        formats.add('ppt');
        formats.add('pptx');
      }

      if ((widget.rules ?? []).contains(InputFileType.image) ||
          formats.isEmpty) {
        formats = [...formats, 'png', 'jpeg', 'jpg'];
      }

      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: formats,
      );

      if (result == null || result.files.isEmpty) {
        return;
      }

      final maxSizeInBytes = (widget.maxFileSizeMB ?? 0) * 1024 * 1024; // 5 MB

      if (!formats.contains(result.files[0].extension!.toLowerCase()) ||
          (widget.maxFileSizeMB != null &&
              maxSizeInBytes < result.files[0].size)) {
        String maxNotice = '';

        Logger().info({maxSizeInBytes, result.files[0].size});

        if (widget.maxFileSizeMB != null) {
          maxNotice = ' dengan max ${widget.maxFileSizeMB}MB';
        }

        msg.add(DialogMessageModel(
          message:
              'Format file yang digunakan adalah ${formats.join(', ').toUpperCase() + maxNotice}',
          title: 'File Tidak Diterima',
          typeMsg: DialogMessageType.error,
          iconSvgPath: Assets.dialogRemove,
        ));
        return;
      }

      // Ambil path file
      String filePath = result.files.single.path!;
      String fileName = result.files.single.name;

      Logger().info({fileName, filePath});

      // Dapatkan MIME type file (misalnya image/jpeg, application/pdf, dll.)
      String mimeType = result.files.single.extension == 'pdf'
          ? 'application/pdf'
          : 'image/jpeg'; // Ganti sesuai kebutuhan

      // Parse file menjadi MultipartFile
      final file = await HttpMultipartFile.MultipartFile.fromPath(
        'file', // Nama parameter yang diterima server
        filePath,
        contentType: MediaType.parse(mimeType), // MIME type
      );

      final fetch = await graphql.run(
        UploadQuery.upload,
        loadingKey: LoadingKeys.global,
        isMutate: true,
        variables: {
          "input": {'file': file}
        },
      );

      if (fetch == null || fetch['__typename'] != 'FileManagement') {
        return;
      }

      widget.formHelpers.getFileValues(widget.name).value = [
        (InputFilesModel(
          url: fetch['pathUrl'].toString(),
          value: fetch['id'].toString(),
          label: fetch['originalName'] + '.' + fetch['extension'],
        ))
      ];
    }

    void openFileOptBottomSheet() {
      if ((widget.rules ?? []).length == 1 &&
          (widget.rules ?? []).contains(InputFileType.image)) {
        Get.bottomSheet(
          FileOptBottomSheet(
              onUpdateValues: (source) => onUpdateValues(source)),
          isScrollControlled: true,
        );
      } else {
        onPickFiles();
      }
    }

    String typeFormat() {
      List<String> formats = [];

      if ((widget.rules ?? []).contains(InputFileType.pdf)) {
        formats.add('PDF');
      }
      if ((widget.rules ?? []).contains(InputFileType.doc)) {
        formats.add('DOC');
      }
      if ((widget.rules ?? []).contains(InputFileType.xls)) {
        formats.add('XLS');
      }
      if ((widget.rules ?? []).contains(InputFileType.ppt)) {
        formats.add('PPT');
      }

      if ((widget.rules ?? []).contains(InputFileType.image) ||
          formats.isEmpty) {
        formats = [...formats, 'PNG', 'JPEG'];
      }

      return formats
          .mapIndexed<String>((i, e) =>
              (i == (formats.length - 1) && formats.length > 1 ? 'atau ' : '') +
              e)
          .join(',');
    }

    void onPreviewFile(String url) async {
      if ((widget.rules ?? []).contains(InputFileType.image) &&
          ((widget.rules ?? []).length == 1 ||
              (widget.rules ?? []).length == 2 &&
                  (widget.rules ?? []).contains(InputFileType.required))) {
        Get.dialog(MDialogImageZoom(
          imageUrl: url,
        ));
      } else if ((widget.rules ?? []).contains(InputFileType.pdf) &&
          ((widget.rules ?? []).length == 1 ||
              (widget.rules ?? []).length == 2 &&
                  (widget.rules ?? []).contains(InputFileType.required))) {
        Uri uri = Uri.parse(
            'https://docs.google.com/gview?embedded=true&zoom=fit&url=${Uri.encodeComponent(url)}');

        await launchUrl(
          uri,
          mode: LaunchMode.inAppBrowserView,
        );
      } else {
        await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        );
      }
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      InputLabel(
        label: widget.label,
        isRequired: (widget.rules ?? []).contains(
          InputFileType.required,
        ),
        hideLabel: widget.hideLabel ?? false,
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
            width: widget.values.isNotEmpty ? double.infinity : 150,
            height: widget.values.isNotEmpty ? null : 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...widget.values
                    .map((dt) => MSpacingSide(
                          bottomLevel: SpacingLevel.l0_5,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () => onPreviewFile(dt.url),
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
                if (widget.values.isNotEmpty)
                  const MSpacingGap(level: SpacingLevel.l0_5),

                // BUTTON UNGGAH FILE
                if (widget.values.isEmpty ||
                    (widget.values.isNotEmpty && widget.isMultiple == true))
                  ButtonBorder(
                    isDisabled: widget.disabled,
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
      InputMessage(helpers: widget.formHelpers, childrenKey: widget.name),

      // GAP
      InputSpace(withoutEnterSpace: widget.withoutEnterSpace ?? false)
    ]);
  }
}
