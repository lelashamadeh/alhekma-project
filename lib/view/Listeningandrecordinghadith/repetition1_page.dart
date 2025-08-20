
import 'package:alhekmah/view/Listeningandrecordinghadith/bloc/bloc.dart';
import 'package:alhekmah/view/Listeningandrecordinghadith/bloc/event.dart';
import 'package:alhekmah/view/Listeningandrecordinghadith/bloc/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Repetition1Page extends StatefulWidget {

//  final Map<String, dynamic> hadith;
 const  Repetition1Page({super.key});

  @override
  State<Repetition1Page> createState() => _Repetition1PageState();
}

class _Repetition1PageState extends State<Repetition1Page> {
  bool showSimilarityResult = false;

  String? resultText; 
  double? similarity; 
  bool isRecording = false; 

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height; // 844
    double width = MediaQuery.sizeOf(context).width; // 390

    final voiceBloc = context.read<VoiceBloc>();

    return Scaffold(
      body: BlocConsumer<VoiceBloc, VoiceState>(
        listener: (context, state) {
          if (state is VoiceSuccess) {
            setState(() {
              resultText = state.transcribedText;
              similarity = state.similarity;
              isRecording = false;
              showSimilarityResult = true;
            });
          } else if (state is VoiceFailure) {
            setState(() {
              isRecording = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          } else if (state is VoiceRecording) {
            setState(() {
              isRecording = true;
              showSimilarityResult = false;
            });
          } else if (state is VoiceInitial) {
            setState(() {
              isRecording = false;
              showSimilarityResult = false;
            });
          }
        },
        builder: (context, state) {
        //  bool isListeningSectionVisible = state is VoiceRecording;

          return Column(
            children: [
              Container(
                width: width,
                height: height * (52 / 844),
                decoration: BoxDecoration(
                  color: Color(0xff088395),
                ),
              ),
              Container(
                width: width,
                height: height * (72 / 844),
                decoration: BoxDecoration(
                  color: Color(0xff088395),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xff00000040).withOpacity(0.25),
                      spreadRadius: 0,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      spreadRadius: 0,
                      blurRadius: 5,
                      offset: const Offset(0, -0),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.only(right: width * (18 / 360)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(right: width * (16 / 360)),
                        child: Text(
                          "حديث النيات",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                      Stack(clipBehavior: Clip.none, children: [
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
                              decoration: BoxDecoration(
                                color: Color(0xffED4141),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        )
                      ]),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * (29 / 360)),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: height * (37 / 844),
                        right: width * (66 / 360),
                      ),
                      child: Container(
                        width: width * (74 / 360),
                        height: height * (35 / 844),
                        decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: width * (9 / 360), right: width * (6 / 360)),
                          child: Row(
                            children: [
                              Image.asset("assets/images/feathers.png"),
                              Padding(
                                padding: EdgeInsets.only(right: width * (7 / 360)),
                                child: Text(
                                  "150",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xffF4862C),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: height * (45 / 844),
                        right: width * (8 / 360),
                      ),
                      child: Text(
                        "!سمّع الحديث النبوي",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff8F8D7D),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: height * (45 / 844)),
                      child: Image.asset("assets/images/Group76.png"),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: height * (23 / 844),
                    left: width * (14 / 360),
                    right: width * (14 / 360)),
                child: Container(
                  width: width * (362 / 360),
                  height: height * (60 / 844),
                  decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          spreadRadius: 0,
                          offset: Offset(0, 4),
                          color: Color(0xff00000026).withOpacity(0.15),
                        ),
                      ]),
                  child: Center(
                    child: Text(
                      "عَنْ أَمِيرِ المُؤمِنينَ أَبي حَفْصٍ عُمَرَ بْنِ الخَطَّابِ",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff61933E),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: height * (11 / 844),
                    left: width * (14 / 360),
                    right: width * (14 / 360)),
                child: SingleChildScrollView(
                  child: Container(
                    width: width * (362 / 360),
                    height: height * (324 / 844),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xffFFFFFF),
                          Color(0xffE2E2E2),
                          Color(0xffFFFFFF),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          spreadRadius: 0,
                          offset: Offset(0, 4),
                          color: Color(0xff00000026).withOpacity(0.15),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        resultText ?? 'لم يتم تحويل النص بعد',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff393939),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: height * (33 / 844),
                  right: width * (30 / 360),
                  left: width * (200 / 360),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        if (resultText == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('لا يوجد نص لتحليل التشابه')),
                          );
                          return;
                        }
                        setState(() {
                          showSimilarityResult = true;
                        });
                      },
                      child: Container(
                        width: width * (160 / 360),
                        height: height * (40 / 844),
                        decoration: BoxDecoration(
                          color: Color(0xffBBBBBB),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            "عرض النتيجة",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffffffff),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (showSimilarityResult && similarity != null)
                      Padding(
                        padding: EdgeInsets.only(top: height * 0.01),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "نسبة التشابه: ",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              '${similarity!.toStringAsFixed(2)}%',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.green[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Builder(
        builder: (context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isRecording)
                Container(
                  height: height * (43 / 844),
                  width: width,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFe0f7fa), Color(0xFFb2ebf2)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child:
                            Text("جاري التسجيل...", style: TextStyle(color: Colors.black, fontSize: 14)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.fiber_manual_record,
                          color: Colors.red,
                          size: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              Container(
                height: height * 0.08,
                decoration: const BoxDecoration(
                  color: Color(0xff088395),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavButton(Icons.arrow_back_ios, "السابق", () {}),
                    _buildNavButton(Icons.headphones, "استماع", () {}),
                    _buildNavButton(Icons.mic, "تسميع", () {
                     final state = voiceBloc.state;
  if (state is VoiceRecording) {
    voiceBloc.add(StopRecordingEvent());
  } else {
    voiceBloc.add(StartRecordingEvent());
  }
                  }          ),
                    _buildNavButton(Icons.arrow_forward_ios, "التالي", (

                    ) {
                      print(similarity);
                    }
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildNavButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          Padding(
            padding: EdgeInsets.only(top: 5),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

