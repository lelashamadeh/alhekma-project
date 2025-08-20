
import 'package:alhekmah/view/createaccount/auth/bloc.dart';
import 'package:alhekmah/view/createaccount/signup2_page.dart';
import 'package:alhekmah/view/login/login_page.dart';
import 'package:alhekmah/view/type/types_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupPage1 extends StatefulWidget {
  const SignupPage1({super.key});

  @override
  State<SignupPage1> createState() => _SignupPage1State();
}

class _SignupPage1State extends State<SignupPage1> {
  @override
  Widget build(BuildContext context) {
    double height=MediaQuery.sizeOf(context).height; //844
    double width=MediaQuery.sizeOf(context).width; //390
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: height*(60/844),
                bottom: height*(32/844),
              ),
              child: Center(
                child: Container(
                  width: width*(355/390),
                  height: height*(700/844),
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     Padding(
                       padding: EdgeInsets.only(
                        top: height*(40/844),
                       ),
                       child: Text(
                        "جاهز لتعلم المزيد ؟",
                       style: TextStyle(
                       fontSize:20 ,
                       fontWeight: FontWeight.w700,
                       color: Color(0xff088395),
                       
                       ),),
                     ),
                     Padding(
                       padding: EdgeInsets.only(
                        top: height*(35/844),
                       ),
                       child: Container (
                        width:width*(200/360) ,
                        height: height*(200/844),
                        child: Image.asset("assets/images/Login1.png")),
                     ),
                     Padding(
                       padding:  EdgeInsets.only(
                        top: height*(62/844),
                       ),
                       child: Container(
                        width: width*(312/390),
                        height:height*(54/844),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 10,
                              spreadRadius: 0,
                              offset: Offset(0, 4),
                              color: Color(0xff0000001F).withOpacity(0.12),
                            )
                          ]
                        ),
                         child: ElevatedButton
                         (
                          onPressed: (){
                          Navigator.push(
                            context,
                           MaterialPageRoute(
                            builder: (context) => BlocProvider.value(
                            value: BlocProvider.of<SignupBloc>(context),
                            child: Signup2Page(),)));
                         },
                         style: ElevatedButton.styleFrom(
                         // minimumSize: Size(width*(312/390), height*(54/844)),
                          backgroundColor: Color(0xff088395),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10), 
                          )
                         // shadowColor: Color(value)
                         ),
                          child: Center(
                            child: Text("إنشاء الحساب",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0XFFffffff),
                              ),),
                          )),
                       ),
                     ),
                     Row(
                      children: [
                        Padding(
                          padding:  EdgeInsets.only(
                            top: height*(26/844),
                            left: width*(54/390)
                          ),
                          child: Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context,
                                   MaterialPageRoute(builder: (context)=>LoginPage())
                                  
                          );
                                },
                                child: Text("تسجيل الدخول",style: TextStyle(
                                  fontSize:17 ,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xffED4141),
                                  decoration: TextDecoration.underline,
                                  decorationColor: Color(0xffED4141),
                                ),))
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            top: height*(26/844),
                            right: width*(53/390),
                            left: width*(30/390),
                          ),
                          child: Column(
                            
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context,
                                   MaterialPageRoute(
                                    builder: (context) => LoginPage()),
                                    );
                                },
                                child: Text(
                                  "لديك حساب بالفعل؟",
                                style: TextStyle(
                                  fontSize:16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff4D4D4D),
                                  
                                ),),
                              )
                            ],
                          ),
                        ),
                      ],
                     ),
                     Padding(
                       padding:  EdgeInsets.only(
                        top: height*(30.93/844),
                        left: width*(63/390),
                        right: width*(63/390),
                       ),
                       child: Row(
                        children: [
                          Expanded(
                            child: Divider(
                              thickness: 1,
                              color: Color(0xffAAAAAA),
                            ),
                          ),
                          Padding(
                            padding:  EdgeInsets.only(
                              left: width*(7.49/360),
                              right: width*(7.49/360)
                            ),
                            child: Text("أو",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffAAAAAA)
                            
                            ),),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 1,
                              color: Color(0xffAAAAAA),
                            ),
                          )
                        ],
                       ),
                     ),
                      Padding(
                       padding:  EdgeInsets.only(
                        top: height*(24/844),
                       ),
                       child: Container(
                        width: width*(312/390),
                        height:height*(54/844),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 10,
                              spreadRadius: 0,
                              offset: Offset(0, 4),
                              color: Color(0xff0000001F).withOpacity(0.25),
                            )
                          ]
                        ),
                         child: ElevatedButton
                         (onPressed: (){
                          Navigator.push(context,
                           MaterialPageRoute(builder: (context) => TypesPage()));
                         },
                         style: ElevatedButton.styleFrom(
                         // minimumSize: Size(width*(312/390), height*(54/844)),
                          backgroundColor: Color(0xffffffff),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(
                              color: Color(0xff088395)
                            )
                             
                          )
                         // shadowColor: Color(value)
                         ),
                          child: Center(
                            child: Text("تصفح التطبيق",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff088395),
                              ),),
                          )),
                       ),
                     ),
                    ],
                  ),
                ),
              ),
            ),
            
          ],
        ),
      ),

    );
  }
}