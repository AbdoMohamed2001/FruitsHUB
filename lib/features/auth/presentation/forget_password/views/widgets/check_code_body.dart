import 'package:flutter/material.dart';
import 'package:fruits_app/generated/l10n.dart';
import 'package:fruits_app/core/utils/widgets/custom_button.dart';

import '../../../../../../core/utils/constants.dart';
import '../../../../../../core/utils/text_styles.dart';

class CheckCodeBody extends StatelessWidget {
  const CheckCodeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding),
      child: Column(
        children: <Widget>[
          SizedBox(height: 24),
          Text(
            S.of(context).enterCodeSentTo,
            style: TextStyles.textStyle16SemiBold.copyWith(
              color: Color(0xff616A6B),
            ),
          ),
          SizedBox(height: 29),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 60,
                width: 74,
                decoration: BoxDecoration(
                  color: Color(0xffF9FAFA),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    '9',
                    style: TextStyles.textStyle23Bold,
                  ),
                ),
              ),
              Container(
                height: 60,
                width: 74,
                decoration: BoxDecoration(
                  color: Color(0xffF9FAFA),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    '9',
                    style: TextStyles.textStyle23Bold,
                  ),
                ),
              ),
              Container(
                height: 60,
                width: 74,
                decoration: BoxDecoration(
                  color: Color(0xffF9FAFA),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    '9',
                    style: TextStyles.textStyle23Bold,
                  ),
                ),
              ),
              Container(
                height: 60,
                width: 74,
                decoration: BoxDecoration(
                  color: Color(0xffF9FAFA),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    '9',
                    style: TextStyles.textStyle23Bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 29),
          CustomButton(
              onPressed: () {
                Navigator.pushNamed(context, '/new_password');
              },
              text: S.of(context).verifyCode),
          SizedBox(height: 24),
          Text(
            S.of(context).resendCode,
            style: TextStyles.textStyle16SemiBold
                .copyWith(color: Color(0xff2D9F5D)),
          ),
        ],
      ),
    );
  }
}
