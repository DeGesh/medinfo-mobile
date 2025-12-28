import 'package:degesh/data/models/service.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/settings/states/services_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServicesBloc extends Cubit<ServicesStates>{
  final OrganizationRepo organizationRepo;
  ServicesBloc({required this.organizationRepo}) : super(ServicesInitial());
  List<Service> services = [];


  void getServices(String organizationId) async{
    try{
      emit(GettingServices());
      List<Service> servicesData = await organizationRepo.getServices(organizationId);
      services = servicesData;
      emit(GetServicesSuccess(services));
    }catch(e){
      emit(GetServicesError(e.toString()));
    }
  }



    addToService(Service service){
      services.add(service);
      emit(GetServicesSuccess(services));
    }


    updateService(Service service,int index){
      services.removeAt(index);
      services.insert(index, service);
      emit(GetServicesSuccess(services));
    }

    removeService(int index){
      services.removeAt(index);
      emit(GetServicesSuccess(services));
    }



}