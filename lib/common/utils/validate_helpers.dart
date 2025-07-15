import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/validate_controller.dart';

class ValidateHelpers {
  final validateC = Get.find<ValidateController>();

  /// vars: reference of validate key on [validateC]
  String? parentKey;

  ValidateHelpers({this.parentKey});

  /// update [parentKey] property.
  /// it's recommended to call fuction when the class is initialized
  /// let's say used to some like initState
  /// disclaimer: don't do it in the middle of the process
  void setParentValidateKey(String key) {
    parentKey = key;
  }

  /// get [parentKey] property.
  /// can used to check key on state management [validateC]
  /// example:
  /// [validateC].getValidate([getParentValidateKey]) -> 'foo'
  void getParentValidateKey() => parentKey;

  /// get validate message from state management.
  /// example:
  /// getValidateMessage('email') -> ['email invalid']
  List<String> getValidateMessage(String childKey) {
    /// get validate from state management [validateC]
    return (((parentKey != null
                ? validateC.getValidate(parentKey!)[childKey]
                : []) ??
            []))
        .map((e) => e.toString())
        .toList();
  }

  /// set validate message based validate unique key [parentKey]
  /// associated from the parameter [key] & filled based [validates]
  /// when calls [validateC].getValidate([getParentValidateKey]) -> the spesific value by key will update like parameters.
  /// example:
  /// old value of [validateC].getValidate([getParentValidateKey]) -> ``` [{'foo':['bar'],'john':['doe']}] ```
  /// after excecuted setChildValidateByKey('foo',['hello world']) -> ``` [{'foo':['hello world'],'john':['doe']}] ```
  void setChildValidateByKey(String key, List<String> validates) {
    final currValidateData = validateC.getValidate(parentKey!);

    validateC.setValidate(parentKey!, {...currValidateData, key: validates});
  }

  /// remove validate message based validate unique key [parentKey]
  /// filter by the parameter [key]
  /// when calls [validateC].getValidate([getParentValidateKey]) -> the spesific data by key will removed.
  /// example:
  /// old value of [validateC].getValidate([getParentValidateKey]) -> ``` [{'foo':['bar'],'john':['doe']}] ```
  /// after excecuted setChildValidateByKey('foo') -> ``` [{'john':['doe']}] ```
  void removeChildValidateByKey(String childKey) {
    final currValidateData = validateC.getValidate(parentKey!);
    Map<String, List<String>> response = {};

    currValidateData.keys.where((curKey) => curKey != childKey).forEach((key) {
      response = {...response, key: currValidateData[key]!};
    });

    validateC.setValidate(parentKey!, response);
  }
}
