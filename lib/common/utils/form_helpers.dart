import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/validate_controller.dart';
import 'package:trustmedis_careezy/common/utils/bool_helpers.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:nanoid2/nanoid2.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files_model.dart';

class FormHelpers {
  final validateC = Get.find<ValidateController>();

  bool _everSubmitted = false;

  /// vars: reference of validate key on [validateC]
  late String _parentValidateKey;

  /// temp: form data
  /// example:  ``` { foo: TextEditingController.obs, bar:[].obs } ```
  Map<String, dynamic> formData = {};

  /// temp: validate rules
  /// example:  ``` { foo: TextEditingController } ```
  List<ValidateRules> validateRules = [];

  FormHelpers({required this.formData}) {
    // init: _parentValidateKey by nanoid -> for validate unique key
    _parentValidateKey = nanoid();
  }

  /// update [_parentValidateKey] property.
  /// it's recommended to call fuction when the class is initialized
  /// let's say used to some like initState
  /// disclaimer: don't do it in the middle of the process
  void setParentValidateKey(String key) {
    _parentValidateKey = key;
  }

  /// get [_parentValidateKey] property.
  /// can used to check key on state management [validateC]
  /// example:
  /// [validateC].getValidate([getParentValidateKey]) -> 'foo'
  String getParentValidateKey() => _parentValidateKey;

  /// get validate message from state management.
  /// example:
  /// getValidateMessage('email') -> ['email invalid']
  List<String> getValidateMessage(String childKey) {
    /// get validate from state management [validateC]
    return (((validateC.getValidate(_parentValidateKey)[childKey]) ?? []))
        .map((e) => e.toString())
        .toList();
  }

  void removeValidateMessage(String childKey) {
    validateC.removeInnerKey(_parentValidateKey, childKey);
  }

  void resetValidateMessage(String childKey) {
    validateC.removeValidate(_parentValidateKey);
  }

  /// set validate message based validate unique key [_parentValidateKey]
  /// associated from the parameter [key] & filled based [validates]
  /// when calls [validateC].getValidate([getParentValidateKey]) -> the spesific value by key will update like parameters.
  /// example:
  /// old value of [validateC].getValidate([getParentValidateKey]) -> ``` [{'foo':['bar'],'john':['doe']}] ```
  /// after excecuted setChildValidateByKey('foo',['hello world']) -> ``` [{'foo':['hello world'],'john':['doe']}] ```
  void setChildValidateByKey(String key, List<String> validates) {
    final currValidateData = validateC.getValidate(_parentValidateKey);

    validateC
        .setValidate(_parentValidateKey, {...currValidateData, key: validates});
  }

  /// remove validate message based validate unique key [_parentValidateKey]
  /// filter by the parameter [key]
  /// when calls [validateC].getValidate([getParentValidateKey]) -> the spesific data by key will removed.
  /// example:
  /// old value of [validateC].getValidate([getParentValidateKey]) -> ``` [{'foo':['bar'],'john':['doe']}] ```
  /// after excecuted setChildValidateByKey('foo') -> ``` [{'john':['doe']}] ```
  void removeChildValidateByKey(String childKey) {
    final currValidateData = validateC.getValidate(_parentValidateKey);
    Map<String, List<String>> response = {};

    currValidateData.keys.where((curKey) => curKey != childKey).forEach((key) {
      response = {...response, key: currValidateData[key]!};
    });

    validateC.setValidate(_parentValidateKey, response);
  }

  ///
  void removeValidate() {
    validateC.removeValidate(_parentValidateKey);
  }

  TextEditingController getTextController(String key) {
    final controller = formData[key];

    // exc: check response valid
    if (controller == null || controller is! Rx<TextEditingController>) {
      throw 'key for get controller invalid';
    }

    return controller.value;
  }

  RxList<String> getButtonGroupValues(String key) {
    final controller = formData[key];

    // exc: check response valid
    if (controller == null || controller is! RxList<String>) {
      throw 'key for get controller invalid (value: $key)';
    }

    return controller;
  }

  RxList<ComboBoxModel> getComboBoxValues(String key) {
    final controller = formData[key];

    // exc: check response valid
    if (controller == null || controller is! RxList<ComboBoxModel>) {
      throw 'key for get controller invalid (value: $key)';
    }

    return controller;
  }

  RxList<InputFilesModel> getFileValues(String key) {
    final controller = formData[key];

    // exc: check response valid
    if (controller == null || controller is! RxList<InputFilesModel>) {
      throw 'key for get controller invalid (value: $key)';
    }

    return controller;
  }

  Rx<DateTime?> getDateValues(String key) {
    final controller = formData[key];

    // exc: check response valid
    if (controller == null || controller is! Rx<DateTime?>) {
      throw 'key for get controller invalid (value: $key)';
    }

    return controller;
  }

  Rx<TimeOfDay?> getTimeValues(String key) {
    final controller = formData[key];

    // exc: check response valid
    if (controller == null || controller is! Rx<TimeOfDay?>) {
      throw 'key for get controller invalid (value: $key)';
    }

    return controller;
  }

  void onChangeButtonGroupValues(String key, List<String> values) {
    // check data
    final _ = getButtonGroupValues(key);
    Logger().info({'from helpers', values});

    formData[key]!.value = values;
  }

  void dispose() {
    for (var key in formData.keys) {
      final controller = formData[key];
      if (controller == null) continue;

      /// dispose  [TextEditingController]
      if (controller is Rx<TextEditingController>) {
        controller.value.dispose();
      }
    }
  }

  Map<String, dynamic> getValues(
      {List<String> comboBoxMultiDataKey = const [],
      List<String> toIntKeys = const []}) {
    Map<String, dynamic> resp = {};

    for (final key in formData.keys) {
      final controller = formData[key];

      dynamic value;

      if (controller == null) continue;

      /// clear  [TextEditingController]
      if (controller is Rx<TextEditingController>) {
        value = controller.value.text;
      } else if (controller is RxList<ComboBoxModel>) {
        value = controller.map((element) => element.value).toList();
        if (!comboBoxMultiDataKey.contains(key)) {
          value = value.isNotEmpty ? value[0] : null;
        }
      } else if (controller is RxList<String>) {
        value = controller.toList();
        if (!comboBoxMultiDataKey.contains(key)) {
          value = value.isNotEmpty ? value[0] : null;
        }
      } else if (controller is RxList<InputFilesModel>) {
        value = controller.map((e) => e.value).toList();
      }
      // todo: parse time to readable on server
      else if (controller is Rx<TimeOfDay?>) {
        value = getTimeValues(key).value != null
            ? formatTimeOfDay(getTimeValues(key).value!)
            : null;
      } else if (controller is Rx<DateTime?>) {
        value = dateParseToYmd(getDateValues(key).value);
      } else {
        value = null;
      }

      resp = {
        ...resp,
        key: toIntKeys.where((ref) => ref == key).isEmpty
            ? value
            : int.parse(value.toString())
      };
    }

    return resp;
  }

  void reset() {
    _everSubmitted = false;

    validateC.setValidate(_parentValidateKey, {});

    for (var key in formData.keys) {
      final controller = formData[key];

      if (controller == null) continue;

      /// clear  [TextEditingController]
      if (controller is Rx<TextEditingController>) {
        controller.value.clear();
      }

      if (controller is RxList<ComboBoxModel>) {
        getComboBoxValues(key).value = [];
      }

      if (controller is RxList<InputFilesModel>) {
        getFileValues(key).value = [];
      }

      if (controller is RxList<String>) {
        getButtonGroupValues(key).value = [];
      }
      if (controller is Rx<TimeOfDay?>) {
        getTimeValues(key).value = null;
      }
      if (controller is Rx<DateTime?>) {
        getDateValues(key).value = null;
      }
    }
  }

  void initValidate(ValidateRules validateRule) {
    if (validateRules
        .any((ValidateRules element) => element.name == validateRule.name)) {
      validateRules = validateRules.map((ValidateRules e) {
        if (e.name == validateRule.name) {
          return validateRule;
        }
        return e;
      }).toList();
      return;
    }

    validateRules.add(validateRule);
  }

  void checkValidateMessage(String key) {
    if (!_everSubmitted) return;

    // exc: check key valid;
    if (!validateRules.map((e) => e.name).contains(key)) {
      throw 'key not found!';
    }

    final validateRule = validateRules.firstWhere((dt) => dt.name == key);
    final message =
        ValidateMessage(naming: validateRule.label ?? validateRule.name);
    List<String> response = [];

// common cond
    bool isRequired = validateRule.rules[ValidateRuleType.required] == true;
    bool isMin = validateRule.rules[ValidateRuleType.min] != null;
    bool isMax = validateRule.rules[ValidateRuleType.max] != null;

    bool requiredCheck(dynamic value) {
      bool stringCheck = value is String && value.split(' ').join('').isEmpty;
      bool numberCheck =
          validateRule.type != ValidateType.money && value is num && value == 0;
      bool fileCheck = validateRule.type != ValidateType.file &&
          value is List &&
          value.isNotEmpty;

      return (isRequired && (stringCheck || numberCheck || fileCheck));
    }

    bool minCheck(num value) {
      dynamic var2 = validateRule.type == ValidateType.money
          ? validateRule.rules[ValidateRuleType.min]
              .toString()
              .split(',')
              .join('')
          : validateRule.rules[ValidateRuleType.min];

      if (var2 is String) var2 = double.tryParse(var2);

      final isMin = var2 is num;
      return isMin && value < var2;
    }

    bool maxCheck(num value) {
      dynamic var2 = validateRule.type == ValidateType.money
          ? validateRule.rules[ValidateRuleType.max]
              .toString()
              .split(',')
              .join('')
          : validateRule.rules[ValidateRuleType.max];

      if (var2 is String) var2 = double.tryParse(var2);

      final isMax = var2 is num;

      return isMax && value > var2;
    }

    String getValueFromTextController() {
      // exc: check key valid;
      if (!formData.keys.contains(key)) {
        throw 'key not found!';
      }
      final controller = formData[key];

      // exc: check key valid;
      if (controller is! Rx<TextEditingController>) {
        throw 'type invalid!';
      }

      return controller.value.text;
    }

    switch (validateRule.type) {
      case ValidateType.text:
        final value = getValueFromTextController();

        // required check
        if (requiredCheck(value)) {
          response.add(message.required());
        }

        // is password obsecure
        else if (validateRule.rules[ValidateRuleType.isPassword] == true &&
            !BoolHelpers.textInMin8NSymbolNNumb(value)) {
          response.add(message.passwordRules());
        }

        // check email
        else if (validateRule.rules[ValidateRuleType.isEmail] == true &&
            !value.isEmail) {
          response.add(message.email());
        }

        // check min characters
        else if (minCheck(value.length)) {
          response.add(
              message.minCharacters(validateRule.rules[ValidateRuleType.min]));
        }

        // check min characters
        else if (maxCheck(value.length)) {
          response.add(
              message.maxCharacters(validateRule.rules[ValidateRuleType.max]));
        }
        break;

      case ValidateType.money:
        final value = int.parse(
          getValueFromTextController().toString().split(',').join(''),
        );

        // required check
        if (requiredCheck(value)) {
          response.add(message.required());
        }

        // check min characters
        else if (minCheck(value)) {
          response.add(
            message.min(
              validateRule.rules[ValidateRuleType.min].toString(),
            ),
          );
        }

        // check min characters
        else if (maxCheck(value)) {
          response.add(
            message.max(
              validateRule.rules[ValidateRuleType.max].toString(),
            ),
          );
        }

        break;

      case ValidateType.number:
        final isFloat = validateRule.rules[ValidateRuleType.isFloat] == true;
        final isBlank = getValueFromTextController() == '';
        final value = isBlank
            ? null
            : isFloat
                ? double.parse(getValueFromTextController())
                : int.parse(getValueFromTextController());

        // required check
        if (requiredCheck(value ?? '')) {
          response.add(message.required());
        }

        // check min characters
        else if (value != null && minCheck(value)) {
          response.add(
              message.min(validateRule.rules[ValidateRuleType.min].toString()));
        }

        // check min characters
        else if (value != null && maxCheck(value)) {
          response.add(
              message.max(validateRule.rules[ValidateRuleType.max].toString()));
        }

        break;
      case ValidateType.buttonGroup:
        final value = getButtonGroupValues(key);
        final valMin = validateRule.rules[ValidateRuleType.min];
        final valMax = validateRule.rules[ValidateRuleType.max];
        Logger().info({'message 1', valMin});

        // required check
        if (isRequired && value.isEmpty) {
          response.add(message.requiredComboBox());
        }
        // min check
        else if (isMin && valMin is int && valMin > value.length) {
          response.add(message.min(valMin.toString()));
        }

        // max check
        else if (isMax && valMax is int && valMax < value.length) {
          response.add(message.max(valMax.toString()));
        }
        break;

      case ValidateType.combobox:
        final value = getComboBoxValues(key);
        final valMin = validateRule.rules[ValidateRuleType.min];
        final valMax = validateRule.rules[ValidateRuleType.max];

        // required check
        if (isRequired && value.isEmpty) {
          response.add(message.requiredComboBox());
        }
        // min check
        else if (isMin && valMin is int && valMin > value.length) {
          response.add(message.min(valMin.toString()));
        }

        // max check
        else if (isMax && valMax is int && valMax < value.length) {
          response.add(message.max(valMax.toString()));
        }
        break;
      case ValidateType.date:
        final value = getDateValues(key);

        // required check
        if (isRequired && value.value == null) {
          response.add(message.required());
        }
        break;
      case ValidateType.time:
        final value = getTimeValues(key);

        // required check
        if (isRequired && value.value == null) {
          response.add(message.required());
        }
        break;
      case ValidateType.file:
        final value = getFileValues(key);

        // required check
        if (isRequired && value.isEmpty && response.isEmpty) {
          response.add(message.required());
        }
        break;
    }

    // cond: switched validate message
    if (response.isEmpty) {
      if (getValidateMessage(key).isNotEmpty) {
        removeChildValidateByKey(key);
      }
    } else {
      setChildValidateByKey(key, response);
    }
  }

  /// check validate valid
  /// used for button submit event
  bool isValidateValid({List<String> exceptName = const []}) {
    _everSubmitted = true;

    // // check current
    for (var dt in validateRules
        .whereNot((element) => exceptName.contains(element.name))
        .toList()) {
      checkValidateMessage(dt.name);
    }

    final currValidateData = validateC.getValidate(_parentValidateKey);

    return currValidateData.keys
        .where((key) =>
            currValidateData[key] != null && currValidateData[key]!.isNotEmpty)
        .isEmpty;
  }

  bool isAlReadyChanges(Map<String, String?> data) {
    final keys = data.keys;
    bool isChanges = false;

    for (final key in keys) {
      final inputRef = formData[key];
      String? value;

      if (inputRef is Rx<TextEditingController>) {
        value = getTextController(key).text;
      } else if (inputRef is RxList<ComboBoxModel>) {
        value = inputRef.map((e) => e.toMap).toList().toString();
      } else {
        value = inputRef?.toString();
      }
      Logger().error({value, data[key]}, title: 'test');

      if (value != data[key]) {
        isChanges = true;
        break;
      }
    }

    return isChanges;
  }
}

enum ValidateType {
  text,
  money,
  number,
  buttonGroup,
  combobox,
  date,
  time,
  file,
}

enum ValidateRuleType {
  required, // bool
  isEmail, // bool
  isFloat, // bool
  isPassword, //bool
  maxDecimal, // integer
  min, // num
  max, // num
  rangeDate, // [date,date]
  rangeTime, //[time,time]
  custom, // (String)=>bool
}

class ValidateRules {
  final String name;
  final String? label;
  final ValidateType type;
  final Map<ValidateRuleType, dynamic> rules;

  ValidateRules({
    required this.name,
    this.label,
    required this.type,
    required this.rules,
  });

  Map<String, dynamic> toMap() =>
      {'name': name, 'label': label, 'type': type, 'rules': rules};
}

class ValidateMessage {
  final String naming;

  ValidateMessage({required this.naming});

  String nameParse() => naming.split('_').join(' ').toLowerCase();

  String passwordRules() =>
      "minimal 8 karakter dengan kombinasi huruf, angka, dan karakter khusus.";
  String required() => "${nameParse()} harus diisi";
  String requiredComboBox() =>
      "${nameParse()} harus dipilih dari opsi yang tersedia.";

  String email() => '${nameParse()} harus diisi dan dalam format yang valid.';

  String minCharacters(num value) =>
      '${nameParse()} must be a minimum of ${value.toString()} character${value > 1 ? 's' : ''}';

  String maxCharacters(num value) =>
      '${nameParse()} must be a maximum of ${value.toString()} character${value > 1 ? 's' : ''}';

  String min(String value) =>
      '${nameParse()} must have a minimum value of ${value.toString()}';

  String max(String value) =>
      '${nameParse()} must have a maximum value of ${value.toString()}';
}
