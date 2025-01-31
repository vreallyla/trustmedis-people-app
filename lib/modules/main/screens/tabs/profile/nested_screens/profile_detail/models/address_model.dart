class AddressModel {
  final int? countryId;
  final String? countryName;

  final int? provinceId;
  final String? provinceName;

  final int? cityId;
  final String? cityName;

  final int? districtId;
  final String? districtName;

  final int? subdistrictId;
  final String? subdistrictName;

  final String? id;
  final String? streetAddress;
  final String? rt;
  final String? rw;
  final String? postcode;
  final List<String> email;
  final List<AddressProviderModel> phoneProvider;

  AddressModel({
    this.id,
    this.countryId,
    this.countryName,
    this.provinceId,
    this.provinceName,
    this.cityId,
    this.cityName,
    this.districtId,
    this.districtName,
    this.subdistrictId,
    this.subdistrictName,
    this.streetAddress,
    this.rt,
    this.rw,
    this.postcode,
    this.email = const [],
    this.phoneProvider = const [],
  });

  void fromMap(Map<String, dynamic> data) {
//     if([
// "countryId",
// "provinceId",
// "cityId",
// "districtId",
// "subdistrictId",

//     ].any((key)=>data.containsKey(key))){
//       countryId = data['countryId'];
//       provinceId = data['provinceId'];
//       cityId = data['cityId'];
//       districtId = data['districtId'];
//       subdistrictId = data['subdistrictId'];

//     }
//    countryId
// countryName
// provinceId
// provinceName
// cityId
// cityName
// districtId
// districtName
// subdistrictId
// subdistrictName
// streetAddress
// rt
// rw
// postcode
// email
// phoneProvider
  }
}

class AddressProviderModel {
  final int? id;
  final String provider;
  final String phoneNumber;

  AddressProviderModel({
     this.id,
    required this.provider,
    required this.phoneNumber,
  });
}
