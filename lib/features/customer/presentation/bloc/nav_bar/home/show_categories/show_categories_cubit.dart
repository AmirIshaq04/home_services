import 'package:beatask_flutter/features/customer/data/models/show_categories_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/show_categories_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShowCategoriesCubit extends Cubit<ShowCategoriesState> {
  final ShowCategoriesUsecase _usecase;
  ShowCategoriesCubit(this._usecase) : super(ShowCategoriesInitial());

  Future<void> showCategories() async {
    emit(ShowCategoriesLoading());
    try {
      final result = await _usecase.call();
      result.fold((response) {
        final jsonData = response.data;
        final isSucess = response.data['success'] == true;
        if (response.statusCode == 200 && isSucess) {
          final categoriesModel = ShowCategoriesModel.fromJson(jsonData);
          emit(ShowCategoriesLoaded(categories: categoriesModel.data));
        } else {
          emit(ShowCategoriesFailure(message: "Failed to load categories"));
        }
      }, (err) {
        emit(ShowCategoriesFailure(message: err.message));
      });
    } catch (e) {
      emit(ShowCategoriesFailure(message: e.toString()));
    }
  }
}
