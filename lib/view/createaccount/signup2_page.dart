
import 'package:alhekmah/view/createaccount/auth/bloc.dart';
import 'package:alhekmah/view/createaccount/auth/event.dart';
import 'package:alhekmah/view/createaccount/auth/state.dart';
import 'package:alhekmah/view/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Signup2Page extends StatefulWidget {
  const Signup2Page({super.key});

  @override
  State<Signup2Page> createState() => _Signup2PageState();
}

class _Signup2PageState extends State<Signup2Page> {

  TextEditingController userName =TextEditingController();
  TextEditingController email =TextEditingController();
  TextEditingController passw =TextEditingController();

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

                    child:BlocConsumer<SignupBloc,SignupState>(
                      listener: (context,state){
                        if (state is SignupSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("تم انشاء الحساب بنجاح"),
                            backgroundColor: Colors.green,
                            ),);
                            Navigator.pushReplacement(context,
                             MaterialPageRoute(builder: (context) => LoginPage()));
                        } else if (state is SignupError){
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.errorMessage),
                            
                            backgroundColor: Colors.red,
                            ),
                            );
                           print("Signup error: ${state.errorMessage}");
                        }
                      },
                      builder: (context,state){
                        if (state is SignupLoading) {
                          return const Center(child: CircularProgressIndicator());
                        }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                       Padding(
                         padding: EdgeInsets.only(
                          top: height*(40/844),
                         ),
                         child: Text("إنشاء حساب",
                         style: TextStyle(
                          fontSize:20 ,
                         fontWeight: FontWeight.w700,
                         color: Color(0xff088395),
                         
                         ),),
                       ),
                       Padding(
                         padding:  EdgeInsets.only(
                          top: height*(49/844),
                          right: width*(30/360),
                         ),
                         child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,//ب row اذا بدي حط اي شي على اليمين باستخدمها
                          children: [
                            Text("الاسم",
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
                            controller: userName,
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
                              "البريد الالكتروني",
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
                            controller: email,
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
                            Text("كلمة المرور",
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
                            controller: passw,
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
                           (onPressed: (){
                            final username =userName.text.trim();
                            final emailValue =email.text.trim();
                            final password=passw.text.trim();//بتزيل الفراغات اذا في بالنص 

                             BlocProvider.of<SignupBloc>(context).add(
                             SignupSubmitted(
                             username: username,
                             email: emailValue,
                             password: password,
                            ));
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
                      ],
                       );
                      }, 
                      )
                    ,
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