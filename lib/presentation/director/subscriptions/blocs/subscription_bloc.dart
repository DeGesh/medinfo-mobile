import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/subscription.dart';
import 'package:degesh/data/models/subscription_package.dart';
import 'package:degesh/data/models/subscription_payment.dart';
import 'package:degesh/domain/repositories/transaction_repo.dart';
import 'package:degesh/presentation/director/subscriptions/states/subscription_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionBloc extends Cubit<SubscriptionStates>{
  final TransactionRepo transactionRepo;
  SubscriptionBloc({required this.transactionRepo}) : super(SubscriptionInitial());



  void getSubscriptionPackages() async{
    try{
      emit(GettingSubscriptionPackages());
      List<SubscriptionPackage> subscriptionPackages = await transactionRepo.getSubscriptionPackages();
      emit(GetSubscriptionPackagesSuccess(subscriptionPackages));
    }catch(e){
      emit(GetSubscriptionPackagesError(e.toString()));
    }
  }


  void subscriptionPayment(Organization organization,Subscription subscription,OrganizationTransaction transaction,SubscriptionPayment payment,SubscriptionPackage package) async{
   try{
    emit(ProcessingPayment());
    Map<String,dynamic> responseData = await transactionRepo.getSubscription(organization.id);
    if(responseData["status"] == true){
     Subscription currentSubscription = responseData["subscription"];
     Organization paymentResponse = await transactionRepo.updateSubscription(transaction, currentSubscription, package,payment);
     emit(ProcessPaymentSuccess(paymentResponse));
    }else{
      Organization paymentResponse = await transactionRepo.subscribe(transaction, subscription, package,payment);
       emit(ProcessPaymentSuccess(paymentResponse));
    }
   }catch(e){
    emit(ProcessPaymentError(e.toString()));
   }
  }





}