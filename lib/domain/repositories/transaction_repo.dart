

import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/subscription.dart';
import 'package:degesh/data/models/subscription_package.dart';
import 'package:degesh/data/models/subscription_payment.dart';

abstract class TransactionRepo{
  Future<List<SubscriptionPackage>> getSubscriptionPackages();
  Future<Map<String,dynamic>> getSubscription(String organizationId);
   Future<Organization> subscribe(OrganizationTransaction transaction,Subscription subscription,SubscriptionPackage package,SubscriptionPayment subscriptionPayment);
  Future<Organization> updateSubscription(OrganizationTransaction transaction,Subscription currentSubscription,SubscriptionPackage package,SubscriptionPayment subscriptionPayment);
}