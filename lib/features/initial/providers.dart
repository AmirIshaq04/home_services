import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_cubit.dart';
import 'package:beatask_flutter/injection_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<BlocProvider> getAllProviders() {
  return [
    BlocProvider<AuthCubit>(create: (_) => sl()),
    BlocProvider<AccountTypeCubit>(create: (_) => sl()),
     BlocProvider<UploadDocumentsCubit>(create: (_) => sl()),
  ];
}
