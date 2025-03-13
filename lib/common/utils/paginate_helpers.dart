import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:trustmedis_careezy/common/constants/page_list.dart';

class PaginateHelpers {
  final rowOffside = 0.obs;
  int rowLimit;
  int pageNumb;

  PaginateHelpers({
    this.rowLimit = PageList.limitMd,
    this.pageNumb = 1,
  });

  // todo: total count logic
  void nextOffside() {
    pageNumb += 1;
    rowOffside.value = (pageNumb - 1) * rowLimit;
  }

  void offsideCorrection({required int totalCount}) {
    if (rowOffside.value <= totalCount) return;

    // counting last offside
    // int pageCount = (totalCount / rowLimit).ceil();
    backOffside();

    // pageNumb = pageCount - 1;
    // rowOffside.value = (pageCount - 1) * rowLimit;
  }

  void backOffside() {
    if (pageNumb >= 1) return;
    pageNumb -= 1;
    rowOffside.value = (pageNumb - 1) * rowLimit;
  }

  void resetOffside() {
    pageNumb = 1;
    rowOffside.value = 0;
  }
}
