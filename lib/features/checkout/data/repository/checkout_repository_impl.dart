import 'package:clot/features/checkout/domain/entities/checkout_entity.dart';
import 'package:clot/features/checkout/data/models/checkout_model.dart';
import 'package:clot/features/checkout/domain/repository/checkout_repository.dart';
import 'package:clot/features/checkout/data/source/checkout_remote_data_source.dart';

class CheckoutRepositoryImpl implements CheckoutRepository {
  final CheckoutRemoteDataSource remoteSource;

  CheckoutRepositoryImpl({required this.remoteSource});

  @override
  Future<void> placeOrder(CheckoutEntity order) async {
    final model = CheckoutModel(
      id: order.id,
      userId: order.userId,
      orders: order.orders,
      address: order.address,
      payment: order.payment,
      delivery: order.delivery,
      total: order.total,
      createdAt: order.createdAt,
      status: order.status,
    );
    await remoteSource.placeOrder(model);
  }

  @override
  Future<List<CheckoutEntity>> getOrderHistory(String userId) async {
    final list = await remoteSource.getOrderHistory(userId);
    return list;
  }
}
