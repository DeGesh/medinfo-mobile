
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/subscription.dart';
import 'package:degesh/data/models/subscription_package.dart';
import 'package:degesh/data/models/subscription_payment.dart';
import 'package:degesh/domain/repositories/transaction_repo.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class TransactionRepoImp implements TransactionRepo{
   CollectionReference subscriptionPackageCollection = FirebaseFirestore.instance.collection("subscription_packages");
   CollectionReference subscriptionPaymentCollection = FirebaseFirestore.instance.collection("subscription_payments");
   CollectionReference organizationTransactionCollection = FirebaseFirestore.instance.collection("organization_transactions");
   CollectionReference subscriptionCollection = FirebaseFirestore.instance.collection("subscriptions");
   CollectionReference organizationCollection = FirebaseFirestore.instance.collection("organizations");



  @override
  Future<List<SubscriptionPackage>> getSubscriptionPackages() async{
     try{
      final packageSbapshots = await subscriptionPackageCollection.get();
      final List<SubscriptionPackage> subscriptionPackages = packageSbapshots.docs.map((doc) => SubscriptionPackage.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return subscriptionPackages;
     }catch(e){
      throw Exception(e.toString());
     }
       }


       @override
  Future<Map<String,dynamic>> getSubscription(String organizationId) async{
     try{
        final subscriptionSnapshot = await FirebaseFirestore.instance.collection("subscriptions").where("organization_id",isEqualTo:organizationId).get();
        if(subscriptionSnapshot.size == 0){
          return {"status" : false,"message" : "no subscription"};
        }else{
         final  Subscription subscription = Subscription.fromJson(subscriptionSnapshot.docs[0].data());
         return {"status" : true, "subscription" : subscription};
        }

     }catch(e){
      throw Exception(e.toString());
     }
  }


  @override
  Future<Organization> subscribe(OrganizationTransaction transaction, Subscription subscription, SubscriptionPackage package, SubscriptionPayment subscriptionPayment) async{
     try{
      await organizationTransactionCollection.doc(transaction.id).set(transaction.toJson());
      await subscriptionPaymentCollection.doc(subscriptionPayment.id).set(subscriptionPayment.toJson());
      await subscriptionCollection.doc(subscription.id).set(subscription.toJson());
      await organizationCollection.doc(transaction.organizationId).update({
        "is_package_active" : true,
         "status" : "active"
      });

      final organizationSnapshot = await organizationCollection.doc(transaction.organizationId).get();
      final Organization organization = Organization.fromJson(organizationSnapshot.data() as Map<String,dynamic>);
      return organization;

     }catch(e){
      throw Exception(e.toString());
     }
  }




  @override
  Future<Organization> updateSubscription(OrganizationTransaction transaction, Subscription currentSubscription, SubscriptionPackage package, SubscriptionPayment subscriptionPayment) async{
   try{

     await organizationTransactionCollection.doc(transaction.id).set(transaction.toJson());
     await subscriptionPaymentCollection.doc(subscriptionPayment.id).set(subscriptionPayment.toJson());
      var newExpectedCount = currentSubscription.expectedCount + package.duration;
     var newCurrentCount = currentSubscription.currentCount + package.duration;
     await FirebaseFirestore.instance.collection("subscriptions").doc(currentSubscription.id).update({
           "expected_count" : newExpectedCount,
           "current_count" : newCurrentCount,
           "package_name"  : package.name,
           "package_id" : package.id,
            "status" : "active"
            });
  
      await organizationCollection.doc(transaction.organizationId).update({
        "is_package_active" : true,
         "status" : "active"
      });

      final organizationSnapshot = await organizationCollection.doc(transaction.organizationId).get();
      final Organization organization = Organization.fromJson(organizationSnapshot.data() as Map<String,dynamic>);
      return organization;

   }catch(e){
    throw Exception(e.toString());
   }  }




}