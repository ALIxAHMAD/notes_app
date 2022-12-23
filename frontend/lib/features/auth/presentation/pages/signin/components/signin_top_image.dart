import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class SignInScreenTopImage extends StatelessWidget {
  const SignInScreenTopImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Sign In",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20.0),
        Row(
          children: [
            const Spacer(),
            Expanded(
              flex: 3,
              child: SvgPicture.asset(
                "assets/images/sign_in.svg",
                height: MediaQuery.of(context).size.height / 3,
              ),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 1.0)
      ],
    );
  }
}
