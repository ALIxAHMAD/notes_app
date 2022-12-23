import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class SignUpScreenTopEmage extends StatelessWidget {
  const SignUpScreenTopEmage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Sign Up",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20.0),
        Row(
          children: [
            const Spacer(),
            Expanded(
              flex: 3,
              child: SvgPicture.asset(
                "assets/images/sign_up.svg",
                height: MediaQuery.of(context).size.height / 4,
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
