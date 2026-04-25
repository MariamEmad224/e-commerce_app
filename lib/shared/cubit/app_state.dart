part of 'app_cubit.dart';

@immutable
sealed class AppState {}

final class AppInitial extends AppState {}

class GetUserDataLoading extends AppState {}
class GetUserDataSuccessfully extends AppState {}
class GetUserDataError extends AppState {}


class GetHomeDataLoading extends AppState{}
class GetHomeDataSuccessful extends AppState{}
class GetHomeDataError extends AppState{}

class GetCategoriesLoading extends AppState {}
class GetCategoriesSuccessfully extends AppState {}
class GetCategoriesError extends AppState {}

class ChangeProductFavouriteSuccessfully extends AppState {}
class ChangeProductFavouriteError extends AppState{}

class GetFavoriteDataLoading extends AppState{}
class GetFavoriteDataSuccessfuly extends AppState{}
class GetFavoriteDataError extends AppState{}

class GetProductsLoading extends AppState {}
class GetProductsSuccessfully extends AppState {}
class GetProductsError extends AppState {}

class GetProductdetalisloading extends AppState {}
class GetProductdetalisSuccessfully extends AppState {}
class GetProductdetalisError extends AppState {}

class UpdateUserDataLoading extends AppState {}
class UpdateUserDataSuccessfully extends AppState {}
class UpdateUserDataError extends AppState {}

class ChangeLoading extends AppState {}
class ChangeSuccessfully extends AppState {}
class ChangeError extends AppState {}

class SearchDataUpdated extends AppState{}

class AddcartSuccessfuly extends AppState{}
class AddcartError extends AppState{}

class GetCartLoading extends AppState{}
class GetCartSuccsssfuly extends AppState{}
class GetCartError extends AppState{}