import 'package:flutter/material.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_no_data2.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';

class FetchDataList extends StatefulWidget {
  const FetchDataList({
    super.key,
    required this.data,
    this.noData,
    this.onLoad,
    this.onRefresh,
    this.enablePullDown = true,
    this.enablePullUp = true,
  });

  final List<Widget> data;
  final CardNoDataModel? noData;

  final void Function(RefreshController refreshController, int page)? onLoad;
  final void Function(
    RefreshController refreshController,
  )? onRefresh;
  final bool enablePullDown;
  final bool enablePullUp;

  @override
  State<FetchDataList> createState() => _FetchDataListState();
}

class _FetchDataListState extends State<FetchDataList> {
  int currPage = 1;

  RefreshController refreshController =
      RefreshController(initialRefresh: false);

  void excOnLoad() {
    widget.onLoad != null
        ? widget.onLoad!(refreshController, currPage)
        : refreshController.loadFailed();

    setState(() {
      currPage += 1;
    });
  }

  void excOnRefresh() {
    widget.onRefresh != null
        ? widget.onRefresh!(
            refreshController,
          )
        : refreshController.loadFailed();

    setState(() {
      currPage = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.data.isEmpty
        ? CardNoData2(
            data: widget.noData ?? CardNoDataModel(),
          )
        : SmartRefresher(
            enablePullDown: widget.enablePullDown,
            enablePullUp: widget.enablePullUp,
            header: const ClassicHeader(
              refreshingText: 'memuat data...',
              releaseText: 'lepas untuk memuat data',
              completeText: 'selesai memuat data',
              failedText: 'gagal memuat data',
              idleText: 'tarik ke bawah untuk memuat data',
            ),
            footer: const ClassicFooter(
              idleText: 'tarik ke atas untuk memuat data',
              loadingText: 'memuat data...',
              noDataText: 'data kosong',
              failedText: 'gagal memuat data',
              canLoadingText: 'lepas untuk memuat data',
            ),
            controller: refreshController,
            onRefresh: excOnRefresh,
            onLoading: excOnLoad,
            child: widget.data.isEmpty
                ? const Text('data empty')
                : ListView.builder(
                    // itemExtent: 90,
                    // shrinkWrap: true,
                    itemBuilder: (c, i) => widget.data[i],
                    itemCount: widget.data.length,
                    shrinkWrap: true,
                  ),
          );
  }
}
