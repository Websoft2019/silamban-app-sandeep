// import 'dart:convert';

// import 'package:dotted_border/dotted_border.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:loading_animation_widget/loading_animation_widget.dart';
// import 'package:provider/provider.dart';
// import 'package:scoring_game/helpers/api_request.dart';
// import 'package:scoring_game/model/All_Campaign/all_campaign_model.dart';
// import 'package:scoring_game/model/Group/group_model.dart';
// import 'package:scoring_game/providers/auth_provider.dart';
// import 'package:scoring_game/utils.dart';

// import '../model/Score/playerorscore_model.dart';

// class Solo_Score_UI extends StatefulWidget {
//   final Player player;
//   final Group group;
//   final Campaign campaign;

//   const Solo_Score_UI({
//     Key? key,
//     required this.player,
//     required this.campaign,
//     required this.group,
//   }) : super(key: key);

//   @override
//   State<Solo_Score_UI> createState() => _Solo_Score_UIState();
// }

// class _Solo_Score_UIState extends State<Solo_Score_UI> {
//   double score = 0;
//   bool isSendingAPIRequest = false;
//   bool isCheckingFinish = false;
//   String judgeType = '';

//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }

//   Future<void> checkIfFinishReady() async {
//     try {
//       setState(() {
//         isCheckingFinish = true;
//       });

//       var response = await http.post(
//         Uri.parse("${APIRequest.baseURL}/finish"),
//         headers: APIRequest.defaultHeaders,
//         body: jsonEncode({
//           "player_id": widget.player.id,
//           "group_id": widget.group.id,
//         }),
//       );

//       if (response.statusCode == 200) {
//         Map<String, dynamic> responseData = json.decode(response.body);
//         if (bool.parse(responseData['status'].toString())) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Game finished successfully.")),
//           );
//           setState(() {
//             widget.player.round;
//           });
//         } else {
//           throw Exception("Game is not yet finished.");
//         }
//       } else {
//         throw Exception("Error Fetching Data: ${response.body}");
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
//     } finally {
//       setState(() {
//         isCheckingFinish = false;
//       });
//     }
//   }

//   Future<void> fetchData() async {
//     try {
//       setState(() {
//         isSendingAPIRequest = true;
//       });

//       var response = await http.get(
//         Uri.parse(
//             "${APIRequest.baseURL}/score/${widget.player.id}/${widget.group.id}"),
//         headers: APIRequest.defaultHeaders,
//       );

//       if (response.statusCode == 200) {
//         Map<String, dynamic> responseData = json.decode(response.body);
//         setState(() {
//           score = double.parse(responseData['data']['totalScore'].toString());
//           judgeType = responseData['data']['judgeType'];
//         });
//       } else {
//         throw Exception("Error Fetching Data.");
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
//     } finally {
//       setState(() {
//         isSendingAPIRequest = false;
//       });
//     }
//   }

//   Future<void> changeScore({bool toIncrease = true}) async {
//     Map<String, dynamic> data = {
//       "group_id": widget.group.id,
//       "player_id": widget.player.id,
//       "add": toIncrease,
//     };

//     try {
//       setState(() {
//         isSendingAPIRequest = true;
//       });

//       var response = await http.post(
//         Uri.parse("${APIRequest.baseURL}/score"),
//         headers: APIRequest.defaultHeaders,
//         body: jsonEncode(data),
//       );

//       if (response.statusCode == 201) {
//         print("Score updated successfully.");
//       } else {
//         throw Exception("Failed to update score: ${response.reasonPhrase}");
//       }

//       await fetchData();
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
//     } finally {
//       setState(() {
//         isSendingAPIRequest = false;
//       });
//     }
//   }

//   Future<void> sendCardRequest(String cardType) async {
//     try {
//       var response = await http.post(
//         Uri.parse("${APIRequest.baseURL}/card"),
//         headers: APIRequest.defaultHeaders,
//         body: jsonEncode({
//           "player_id": widget.player.id,
//           "group_id": widget.group.id,
//           //  "red": true,
//           // "red":true,
//           // "yellow2":true,
//         }),
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("$cardType card issued successfully.")),
//         );
//       } else {
//         throw Exception(
//             "Failed to issue $cardType card: ${response.reasonPhrase}");
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;

//     Color playerColor = Colors.white;
//     if (widget.group.type == 'double') {
//       playerColor = widget.player.color == 'red' ? Colors.red : Colors.blue;
//     }

//     return Scaffold(
//       backgroundColor: AppColor.primaryColor,
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(10, 45, 10, 10),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               IconButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 icon: const Icon(
//                   Icons.arrow_back_ios,
//                   color: TextColor.primaryColor,
//                   size: 40,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
//                 child: Container(
//                   width: size.width,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     color: AppColor.secondaryColor,
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(12.0),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             const CircleAvatar(
//                               backgroundColor: TextColor.primaryColor,
//                               radius: 22,
//                               backgroundImage: AssetImage("assets/player.png"),
//                             ),
//                             const SizedBox(width: 15),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 RichText(
//                                   text: TextSpan(
//                                     children: [
//                                       const TextSpan(
//                                         text: 'Name : ',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 15,
//                                           color: TextColor.primaryColor,
//                                         ),
//                                       ),
//                                       TextSpan(
//                                         text: widget.player.name,
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           color: TextColor.primaryColor,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 RichText(
//                                   text: TextSpan(
//                                     children: [
//                                       const TextSpan(
//                                         text: 'Age : ',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 15,
//                                           color: TextColor.primaryColor,
//                                         ),
//                                       ),
//                                       TextSpan(
//                                         text: widget.player.age.toString(),
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           color: TextColor.primaryColor,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 RichText(
//                                   text: TextSpan(
//                                     children: [
//                                       const TextSpan(
//                                         text: 'Type : ',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 15,
//                                           color: TextColor.primaryColor,
//                                         ),
//                                       ),
//                                       TextSpan(
//                                         text: widget.group.type,
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           color: TextColor.primaryColor,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             const Text(
//                               "Judge",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 color: TextColor.primaryColor,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             Consumer<AuthProvider>(
//                               builder: (context, authProvider, child) {
//                                 return Column(
//                                   children: [
//                                     Text(
//                                       authProvider.userSession!.email,
//                                       style: const TextStyle(
//                                         fontSize: 14,
//                                         color: TextColor.primaryColor,
//                                       ),
//                                     ),
//                                     Text(
//                                       authProvider.userSession!.name,
//                                       style: const TextStyle(
//                                         fontSize: 14,
//                                         color: TextColor.primaryColor,
//                                       ),
//                                     ),
//                                   ],
//                                 );
//                               },
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
//                 child: DottedBorder(
//                   color: TextColor.primaryColor,
//                   strokeWidth: 1,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),
//                         child: Text(
//                           judgeType == 'senior'
//                               ? "Drop Stick and out of court"
//                               : "Power,Speed,Balance,Focus",
//                           style: const TextStyle(
//                             color: TextColor.primaryColor,
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Padding(
//                           padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 children: [
//                                   Container(
//                                     height: size.height * 0.06,
//                                     width: size.width * 0.08,
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         color: playerColor,
//                                         border: Border.all(
//                                           color: TextColor.primaryColor,
//                                           width: 1,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(width: 10),
//                                   if (widget.group.type == 'double')
//                                     Text(
//                                       "Round : ${widget.player.round}",
//                                       style: const TextStyle(
//                                         fontSize: 25,
//                                         fontWeight: FontWeight.bold,
//                                         color: TextColor.primaryColor,
//                                       ),
//                                     ),
//                                 ],
//                               ),
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   GestureDetector(
//                                     onTap: () {
//                                       sendCardRequest("Yellow 1");
//                                     },
//                                     child: Container(
//                                       height: size.height * 0.06,
//                                       width: size.width * 0.05,
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           color: Colors.yellow,
//                                           border: Border.all(
//                                             color: TextColor.primaryColor,
//                                             width: 1,
//                                           ),
//                                         ),
//                                         child: Center(
//                                           child: Text(
//                                             "Yellow 1",
//                                             style: TextStyle(
//                                               color: Colors.black,
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(width: 10),
//                                   GestureDetector(
//                                     onTap: () {
//                                       sendCardRequest("Yellow 2");
//                                     },
//                                     child: Container(
//                                       height: size.height * 0.06,
//                                       width: size.width * 0.05,
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           color: Colors.yellow,
//                                           border: Border.all(
//                                             color: TextColor.primaryColor,
//                                             width: 1,
//                                           ),
//                                         ),
//                                         child: Center(
//                                           child: Text(
//                                             "Yellow 2",
//                                             style: TextStyle(
//                                               color: Colors.black,
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(width: 10),
//                                   GestureDetector(
//                                     onTap: () {
//                                       sendCardRequest("Red");
//                                     },
//                                     child: Container(
//                                       height: size.height * 0.06,
//                                       width: size.width * 0.05,
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           color: Colors.red,
//                                           border: Border.all(
//                                             color: TextColor.primaryColor,
//                                             width: 1,
//                                           ),
//                                         ),
//                                         child: Center(
//                                           child: Text(
//                                             "Red",
//                                             style: TextStyle(
//                                               color: Colors.black,
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         height: size.height * 0.74,
//                         width: size.width * 0.99,
//                         child: Center(
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: TextColor.primaryColor,
//                               border: Border.all(
//                                 color: TextColor.primaryColor,
//                                 width: 1,
//                               ),
//                             ),
//                             height: size.height * 0.5,
//                             width: size.width * 0.8,
//                             child: Stack(
//                               children: [
//                                 Positioned.fill(
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       GestureDetector(
//                                         onTap: () =>
//                                             changeScore(toIncrease: false),
//                                         child: Container(
//                                           height: size.height * 0.5,
//                                           width: size.width * 0.3,
//                                           color: AppColor.secondaryColor,
//                                           child: Center(
//                                             child: Container(
//                                               height: size.height * 0.05,
//                                               width: size.width * 0.15,
//                                               color: Colors.black,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       Text(
//                                         score.toStringAsFixed(2),
//                                         style: const TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           color: AppColor.primaryColor,
//                                           fontSize: 40,
//                                         ),
//                                       ),
//                                       GestureDetector(
//                                         onTap: () =>
//                                             changeScore(toIncrease: true),
//                                         child: Container(
//                                           height: size.height * 0.5,
//                                           width: size.width * 0.3,
//                                           color: AppColor.secondaryColor,
//                                           child: const Center(
//                                             child: Text(
//                                               "+",
//                                               textAlign: TextAlign.center,
//                                               style: TextStyle(
//                                                 color: AppColor.primaryColor,
//                                                 fontWeight: FontWeight.bold,
//                                                 fontSize: 150,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 if (isSendingAPIRequest)
//                                   Align(
//                                     alignment: Alignment.bottomCenter,
//                                     child: Transform.translate(
//                                       offset: Offset(0, size.width * 0.006),
//                                       child: LoadingAnimationWidget
//                                           .staggeredDotsWave(
//                                         color: Colors.grey,
//                                         size: size.width * 0.05,
//                                       ),
//                                     ),
//                                   ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Align(
//                 alignment: Alignment.bottomRight,
//                 child: ElevatedButton(
//                   onPressed: () => showDialog(
//                     context: context,
//                     builder: (BuildContext context) => AlertDialog(
//                       title: const Text('Finish Game'),
//                       content: const Text("Are you sure you want to finish?"),
//                       actions: [
//                         TextButton(
//                           onPressed: checkIfFinishReady,
//                           child: const Text('Yes'),
//                         ),
//                         TextButton(
//                           onPressed: () => Navigator.pop(context),
//                           child: const Text('No'),
//                         ),
//                       ],
//                     ),
//                   ),
//                   child: !isCheckingFinish
//                       ? const Text(
//                           "Finish",
//                           style: TextStyle(
//                             fontSize: 20,
//                             color: Colors.black,
//                           ),
//                         )
//                       : const CupertinoActivityIndicator(
//                           color: Colors.black,
//                         ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:scoring_game/helpers/api_request.dart';
import 'package:scoring_game/model/All_Campaign/all_campaign_model.dart';
import 'package:scoring_game/model/Group/group_model.dart';
import 'package:scoring_game/providers/auth_provider.dart';
import 'package:scoring_game/utils.dart';

import '../model/Score/playerorscore_model.dart';

class Solo_Score_UI extends StatefulWidget {
  final Player player;
  final Group group;
  final Campaign campaign;

  const Solo_Score_UI({
    Key? key,
    required this.player,
    required this.campaign,
    required this.group,
  }) : super(key: key);

  @override
  State<Solo_Score_UI> createState() => _Solo_Score_UIState();
}

class _Solo_Score_UIState extends State<Solo_Score_UI> {
  double score = 0;
  bool isSendingAPIRequest = false;
  bool isCheckingFinish = false;
  String judgeType = '';

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> checkIfFinishReady() async {
    try {
      setState(() {
        isCheckingFinish = true;
      });

      var response = await http.post(
        Uri.parse("${APIRequest.baseURL}/finish"),
        headers: APIRequest.defaultHeaders,
        body: jsonEncode({
          "player_id": widget.player.id,
          "group_id": widget.group.id,
        }),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = json.decode(response.body);
        if (bool.parse(responseData['status'].toString())) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Game finished successfully.")),
          );
          setState(() {
            widget.player.round;
          });
        } else {
          throw Exception("Game is not yet finished.");
        }
      } else {
        throw Exception("Error Fetching Data: ${response.body}");
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
    } finally {
      setState(() {
        isCheckingFinish = false;
      });
    }
  }

  Future<void> fetchData() async {
    try {
      setState(() {
        isSendingAPIRequest = true;
      });

      var response = await http.get(
        Uri.parse(
            "${APIRequest.baseURL}/score/${widget.player.id}/${widget.group.id}"),
        headers: APIRequest.defaultHeaders,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = json.decode(response.body);
        setState(() {
          score = double.parse(responseData['data']['totalScore'].toString());
          judgeType = responseData['data']['judgeType'];
        });
      } else {
        throw Exception("Error Fetching Data.");
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
    } finally {
      setState(() {
        isSendingAPIRequest = false;
      });
    }
  }

  Future<void> changeScore({bool toIncrease = true}) async {
    Map<String, dynamic> data = {
      "group_id": widget.group.id,
      "player_id": widget.player.id,
      "add": toIncrease,
    };

    try {
      setState(() {
        isSendingAPIRequest = true;
      });

      var response = await http.post(
        Uri.parse("${APIRequest.baseURL}/score"),
        headers: APIRequest.defaultHeaders,
        body: jsonEncode(data),
      );

      if (response.statusCode == 201) {
        print("Score updated successfully.");
      } else {
        throw Exception("Failed to update : ${response.reasonPhrase}");
      }

      await fetchData();
    }
    // catch (e) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(content: Text("Cannot update Score: ${e.toString()}")));
    // }

    catch (e) {
      print("Error: ${e.toString()}");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Cannot update score",
            style: TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.white,
          margin: EdgeInsets.symmetric(horizontal: 20),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      );
    } finally {
      setState(() {
        isSendingAPIRequest = false;
      });
    }
  }

  Future<void> sendCardRequest(String cardType) async {
    Map<String, dynamic> body = {
      "player_id": widget.player.id,
      "group_id": widget.group.id,
    };

    if (cardType == "Yellow 1") {
      body["yellow1"] = true;
    } else if (cardType == "Yellow 2") {
      body["yellow2"] = true;
    } else if (cardType == "Red") {
      body["red"] = true;
    }

    try {
      var response = await http.post(
        Uri.parse("${APIRequest.baseURL}/card"),
        headers: APIRequest.defaultHeaders,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$cardType card issued successfully.")),
        );
      } else {
        throw Exception(
            "Failed to issue $cardType card: ${response.reasonPhrase}");
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    Color playerColor = Colors.white;
    if (widget.group.type == 'double') {
      playerColor = widget.player.color == 'red' ? Colors.red : Colors.blue;
    }

    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 45, 10, 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: TextColor.primaryColor,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
                child: Container(
                  width: size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColor.secondaryColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: TextColor.primaryColor,
                              radius: 22,
                              backgroundImage: AssetImage("assets/player.png"),
                            ),
                            const SizedBox(width: 15),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      const TextSpan(
                                        text: 'Name : ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: TextColor.primaryColor,
                                        ),
                                      ),
                                      TextSpan(
                                        text: widget.player.name,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: TextColor.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      const TextSpan(
                                        text: 'Age : ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: TextColor.primaryColor,
                                        ),
                                      ),
                                      TextSpan(
                                        text: widget.player.age.toString(),
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: TextColor.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      const TextSpan(
                                        text: 'Type : ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: TextColor.primaryColor,
                                        ),
                                      ),
                                      TextSpan(
                                        text: widget.group.type,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: TextColor.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              "Judge",
                              style: TextStyle(
                                fontSize: 15,
                                color: TextColor.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Consumer<AuthProvider>(
                              builder: (context, authProvider, child) {
                                return Column(
                                  children: [
                                    Text(
                                      authProvider.userSession!.email,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: TextColor.primaryColor,
                                      ),
                                    ),
                                    Text(
                                      authProvider.userSession!.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: TextColor.primaryColor,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
                child: DottedBorder(
                  color: TextColor.primaryColor,
                  strokeWidth: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),
                        child: Text(
                          judgeType == 'senior'
                              ? "Drop Stick and out of court"
                              : "Power,Speed,Balance,Focus",
                          style: const TextStyle(
                            color: TextColor.primaryColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: size.height * 0.06,
                                    width: size.width * 0.08,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: playerColor,
                                        border: Border.all(
                                          color: TextColor.primaryColor,
                                          width: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  if (widget.group.type == 'double')
                                    Text(
                                      "Round : ${widget.player.round}",
                                      style: const TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color: TextColor.primaryColor,
                                      ),
                                    ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      sendCardRequest("Yellow 1");
                                    },
                                    child: Container(
                                      height: size.height * 0.06,
                                      // width: size.width * 0.05,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.yellow,
                                          border: Border.all(
                                            color: TextColor.primaryColor,
                                            width: 1,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Yellow 1",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  GestureDetector(
                                    onTap: () {
                                      sendCardRequest("Yellow 2");
                                    },
                                    child: Container(
                                      height: size.height * 0.06,

                                      //   width: size.width * 0.05,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.yellow,
                                          border: Border.all(
                                            color: TextColor.primaryColor,
                                            width: 1,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Yellow 2",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  GestureDetector(
                                    onTap: () {
                                      sendCardRequest("Red");
                                    },
                                    child: Container(
                                      height: size.height * 0.06,
                                      // width: size.width * 0.05,
                                      //   width: size.width * 0.05,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          border: Border.all(
                                            color: TextColor.primaryColor,
                                            width: 1,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Red",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: size.height * 0.74,
                        width: size.width * 0.99,
                        child: Center(
                          child: Container(
                            decoration: BoxDecoration(
                              color: TextColor.primaryColor,
                              border: Border.all(
                                color: TextColor.primaryColor,
                                width: 1,
                              ),
                            ),
                            height: size.height * 0.5,
                            width: size.width * 0.8,
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GestureDetector(
                                        onTap: () =>
                                            changeScore(toIncrease: false),
                                        child: Container(
                                          height: size.height * 0.5,
                                          width: size.width * 0.3,
                                          color: AppColor.secondaryColor,
                                          child: Center(
                                            child: Container(
                                              height: size.height * 0.05,
                                              width: size.width * 0.15,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Text(
                                        score.toStringAsFixed(2),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.primaryColor,
                                          fontSize: 40,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () =>
                                            changeScore(toIncrease: true),
                                        child: Container(
                                          height: size.height * 0.5,
                                          width: size.width * 0.3,
                                          color: AppColor.secondaryColor,
                                          child: Center(
                                            child: Text(
                                              "+",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color: AppColor.primaryColor,
                                                fontWeight: FontWeight.bold,
                                                fontSize: size.width * 0.18,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isSendingAPIRequest)
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Transform.translate(
                                      offset: Offset(0, size.width * 0.006),
                                      child: LoadingAnimationWidget
                                          .staggeredDotsWave(
                                        color: Colors.grey,
                                        size: size.width * 0.05,
                                      ),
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
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: const Text('Finish Game'),
                      content: const Text("Are you sure you want to finish?"),
                      actions: [
                        TextButton(
                          onPressed: checkIfFinishReady,
                          child: const Text('Yes'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('No'),
                        ),
                      ],
                    ),
                  ),
                  child: !isCheckingFinish
                      ? const Text(
                          "Finish",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        )
                      : const CupertinoActivityIndicator(
                          color: Colors.black,
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
