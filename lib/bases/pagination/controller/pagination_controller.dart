
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../model/main_req_entity.dart';
import '../model/pagination_api_model.dart';
import '../pagination-handler/pull_to_refresh_handler.dart';
import '../state/pagination_bloc_state.dart';
import '../use-case/main_paginate_list_use_case.dart';

class PaginationController<PaginateApiUseCase extends MainPaginateListUseCase,
Entity> extends Cubit<PaginationBlocState> {
  PaginateApiUseCase? useCase;

  PaginationApiModel pagination = PaginationApiModel( );
  List<Entity> items = [];

  late RefreshController? _refreshController;

  PaginationController(this.useCase, {this.refreshControllerr})
      : super(PaginationBlocInitial()) {
    if (useCase != null) {
      _init();
    }
  }

  RefreshController? get refreshController => _refreshController;

  RefreshController? refreshControllerr;

  PullToRefreshHandler? _handler;

  final ScrollController scrollController = ScrollController();

  make(PaginateApiUseCase apiUseCase) {
    useCase = apiUseCase;
    _init();
  }

  startInitData() {
    _restData();
    onRefreshData();
  }

  void _init() {
    _handler = PullToRefreshHandler();
    _refreshController = refreshControllerr ?? _handler?.refreshController;



  }

  static PaginationController<PaginateApiUseCase, Entity>
  get<PaginateApiUseCase extends MainPaginateListUseCase, Entity>(
      context) =>
      BlocProvider.of<PaginationController<PaginateApiUseCase, Entity>>(
          context);
  @override
  Future<void> close() {
    _handler?.dispose();
    scrollController.dispose();
    return super.close();
  }

  bool get canRefresh => pagination.hasPrevious == true;

  bool get canFetchMore => pagination.hasNext == true;

  _restData() {
    _handler!.refreshController!.headerMode!.value = RefreshStatus.idle;
    _handler!.refreshController!.footerMode!.value = LoadStatus.idle;
    pagination.currentPage = 1;
    pagination.hasPrevious = false;
    items.clear();
  }

  moveScrollToMaxScrollExtent() {
    scrollController.animateTo(
      scrollController.position.maxScrollExtent + 300,
      duration: const Duration(milliseconds: 80),
      curve: Curves.bounceIn,
    );
  }

  void get restData => _restData();

  emitNewItemAdded(List<Entity> entities) {
    items = entities;
    emit(PaginationLoaded<Entity>(items));
  }

  onRefreshData({Function()? onLoadSucses}) async {
    emit(
      PaginationLoading(),
    );

    _restData();
    await _handelRes(
      onSusses: () {
        _handler?.refreshCompleted();
        emit(
          PaginationLoaded<Entity>(items),
        );
      },
      onError: (error) {
        _handler?.refreshFailed();

        // emit(PaginationError(
        //     error ?? AppGlobalConstants.notFoundDataDefaultMsg));
        emit(
          PaginationError(
            "$error",
            // "notFoundData",
          ),
        );
      },
      onNoMoreData: () {
        _handler?.loadNoData();
        emit(
          PaginationLoaded(items),
        );
      },
      onEmptyResList: () {
        print('No Data LL-------');
        emit( PaginationNoDataFoundState());
        // emit( PaginationEmptyPageState());


      },
    );
  }
  // }
  loadMore() async {
    print('Check canFetchMore $canFetchMore');
    print('pagination.hasNext  ${pagination.hasNext} ,');
    print('pagination.currentPage  ${pagination.currentPage} ,');
    print('pagination.pages  ${pagination.pages} ,');
    print('Total Items Before Load: ${items.length}');

    if (!canFetchMore) {
      print('🚨 No More Data to Fetch! Emitting PaginationNoMoreData 🚨');
      _handler?.loadNoData();
      // emit(PaginationNoMoreData(items));
      return;
    }

    print('📌 Fetching Next Page: ${pagination.currentPage! + 1}');
    pagination.currentPage = pagination.currentPage! + 1;

    await _handelRes(
      onSusses: () {
        print('✅ Fetch Success: Appending Data');
        _handler?.loadComplete();
        print('Total Items After Load: ${items.length}');
        emit(
          PaginationLoaded<Entity>(items),

        );
      },
      onError: (error) {
        print('❌ Error in Pagination: $error');
        _handler?.loadFailed();
        emit(const PaginationError("no data found"));
      },
      onNoMoreData: () {
        print('⚠️ No More Data Detected');
        if (_handler != null) {
          _handler!.loadNoData();
        } else {
          print('⚠️ Handler is null');
        }
      },
      onEmptyResList: () {
        print('🚨 Empty List Response - Keeping Current Data 🚨');
        print('Items Before Empty Response: ${items.length}');
        print('Pagination State Before: $state');
        // Don't emit PaginationNoMoreData here - keep existing data
      },
    );

    print('Final Total Items: ${items.length}');
  }

  _handelRes<T>({
    Function()? onSusses,
    Function(String? error)? onError,
    Function()? onNoMoreData,
    Function()? onEmptyResList,
  }) async {
    try {
      print('PaginationError #::::::::::: 1 ${useCase?.req!.reqPage}');
      print('PaginationError #::::::::::: 1 ${pagination.currentPage}');
      // final res = await useCase!.invoke(parm: useCase!.setPage(useCase!.req!.reqPage!));
      final res = await useCase!.invoke(parm: useCase!.setPage(pagination.currentPage!));

       res.when(
        success: (data) {
          print('DDD #${data.$1.currentPage} ,  ${data.$1.total}');

          pagination = data.$1;
          // final PaginationApiModel pagination = data.$1;
          final List resList = data.$2;

          if (resList.isEmpty) {
            onEmptyResList?.call();
          } else {
            _handelSucsesCase(
              pagination,
              resList as List<Entity>, // Ensure Entity is the correct type
              onNoMoreData: () => onNoMoreData?.call(),
              onSusses: () => onSusses?.call(),
              onEmptyResList: () => onEmptyResList?.call(),
            );
            onSusses?.call();
          }
        }, initial: () {  },
         error: (String? message, List<String>? errorList) {

          onError?.call(message);

         },
      );

    } on DioException catch (e) {
      onError?.call(e.toString());
      rethrow;
    } catch (e) {
      print('PaginationError ::::::::::: $e');
      log(
        e.toString(),
        name: "PaginationError",
        stackTrace: StackTrace.current,
      );
      onError?.call(e.toString());
    }
  }

  _handelSucsesCase(
      PaginationApiModel ?pagination,
      List<Entity> resList, {
        Function()? onNoMoreData,
        Function()? onSusses,
        Function()? onEmptyResList,
      }) {
    if (resList.isEmpty) {
      onEmptyResList?.call();
      return;
    }

    if (items.isNotEmpty) {
      items = items + resList;
    } else {
      items = resList;
    }

    if (!pagination!.hasNext!) {
      onNoMoreData?.call();
      return;
    }
    onSusses?.call();
  }
  void get showEmptyScreen => _showEmptyScreen();
  _showEmptyScreen() {
    emit(
      PaginationBlocInitial(),
      // status: RxStatus.success(),
    );
  }

  void get showLoadingScreen => _showLoadingScreen();
  _showLoadingScreen() {
    emit(
      PaginationLoading(),
    );
  }

  void changeRequest<P extends MainPaginateRequestEntity>(P request) {
    useCase!.req = request;
    onRefreshData();
  }
}
