import 'package:flutter/material.dart';
import '../../../l10n/l10n.dart';
import '../../../models/app_constants.dart';

/// 设置弹窗 - 通用设置部分（默认打开状态、界面显示与自动搁置偏好）
class GeneralSettingsSection extends StatelessWidget {
  final String defaultStatus;
  final ValueChanged<String> onDefaultStatusChanged;
  final bool followScreenRotation;
  final ValueChanged<bool> onFollowScreenRotationChanged;
  final String? currentLocale;
  final ValueChanged<String>? onLocaleChanged;
  final bool autoShelveEnabled;
  final ValueChanged<bool> onAutoShelveEnabledChanged;
  final int autoShelveDays;
  final ValueChanged<int> onAutoShelveDaysChanged;
  final Color borderColor;

  const GeneralSettingsSection({
    super.key,
    required this.defaultStatus,
    required this.onDefaultStatusChanged,
    required this.followScreenRotation,
    required this.onFollowScreenRotationChanged,
    this.currentLocale,
    this.onLocaleChanged,
    required this.autoShelveEnabled,
    required this.onAutoShelveEnabledChanged,
    required this.autoShelveDays,
    required this.onAutoShelveDaysChanged,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final statusOptions = [
      ('all', l10n?.statusAll ?? '全部'),
      (AnimeStatus.wantToWatch, l10n?.statusWantToWatch ?? '想看'),
      (AnimeStatus.watching, l10n?.statusWatching ?? '在看'),
      (AnimeStatus.watched, l10n?.statusWatched ?? '看过'),
      (AnimeStatus.onHold, l10n?.statusOnHold ?? '搁置'),
      (AnimeStatus.dropped, l10n?.statusDropped ?? '抛弃'),
    ];

    final currentOption = statusOptions.firstWhere(
      (e) => e.$1 == defaultStatus,
      orElse: () => ('watching', l10n?.statusWatching ?? '在看'),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. 默认打开的页面
        _buildSectionHeader(context, l10n?.generalSettings ?? '默认打开的页面'),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: statusOptions.map((opt) {
            final val = opt.$1;
            final label = opt.$2;
            final isSelected = defaultStatus == val;

            return InkWell(
              onTap: () => onDefaultStatusChanged(val),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : (isDark ? const Color(0xFF1C2029) : const Color(0xFFF1F5F9)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? Colors.white
                        : (isDark ? const Color(0xFFE8EAF1) : const Color(0xFF1F2430)),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        Text(
          l10n?.defaultOpenPageDescription(currentOption.$2) ??
              '打开应用时默认展示「${currentOption.$2}」分类',
          style: TextStyle(
            fontSize: 12,
            color: isDark ? const Color(0xFF6E7688) : const Color(0xFF98A0B3),
          ),
        ),
        const SizedBox(height: 18),
        Divider(color: borderColor, height: 1),
        const SizedBox(height: 18),

        // 2. 界面与显示设置（跟随屏幕选择与多语言）
        _buildSectionHeader(context, l10n?.displaySettings ?? '界面与显示'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF14171E) : const Color(0xFFFBFBFD),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (onLocaleChanged != null) ...[
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n?.interfaceLanguage ?? '界面语言',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: isDark ? const Color(0xFFE8EAF1) : const Color(0xFF1F2430),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n?.interfaceLanguageSubtitle ?? '选择应用的展示语言（支持跟随系统或手动切换）',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? const Color(0xFF6E7688) : const Color(0xFF98A0B3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    DropdownButton<String>(
                      value: currentLocale ?? 'system',
                      underline: const SizedBox(),
                      dropdownColor: isDark ? const Color(0xFF27272A) : Colors.white,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary,
                      ),
                      items: [
                        DropdownMenuItem(value: 'system', child: Text(l10n?.followSystem ?? '跟随系统')),
                        const DropdownMenuItem(value: 'zh', child: Text('简体中文')),
                        const DropdownMenuItem(value: 'en', child: Text('English')),
                      ],
                      onChanged: (val) {
                        if (val != null) onLocaleChanged!(val);
                      },
                    ),
                  ],
                ),
                Divider(color: borderColor, height: 20),
              ],
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.followScreenRotation ?? '跟随屏幕选择',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: isDark ? const Color(0xFFE8EAF1) : const Color(0xFF1F2430),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n?.followScreenRotationSubtitle ??
                              '允许应用跟随屏幕方向旋转至横屏（默认关闭，保持竖屏锁定）',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: isDark ? const Color(0xFF6E7688) : const Color(0xFF98A0B3),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    key: const Key('followScreenRotationSwitch'),
                    value: followScreenRotation,
                    activeThumbColor: theme.colorScheme.primary,
                    onChanged: onFollowScreenRotationChanged,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Divider(color: borderColor, height: 1),
        const SizedBox(height: 18),

        // 3. 自动搁置长期未更新的「在看」番剧
        _buildSectionHeader(context, l10n?.autoShelveSettings ?? '自动搁置'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF14171E) : const Color(0xFFFBFBFD),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.autoShelveEnabled ?? '自动搁置长期未看的番剧',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: isDark ? const Color(0xFFE8EAF1) : const Color(0xFF1F2430),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n?.autoShelveEnabledSubtitle ??
                              '「在看」的番剧超过设定时长没有更新记录时，将自动改为「搁置」',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: isDark ? const Color(0xFF6E7688) : const Color(0xFF98A0B3),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    key: const Key('autoShelveSwitch'),
                    value: autoShelveEnabled,
                    activeThumbColor: theme.colorScheme.primary,
                    onChanged: onAutoShelveEnabledChanged,
                  ),
                ],
              ),
              if (autoShelveEnabled) ...[
                Divider(color: borderColor, height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n?.autoShelveDaysLabel ?? '闲置时长',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: isDark ? const Color(0xFFE8EAF1) : const Color(0xFF1F2430),
                        ),
                      ),
                    ),
                    DropdownButton<int>(
                      value: autoShelveDays,
                      underline: const SizedBox(),
                      dropdownColor: isDark ? const Color(0xFF27272A) : Colors.white,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary,
                      ),
                      items: _autoShelveDayOptions
                          .map(
                            (d) => DropdownMenuItem(
                              value: d,
                              child: Text(l10n?.autoShelveDaysOption(d) ?? '$d 天'),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) onAutoShelveDaysChanged(val);
                      },
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// 预设闲置时长选项（天），若当前值不在预设中则动态追加，确保 DropdownButton 始终有匹配项
  List<int> get _autoShelveDayOptions {
    const presets = [7, 14, 30, 60, 90];
    if (presets.contains(autoShelveDays)) return presets;
    final options = [...presets, autoShelveDays]..sort();
    return options;
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: isDark ? const Color(0xFFE8EAF1) : const Color(0xFF1F2430),
      ),
    );
  }
}
