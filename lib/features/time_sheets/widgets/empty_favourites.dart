import 'package:fleek/app/core/contants/gen/assets.gen.dart';
import 'package:fleek/app/core/contants/utils/app_buttons/app_buttons.dart';
import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';

class EmptyFavourites extends StatelessWidget {
  const EmptyFavourites({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          AppAssets.icons.emptyFavouritesIc.svg(),
          gapH8,
          Text(
            l10n.noLocalTimesheets,
            textAlign: TextAlign.center,
            style: AppTextStyles.headlineMedium,
          ),
          gapH8,
          Text(
            l10n.createTimerToBegin,
            style: AppTextStyles.bodyLarge,
          ),
          const Spacer(),
          Padding(
            padding: pad(horiz: 16),
            child: AppButton.primaryBtn(
              label: l10n.getStarted,
              onTap: () {},
              context: context,
            ),
          ),
          gapH16,
        ],
      ),
    );
  }
}
