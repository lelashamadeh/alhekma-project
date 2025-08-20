import 'package:alhekmah/view/listiningpackages/bouquet_page.dart';
import 'package:flutter/material.dart';


class Drawerscreen extends StatelessWidget {
  const Drawerscreen({Key? key}) : super(key: key);

  
  Widget _buildDrawerItem({
    required leading,
    required String text,
    required GestureTapCallback onTap,
    // required Color iconColor,
    // double? iconSize,
     
  }) {
    return ListTile(
      leading:leading,
      // Icon(icon, color: iconColor,size: iconSize,),
      title: Text(
        text,
        style:  TextStyle(
         
          fontSize: 16,
          fontWeight:FontWeight.w600
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
   
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    return Drawer(
     
      width: width * 0.75,
       backgroundColor: Colors.transparent,
      child: Padding(
        padding:  EdgeInsets.only(
          top: height*(47/844)
        ),
        child: Column(
          children: <Widget>[
            Container(
            width: width*(298/390),
            height: height*(270/844),
              color:  Color(0xFF088395),
              padding:  EdgeInsets.only(
                top: height*(53/844),
               ),
              child: Column(
               // mainAxisAlignment: MainAxisAlignment.start,
               
                children: [
                 Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Align(
                     // alignment: Alignment.centerRight,
                      child: Image.asset(
                        "assets/images/profile-user1.png",
                        width: width * (65 / 390),
                        height: height * (65 / 844),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ]
                 ),
                  SizedBox(height: height*(3/844)),
                  Text(
                    'مريم حسين',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: height*(5/844)),
                  Text(
                    '+963-9585-645-875',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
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
                                   color: Colors.white,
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
                   
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.white,
                child: Padding(
                  padding:  EdgeInsets.only(
                    top: height*(95/844)
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          children: [
                            _buildDrawerItem(
                              leading: Padding(
                                padding:  EdgeInsets.only(
                                      right: width*(20/390),
                                ),
                                child: Stack(
                                  children:[
                                     Container(
                                    width: width*(22/390),
                                    height: height*(21.5/844),
                                    decoration: BoxDecoration(
                                     
                                  
                                    ),
                                    child: Image.asset("assets/images/bell1.png",
                                    fit: BoxFit.contain,),
                                  ),
                                    Positioned(
                                       top: 0,
                                       right: 0,
                                      child: Container(
                                      width: width * (10/390), 
                                      height: height * (10/844),
                                       decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xffED4141)
                                       ),
                                                          ),
                                                       ),
                                                         Positioned(
                                      bottom: 0,
                                      left: 8.5,
                                      
                                      child: Center(
                                        child: Container(
                                          width: width * (4/ 390), 
                                          height: height * (6 / 844), 
                                          decoration: BoxDecoration(
                                            color: Color(0xff5A5953), 
                                            borderRadius: BorderRadius.circular(50), 
                                          ),
                                         
                                          ),
                                      ),),
                                  ]
                                ),
                              ),
                              
                              
                              text: 'الإشعارات',
                              onTap: () {
                               
                                Navigator.pop(context);
                              },
                            ),
                           // SizedBox(height: height*(27/844),),
                            _buildDrawerItem(
                              leading:Padding(
                                padding:   EdgeInsets.only(
                                      right: width*(20/390),),
                                child: Stack(
                                     children: [
                                       InkWell(
                                        onTap: () {
                                          Navigator.push(context,
                                           MaterialPageRoute(builder: (context)=>BouquetPage()));
                                        },
                                         child: Container(
                                          width: width * (22 / 390),
                                          height: height * (21.5 / 844),
                                          child: Image.asset(
                                            "assets/images/headphone-symbol.png",
                                             fit: BoxFit.contain,
                                            ),
                                          ),
                                       ),
                                
                                    
                                     Positioned(
                                       top: 0,
                                       right: 0,
                                      child: Container(
                                      width: width * (15/390), 
                                      height: height * (15/844),
                                       child: Image.asset(
                                          "assets/images/discount1.png",
                                               fit: BoxFit.contain,
                                  ),
                                                          ),
                                                       ),
                                                    ],
                                                      ),
                              ),
                              
                              text: 'باقات التسميع',
                              onTap: () {
                                Navigator.pop(context);
                              },
                            ),
        
                            SizedBox(height: height*(40/844),),
        
                            Padding(
                              padding: EdgeInsets.only(
                                left: width*(23/390),
                                right: width*(23/390)
                              ),
                              child: Divider(
                                thickness: 0.5,
                                color: Color(0xff8F8D7D),
                              ),
                            ),
        
                            SizedBox(height: height*(40/844),),
        
                            _buildDrawerItem(
                              leading: Padding(
                                padding:  EdgeInsets.only(
                                      right: width*(20/390),),
                                child: Container(
                                  width: width*(22/390),
                                  height: height*(21.5/844),
                                  decoration: BoxDecoration(
                                   
                                
                                  ),
                                  child: Image.asset("assets/images/key1.png",
                                  fit: BoxFit.contain,),
                                ),
                              ),
                              
                              text: 'إعادة تعيين كلمة المرور',
                              onTap: () {
                     
                                Navigator.pop(context);
                              },
                            ),
                             //SizedBox(height: height*(26/844),),
                      _buildDrawerItem(
                        leading: Padding(
                          padding:  EdgeInsets.only(
                             right: width*(20/390),),
                          child: Container(
                                width: width*(22/390),
                                height: height*(21.5/844),
                                decoration: BoxDecoration(
                                 
                                ),
                                child: Image.asset("assets/images/logout1.png",
                                fit: BoxFit.contain,),
                              ),
                        ),
                        // icon: Icons.logout,
                        // iconColor: Color(0xff5A5953),
                        //     iconSize: width*(20/390),
                        text: 'تسجيل الخروج',
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                          ],
                        ),
                        
                      ),
                     
                      //const SizedBox(height: 20),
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