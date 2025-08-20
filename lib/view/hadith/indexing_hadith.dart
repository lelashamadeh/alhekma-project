import 'package:alhekmah/view/Listeningandrecordinghadith/repetition1_page.dart';
import 'package:alhekmah/view/hadith/bloc/bloc.dart';
import 'package:alhekmah/view/hadith/bloc/event.dart';
import 'package:alhekmah/view/hadith/bloc/state.dart';
import 'package:alhekmah/view/type/drawer.dart';
import 'package:alhekmah/voice_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IndexingHadithPage extends StatefulWidget {
  final int bookId;

  const IndexingHadithPage({super.key, required this.bookId});

  @override
  State<IndexingHadithPage> createState() => _IndexingHadithPageState();
}

class _IndexingHadithPageState extends State<IndexingHadithPage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<HadithBloc>(
      context,
    ).add(FetchHadithsForBook(bookId: widget.bookId));
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height; //844
    double width = MediaQuery.sizeOf(context).width; //390

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xff088395),
          leading: Builder(
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(right: width * (8 / 360)),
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
            },
          ),
          title: BlocBuilder<HadithBloc, HadithState>(
 builder: (context, state) {
 String bookTitle = "الأحاديث";
if (state is HadithLoaded && state.hadiths.isNotEmpty) {
 }
         return Text(
            bookTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xffDADADA),
            ),
          );
 }
        ),
        ),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: height * (48 / 844)),
                child: BlocBuilder<HadithBloc, HadithState>(
                  builder: (context, state) {
                    if (state is HadithLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is HadithLoaded) {
                        print('بيانات الحديث الأول: ${state.hadiths.first}');
                      return ListView.builder(
                        itemCount: state.hadiths.length,
                        itemBuilder: (context, index) {
                          final hadith = state.hadiths[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              left: width * (10 / 390),
                              right: width * (10 / 390),
                              bottom: height * (14 / 844),
                            ),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(context,
                                 MaterialPageRoute(builder: (context) => Repetition1Page(
                               // hadith:hadith,

                                 )));
                              },
                              child: Container(
                                width: width * (370 / 390),
                                height: height * (59 / 844),
                                decoration: BoxDecoration(
                                  color: const Color(0xffE9FCFF),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xff9FCAD7),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xff0000001F,
                                      ).withOpacity(0.12),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                     hadith['title'] ?? 'عنوان الحديث غير متوفر',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xff115C7B),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    } else if (state is HadithError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }
                    return const Center(child: Text("لا توجد أحاديث لعرضها."));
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
