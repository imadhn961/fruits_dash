abstract class AddProductState {}

class AddProductStateInitial extends AddProductState {}

class AddProductsLoading extends AddProductState {}

class AddProductsSuccess extends AddProductState {}

class AddProductsFailure extends AddProductState {
  final String errorMessage;
  AddProductsFailure(this.errorMessage);
}
