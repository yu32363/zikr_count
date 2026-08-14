// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'ตัวนับซิกรุลลอฮ์';

  @override
  String get tabCount => 'นับ';

  @override
  String get tabSummary => 'สรุป';

  @override
  String get settingsButtonTooltip => 'ตั้งค่า';

  @override
  String get settingsTitle => 'ตั้งค่า';

  @override
  String get settingsHapticLabel => 'สั่นเมื่อแตะ';

  @override
  String get labelSave => 'บันทึก';

  @override
  String get labelClose => 'ปิด';

  @override
  String get labelCancel => 'ยกเลิก';

  @override
  String get labelOk => 'ตกลง';

  @override
  String get summaryDateLabel => 'วันที่';

  @override
  String get summarySavedConfirmation => 'บันทึกสรุปลงในคลังภาพแล้ว';

  @override
  String get summarySaveError =>
      'ไม่สามารถบันทึกภาพได้ กรุณาตรวจสอบสิทธิ์การเข้าถึงคลังภาพ';

  @override
  String get wordPickerTitle => 'เลือกบทซิกร์';

  @override
  String get languageDropdownTooltip => 'ภาษา';

  @override
  String countSemanticLabel(int count) {
    return 'แตะเพื่อนับ ขณะนี้ $count';
  }

  @override
  String get resetButtonTooltip => 'รีเซ็ตตัวนับ';

  @override
  String get resetDialogTitle => 'รีเซ็ตตัวนับทั้งหมดหรือไม่?';

  @override
  String get resetDialogMessage =>
      'การดำเนินการนี้จะรีเซ็ตจำนวนการนับซิกร์ทั้งหมดเป็น 0 ทันที ตัวนับจะรีเซ็ตอัตโนมัติเมื่อเริ่มวันใหม่อยู่แล้ว จึงมักไม่จำเป็นต้องทำด้วยตนเอง';

  @override
  String get resetConfirmButton => 'รีเซ็ต';

  @override
  String get supportButtonTooltip => 'สนับสนุนนักพัฒนามุสลิม (Yusuf)';

  @override
  String get supportDialogTitle => 'สนับสนุนนักพัฒนามุสลิม (Yusuf)';

  @override
  String get supportDialogMessage =>
      'หากแอปนี้ช่วยในการทำอิบาดะฮ์ของคุณ คุณสามารถสนับสนุนผู้พัฒนาผ่าน Bitcoin ได้ที่:';

  @override
  String get supportCopyButton => 'คัดลอกที่อยู่';

  @override
  String get supportCopiedConfirmation => 'คัดลอกที่อยู่แล้ว';

  @override
  String get name_subhanallah => 'ซุบฮานัลลอฮ์';

  @override
  String get name_alhamdulillah => 'อัลฮัมดุลิลลาฮ์';

  @override
  String get name_la_ilaha_illallah => 'ลาอิลาฮะอิลลัลลอฮ์';

  @override
  String get name_allahu_akbar => 'อัลลอฮุอักบัร';

  @override
  String get name_astaghfirullah => 'อัสตัฆฟิรุลลอฮ์';

  @override
  String get meaning_subhanallah => 'มหาบริสุทธิ์แด่อัลลอฮ์';

  @override
  String get meaning_alhamdulillah => 'มวลการสรรเสริญเป็นของอัลลอฮ์';

  @override
  String get meaning_la_ilaha_illallah => 'ไม่มีพระเจ้าอื่นใดนอกจากอัลลอฮ์';

  @override
  String get meaning_allahu_akbar => 'อัลลอฮ์ผู้ทรงยิ่งใหญ่ที่สุด';

  @override
  String get meaning_astaghfirullah => 'ข้าพเจ้าขออภัยโทษต่ออัลลอฮ์';
}
