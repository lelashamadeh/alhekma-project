
import 'package:alhekmah/view/type/types_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController email= TextEditingController();
  TextEditingController passw=TextEditingController();
  @override
  Widget build(BuildContext context) {
     double height=MediaQuery.sizeOf(context).height; //844
     double width=MediaQuery.sizeOf(context).width; //390
    return Scaffold(
       body: SafeArea(
         child: SingleChildScrollView(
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
                         child: Text("تسجيل الدخول",
                         style: TextStyle(
                          fontSize:20 ,
                         fontWeight: FontWeight.w700,
                         color: Color(0xff088395),
                         
                         ),),
                       ),
                       Padding(
                         padding:  EdgeInsets.only(
                          top: height*(107/844),
                          right: width*(30/360),
                         ),
                         child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,//ب row اذا بدي حط اي شي على اليمين باستخدمها
                          children: [
                            Text("البريد الالكتوني",
                            style: TextStyle(
                              fontSize:16 ,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff8F8D7D),
                            ),),
                          ],
                         ),
                       ),
                       Padding(
                         padding:  EdgeInsets.only(
                          top: height*(5/844),
                         ),
                         child: SizedBox(
                          width: width*(300/390),
                          height: height*(47.13/844),
                           child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: Color(0xff8F8D7D),
                                ),
                                
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xff8F8D7D),
                                )
                              )
                            ),
                           ),
                         ),
                       ),
                             
                        Padding(
                         padding:  EdgeInsets.only(
                          top: height*(49/844),
                          right: width*(30/360),
                         ),
                         child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,//ب row اذا بدي حط اي شي على اليمين باستخدمها
                          children: [
                            Text(
                              "كلمة المرور",
                            style: TextStyle(
                              fontSize:16 ,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff8F8D7D),
                            ),),
                          ],
                         ),
                       ),
                       Padding(
                         padding:  EdgeInsets.only(
                          top: height*(5/844),
                         ),
                         child: SizedBox(
                          width: width*(300/390),
                          height: height*(47.13/844),
                           child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: Color(0xff8F8D7D),
                                ),
                                
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xff8F8D7D),
                                )
                              )
                            ),
                           ),
                         ),
                       ),
                             
                       Padding(
                         padding:  EdgeInsets.only(
                          top: height*(201.84/844),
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
                           (onPressed: (){
                            Navigator.push(context,
                             MaterialPageRoute(builder: (context) => TypesPage()));
                           },
                           style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff088395),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10), 
                            )
                           ),
                            child: Center(
                              child: Text("تسجيل الدخول",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0XFFffffff),
                                ),),
                            )),
                         ),
                       ),
                      ],
                       ),
                       ),
                ),
                     ),
                     ]
           ),
         ),
       ),
    
    );
  }
}