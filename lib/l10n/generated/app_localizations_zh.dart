// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '齐克尔计数';

  @override
  String get tabCount => '计数';

  @override
  String get tabSummary => '汇总';

  @override
  String get settingsButtonTooltip => '设置';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsHapticLabel => '点击时震动反馈';

  @override
  String get labelSave => '保存';

  @override
  String get labelClose => '关闭';

  @override
  String get labelCancel => '取消';

  @override
  String get labelOk => '确定';

  @override
  String get summaryDateLabel => '日期';

  @override
  String get summarySavedConfirmation => '摘要已保存到相册';

  @override
  String get summarySaveError => '无法保存图片，请检查相册权限。';

  @override
  String get wordPickerTitle => '选择赞词';

  @override
  String get languageDropdownTooltip => '语言';

  @override
  String countSemanticLabel(int count) {
    return '点击计数，当前为 $count';
  }

  @override
  String get resetButtonTooltip => '重置计数';

  @override
  String get resetDialogTitle => '重置所有计数？';

  @override
  String get resetDialogMessage =>
      '这将立即把所有赞词的计数重置为0。计数会在每天开始时自动重置，因此通常您不需要手动执行此操作。';

  @override
  String get resetConfirmButton => '重置';

  @override
  String get supportButtonTooltip => '支持穆斯林开发者（Yusuf）';

  @override
  String get supportDialogTitle => '支持穆斯林开发者（Yusuf）';

  @override
  String get supportDialogMessage => '如果这款应用对您的礼拜有帮助，您可以通过比特币支持开发者：';

  @override
  String get supportCopyButton => '复制地址';

  @override
  String get supportCopiedConfirmation => '地址已复制';

  @override
  String get name_subhanallah => '苏卜哈那安拉';

  @override
  String get name_alhamdulillah => '阿俩哈姆杜俩拉希';

  @override
  String get name_la_ilaha_illallah => '莱伊拉海印安拉';

  @override
  String get name_allahu_akbar => '安拉胡阿克巴尔';

  @override
  String get name_astaghfirullah => '阿斯塔赫费鲁安拉';

  @override
  String get meaning_subhanallah => '赞美真主超绝万物';

  @override
  String get meaning_alhamdulillah => '一切赞颂全归真主';

  @override
  String get meaning_la_ilaha_illallah => '万物非主，唯有真主';

  @override
  String get meaning_allahu_akbar => '真主至大';

  @override
  String get meaning_astaghfirullah => '我向真主求饶恕';
}
