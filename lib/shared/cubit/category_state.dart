part of 'category_cubit.dart';

@immutable
sealed class CategoryState {}

final class CategoryInitial extends CategoryState {}
class GetCategoriesLoading1 extends CategoryState {}
class GetCategoriesSuccessfully1 extends CategoryState {}
class GetCategoriesError1 extends CategoryState {}
