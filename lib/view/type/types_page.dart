
import 'package:alhekmah/view/hadith/indexing_hadith.dart';
import 'package:alhekmah/view/type/bloc/bloc.dart';
import 'package:alhekmah/view/type/bloc/event.dart';
import 'package:alhekmah/view/type/bloc/state.dart';
import 'package:alhekmah/view/type/drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TypesPage extends StatefulWidget {
  const TypesPage({super.key});

  @override
  State<TypesPage> createState() => _TypesPageState();
}

class _TypesPageState extends State<TypesPage> {
   @override
  void initState() {
    super.initState();
     BlocProvider.of<BooksBloc>(context).add(FetchBooks());

  }
  @override
  Widget build(BuildContext context) {
     double height=MediaQuery.sizeOf(context).height; //844
     double width=MediaQuery.sizeOf(context).width; //390
    
 return Directionality(
  textDirection: TextDirection.rtl,
  child: Scaffold(
    drawer: Drawerscreen(),
    appBar: AppBar(
      backgroundColor: const Color(0xff088395),
      leading: Builder(
        builder: (context) {
          return Padding(
            padding:  EdgeInsets.only(
              right: width*(8/360),
            ),
            child: InkWell(
              onTap: () {
               Scaffold.of(context).openDrawer();
              },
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
            ),
          );
        }
      ),
      title: Text(
        "المقررات",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xffDADADA),
        ),
      ),
    ),
    body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: height * (74 / 844),
                ),
                child: BlocBuilder<BooksBloc, BooksState>(
                  builder: (context, state) {
                    if (state is BooksLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is BooksLoaded) {
                      return ListView.builder(
                        itemCount: state.books.length,
                        itemBuilder: (context, index) {
                          final book = state.books[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              left: width * (45 / 390),
                              right: width * (45 / 390),
                              bottom: height * (30 / 844),
                            ),
                            child: Container(
                              width: width * (300 / 390),
                              height: height * (160 / 844),
                              decoration: BoxDecoration(
                                color: const Color(0xffE9FCFF),
                                border: Border.all(color: const Color(0xff9FCAD7)),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xff0000001F).withOpacity(0.12),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: InkWell(
                                onTap: () {
                                  
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => IndexingHadithPage(bookId: book.id,)),
                                  );
                                },
                                child: Center(
                                  child: Text(
                                    book.title?? "لا يتوفر العنوان",
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff088395),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    } else if (state is BooksError) {
                      return Center(
                        child: Text(state.message, style: const TextStyle(color: Colors.red)),
                      );
                    }
                    return const Center(child: Text("لا يوجد بيانات لعرضها"));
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