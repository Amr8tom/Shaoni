import 'package:dartz/dartz.dart';
import 'package:shaoni/core/error/failure.dart';
import 'package:shaoni/core/utils/usecases/base_usecase.dart';

import '../entities/needs_attention.dart';
import '../repositories/home_repositories.dart';

class GetNeedsAttentionUseCase extends UseCase<NeedsAttention, NoParams> {
  final HomeRepositories _repository;

  GetNeedsAttentionUseCase(this._repository);

  @override
  Future<Either<Failure, NeedsAttention>> call({required NoParams params}) {
    return _repository.getNeedsAttention();
  }
}
