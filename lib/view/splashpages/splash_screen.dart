    
 import 'package:alhekmah/view/createaccount/signup_page1.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> imageOpacityAnimation;
  late Animation<double> imageSizeAnimation;
  late Animation<double> backgroundToSolidAnimation;  
  late Animation<double> backgroundToGradientAnimation; 
  late Animation<double> textOpacityAnimation;

  final Color solidColor = const Color(0xff02333A);

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..forward();

     Future.delayed(const Duration(seconds: 8), () {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const SignupPage1()),
    );
  });

    
    imageOpacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.3, 0.4, curve: Curves.easeIn),
      ),
    );

    
    imageSizeAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 50, end: 80)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 80, end: 50)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeInOut),
      ),
    );


    backgroundToSolidAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween<double>(1), weight: 30), 
      TweenSequenceItem(
          tween: Tween<double>(begin: 1, end: 0), weight: 10), 
      TweenSequenceItem(tween: ConstantTween<double>(0), weight: 40), 
      TweenSequenceItem(
          tween: Tween<double>(begin: 0, end: 1), weight: 20), 
    ]).animate(controller);

    
    backgroundToGradientAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween<double>(0), weight: 30),
      TweenSequenceItem(
          tween: Tween<double>(begin: 0, end: 1), weight: 10), 
      TweenSequenceItem(tween: ConstantTween<double>(1), weight: 40), 
      TweenSequenceItem(
          tween: Tween<double>(begin: 1, end: 0), weight: 20), 
    ]).animate(controller);

    
    textOpacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.8, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
             
              Opacity(
                opacity: backgroundToSolidAnimation.value,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff088395),
                        Color(0xff30A5B0),
                        Color(0xffD7FFBB),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),

             
              Opacity(
                opacity: backgroundToGradientAnimation.value,
                child: Container(color: solidColor),
              ),

              
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Opacity(
                      opacity: imageOpacityAnimation.value,
                      child: Image.asset(
                        "assets/images/lantern1.png",
                        width: imageSizeAnimation.value,
                        height: imageSizeAnimation.value * (46.5 / 50),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Opacity(
                      opacity: textOpacityAnimation.value,
                      child: const Text(
                        "الحكمة",
                        style: TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.w100,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
