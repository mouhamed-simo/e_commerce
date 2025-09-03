import 'package:e_commerce/view/shipping%20address/model/address.dart';

class AddressRepository {
  List<Address> getAddresses() {
    return const [
      Address(
        id: '1',
        label: 'Home',
        fullAdress: '123 Main Street ,Apt 48 ',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        isDefault: true,
        type: AddressType.home,
      ),
       Address(
        id: '2',
        label: 'Office',
        fullAdress: '234 Bu Street ,Apt 12 ',
        city: 'Morocco',
        state: 'MR',
        zipCode: '40000',

        type: AddressType.office,
      ),
    ];
  }

  Address? getDefaultAddress() {
    return getAddresses().firstWhere((address) => address.isDefault,
    orElse: ()=>getAddresses().first
      
    );
  }
}
