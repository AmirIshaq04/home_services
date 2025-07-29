import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/customer/data/models/create_jobs_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/create_jobs_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/create_jobs/create_jobs_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateJobsCubit extends Cubit<CreateJobsState> {
  final CreateJobsUsecase _usecase;
  CreateJobsCubit(this._usecase) : super(CreateJobsInitial());

  Future<void> createJobs({
    required String categoryId,
    required String description,
  }) async {
    emit(CreateJobsLoading());

    try {
      final savedUserString = StorageService.getValue(StorageKeys.user);

      if (savedUserString == null) {
        throw Exception('No user data found in storage');
      }

      final decodedJson = jsonDecode(savedUserString);

      if (decodedJson is! Map<String, dynamic>) {
        throw Exception('Invalid user data in storage');
      }

      final userModel = UserModel.fromJson(decodedJson);

      if (userModel.user == null || userModel.user?.id == null) {
        throw Exception('User info is incomplete in stored user model');
      }

      final customerId = userModel.user!.id!;
      final model = CreateJobsModel(
        customerId: customerId,
        categoryId: categoryId,
        description: description,
      );

      final result = await _usecase.call(model);

      result.fold(
        (response) {
          final bool isSuccess = response.data['success'] == true;
          kLog("✅ Response success: ${response.statusCode}, ${response.data}");

          if (response.statusCode == 201 && isSuccess) {
            emit(CreateJobsSuccess(
                categoryId: categoryId,
                description: description,
                customerId: customerId));
          } else {
            emit(CreateJobsFailure(
                error: response.message ?? "Job creation failed."));
          }
        },
        (failure) {
          kLog("Job creation failed: ${failure.message}");
          emit(CreateJobsFailure(error: failure.message));
        },
      );
    } catch (e, stack) {
      kLog("Unexpected error in createJobs: $e");
      kLog(stack.toString());
      emit(CreateJobsFailure(error: e.toString()));
    }
  }
}
