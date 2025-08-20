
import 'package:flutter/material.dart';

class BouquetPage extends StatefulWidget {
  const BouquetPage({super.key});

  @override
  State<BouquetPage> createState() => _BouquetPageState();
}

class _BouquetPageState extends State<BouquetPage> {
  @override
  Widget build(BuildContext context) {
     double height=MediaQuery.sizeOf(context).height; //844
     double width=MediaQuery.sizeOf(context).width; //390
    
 return Directionality(
  textDirection: TextDirection.rtl,
  child: Scaffold(
   
    appBar: AppBar(
      backgroundColor: const Color(0xff088395),
      leading: Builder(
        builder: (context) {
          return Padding(
            padding:  EdgeInsets.only(
              right: width*(8/360),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Image.asset(
                    "assets/images/profile-user1.png",
                    width: width * (40 / 390),
                    height: height * (40 / 844),
                    fit: BoxFit.cover,
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.only(
                      bottom: height * 0.04,
                      right: width * 0.07,
                    ),
                    child: Container(
                      width: 11,
                      height: 11,
                      decoration: const BoxDecoration(
                        color: Color(0xffED4141),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      ),
      title:  Padding(
                    padding:  EdgeInsets.only(
                      top: height*(30/844),
                      right: width*(52.19/390)
                    ),
                    child: Row(
                      children: [
                          Text(
                            "80",
                            style: TextStyle(
                                   fontSize: 20,
                                   fontWeight: FontWeight.w700,
                                   color: Colors.orange
                                   ,
                            ),
                          ),
                          SizedBox(width: width*(13/390)),
                            Image.asset(
                     "assets/images/headphones.png", 
                      width: width*(28/390),
                      height:height *(28/844),
                          ),
                          
                      
                       Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      width: 0.5,
                      height: height*(45.28/844),
                     color: Color(0xff9FCAD7),
                                 ),
                    
                                  Text( 
                        "150",
                        style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                        color: Color(0xffffffff),
                      ),),
                    
                      SizedBox(width: width*(13/390)),
                      
                      Image.asset("assets/images/feathers.png",
                      width: width*(22/390),
                      height: height*(29.76/844),
                      ),
                    
                        
                    ],
                    ),
                  ),
    ),
    body: Column(
      children: [
        Expanded(
          child: Padding(
            padding:  EdgeInsets.only(
              top: height*(40/844),
            ),
            child: ListView.builder(
              itemCount: 10,
              
              itemBuilder: (context,index){
                return  Padding(
                  padding:  EdgeInsets.only(
                    left: width*(20/390),
                    right: width*(20/390),
                    bottom: height*(15/844),
                  ),
                  child: Container(
                  width: width*(350/390),
                  height: height*(198/844),
                  
                  decoration: BoxDecoration(
                    color: Color(0xffE9FCFF),
                    border: Border.all(color: Color(0xff9FCAD7)),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(color: Color(0xff0000001F).withOpacity(0.12),
                      blurRadius: 10,
                      offset: Offset(0, 4))
                    ]
                  ),
                  child:Row(
                  
                    children: [
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: height*(13.28/844),
                           right: width*(29/390)
                          ),
                          child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Row(
                              children: [
                              RichText(
                                  textDirection: TextDirection.rtl, 
                                  text: const TextSpan(
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      
                                    ),
                                    children: <TextSpan>[
                                      TextSpan(text: '80', style: TextStyle(color: Color(0xff006B7A),decoration: TextDecoration.underline),),
                                      TextSpan(text: 'تسميعة', style: TextStyle(color: Color(0xff006B7A))),
                                      TextSpan(text: 'ب', style: TextStyle(color: Color(0xff006B7A))),
                                      TextSpan(text: '500', style: TextStyle(color: Color(0xffF4A72C))),
                              ],
                               
                                  ),
                                ),
                              ]
                             ),
                             Padding(
                               padding: EdgeInsets.only(
                                top: height*(17/844),
                               ),
                               child: Row(
                                children: [
                                  Image.asset("assets/images/book(6).png",
                                  width: width*(18/390),
                                  height:height *(22.5/844),
                                  ),
                                 SizedBox(width: width*(8/390),),
                                  Text("كتاب رياض الصالحين",
                                  style: TextStyle(
                                    color: Color(0xff006B7A),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500))
                                ],
                               ),
                             ),
                        
                             Padding(
                               padding:  EdgeInsets.only(top: height*(24/844),
                               ),
                               child: InkWell(
                                onTap: () {
                                  
                                },
                                 child: Container(
                                  width: width*(160/390),
                                  height: height*(40/844),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    gradient: LinearGradient(colors: [
                                      Color(0xff34B2C4),
                                      Color(0xff088A9D),
                                    ],
                                    begin: Alignment.topRight,
                                    end:  Alignment.bottomLeft,
                                    ),
                                    
                                  ),
                                  child: Center(
                                    child: Text("تفعيل الباقة",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xffffffff)),),
                                  ),
                                 ),
                               ),
                             )
                          ],
                        ),
                        ),
                      ),

                       Padding(
                         padding:  EdgeInsets.only(
                          top:height*(13.28/844) ,
                          right: width*(10.3/390),
                         ),
                        child:
                          Column(
                            
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                             Stack(
                                children: [
                                  Image.asset("assets/images/Vector11.png",
                                  width: width*(128.97/360),
                                  height: height*(171.24/844),
                                  ),
                          
                                  Positioned(
                                    bottom: 10,
                                    left: 23,
                                    child: Image.asset("assets/images/stack-of-books1.png",
                                  width: width*(80/390),
                                  height: height*(80/844),
                                  
                                  ), 
                                  ),
                                  Positioned(
                                    top: 19,
                                    left: 20,
                                    child: Image.asset("assets/images/headphones2.png")),
                         
                                    Positioned(
                                      top:10 ,
                                      left: 110,
                                      child: Image.asset("assets/images/Group121.png",
                                      
                                      ))
                                ],
                              ), 
                            ],
                          ),
                       ),
                     
                    ],
                  )
                          ),
                );
            
              },
              
            ),
          ),
        ),
      ],
    ), 
  ),

    );
 
  }
}