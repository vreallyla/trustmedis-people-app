import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ButtomSheetOpts<T> extends HookWidget {
  const ButtomSheetOpts({
    super.key,
    required this.title,
    this.placeholder,
    required this.onSubmited,
    required this.onFilter,
    required this.onRow,
    required this.onSelected,
    this.isMultiple = false,
    this.canEmpty = false,
    this.height = 360.0,
    this.btnText = 'Pilih',
    required this.dataDummyLoading,
  });

  final String title;
  final String? placeholder;
  final void Function(List<T>) onSubmited;
  final Widget Function(T rowData, List<T> dataSelected) onRow;
  final List<T> Function(
          T rowData, List<T> dataSelected, bool isMultiple, bool canEmpty)
      onSelected;
  final Future<List<T>> Function(String q, int page) onFilter;
  final bool isMultiple;
  final bool canEmpty;
  final double height;
  final String btnText;
  final List<T> dataDummyLoading;

  @override
  Widget build(BuildContext context) {
    final data = useState<List<T>>([]);

    final search = useTextEditingController();
    useListenable(search); // listen perubahan pada controller
    final selected = useState<List<T>>([]);
    final isLoading = useState<bool>(true);
    final page = useState<int>(1);

    Future<void> onLoad(
        {RefreshController? refreshController,
        RefreshController? nextController}) async {
      if (refreshController == null && nextController == null) {
        isLoading.value = true;
      }

      try {
        data.value = await onFilter(search.value.text, page.value);
        if (refreshController != null) {
          refreshController.refreshCompleted();
        }
        if (nextController != null) {
          nextController.loadComplete();
        }
      } catch (_) {
        data.value = [];
        if (refreshController != null) {
          refreshController.refreshFailed();
        }
        if (nextController != null) {
          nextController.loadFailed();
        }
      } finally {
        if (refreshController == null && nextController == null) {
          isLoading.value = false;
        }
      }
    }

    useEffect(() {
      final timer = Timer(Duration(milliseconds: 500), () {
        page.value = 1;
        onLoad();
      });

      return () {
        timer.cancel(); // clearTimeout
      };
    }, [search.value.text]);

    void onSubmit() {
      if (selected.value.isEmpty && !canEmpty) return;
      onSubmited(selected.value);
    }

    return ButtomSheetCavas(
      title: title,
      height: height < Get.height ? height : Get.height,
      withoutScroll: true,
      child: Column(
        children: [
          // START: COUNT DAYS
          InputText(
            name: 'search_opts',
            isSmall: true,
            controller: search,
            onChanged: (v) {
              search.text = v;
            },
            hideLabel: true,
            label: 'Search Opts',
            placeholder: placeholder ?? 'Cari Data',
            prefixIcon: IconifyIcon(
              icon: 'tabler:search',
              color: MColors.grey.l5,
            ),
            textInputAction: TextInputAction.next,
            withoutEnterSpace: true,
          ),
          // END: COUNT DAYS

          // START: OPTS
          Expanded(
            child: Skeletonizer(
              enabled: isLoading.value,
              child: isLoading.value
                  ? SingleChildScrollView(
                      child: Column(
                        children:
                            dataDummyLoading.map((e) => onRow(e, [])).toList(),
                      ),
                    )
                  : FetchDataList(
                      data: data.value
                          .map(
                            (e) => InkWell(
                              onTap: () {
                                selected.value = onSelected(
                                  e,
                                  data.value,
                                  isMultiple,
                                  canEmpty,
                                );
                              },
                              child: onRow(
                                e,
                                selected.value,
                              ),
                            ),
                          )
                          .toList(),
                      noData: CardNoDataModel(
                        title: "Tidak Ada $title",
                        imageAsset: Assets.infoNoDataForgotAttend,
                        subtitle:
                            'Tidak ada data tersedia silakan muat ulang atau cari kata kunci lain.',
                        btnText: 'Muat Ulang',
                        withBtn: true,
                        btnWidth: double.infinity,
                        onClickBtn: () {
                          page.value = 1;
                          onLoad();
                        },
                      ),
                      onLoad:
                          (RefreshController refreshController, int newPage) {
                        page.value = newPage;
                        onLoad(nextController: refreshController);
                      },
                      onRefresh: (RefreshController refreshController) {
                        page.value = 1;
                        onLoad(refreshController: refreshController);
                      },
                    ),
            ),
          ),
          // END: OPTS

          // START: BUTTON CHOOSE
          ButtonPrimary(
            isDisabled:
                isLoading.value || (selected.value.isEmpty && !canEmpty),
            width: double.infinity,
            level: ButtonLevel.md,
            textButton: btnText,
            onPressed: onSubmit,
          ),
          // END: BUTTON CHOOSE
        ],
      ),
    );
  }
}
