// import 'dart:convert';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:provider/provider.dart';
// import 'package:scoring_game/helpers/api_request.dart';
// import 'package:scoring_game/utils.dart';
// import 'package:scoring_game/view/all_campaign.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../models/user.dart';
// import '../providers/auth_provider.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   bool isTryingToLoadUser = false;
//   bool isLoggingIn = false;
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     tryLogginInFromSavedToken();
//   }

//   Future<void> tryLogginInFromSavedToken() async {
//     try {
//       setState(() {
//         isTryingToLoadUser = true;
//       });
//       var pref = await SharedPreferences.getInstance();
//       String? savedToken = pref.getString("AUTH_TOKEN");
//       if (savedToken == null || savedToken.isEmpty) {
//         print("No previous token found. Stopping.");
//         return;
//       }
//       await APIRequest.setAuthToken(savedToken);
//       await http
//           .get(Uri.parse("${APIRequest.baseURL}/profile"),
//               headers: APIRequest.defaultHeaders)
//           .then((value) {
//         if (value.statusCode == 200) {
//           Provider.of<AuthProvider>(context, listen: false).session =
//               User.fromJson(jsonDecode(value.body)['data']);
//           print('Login successfully');
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) => const Campaign_UI(),
//             ),
//           );
//         }
//       });
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error Fetching User: $e")));
//     } finally {
//       setState(() {
//         isTryingToLoadUser = false;
//       });
//     }
//   }

//   void login(String email, String password) async {
//     try {
//       setState(() {
//         isLoggingIn = true;
//       });

//       // Encode the body to JSON
//       String body = jsonEncode({'email': email, 'password': password});

//       http.Response response = await http.post(
//         Uri.parse('${APIRequest.baseURL}/login'),
//         headers: {'Content-Type': 'application/json'},
//         body: body,
//       );

//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);

//         await APIRequest.setAuthToken(data['data']['access_token']);
//         await tryLogginInFromSavedToken();
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Error Logging in: ${response.body}"),
//           ),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             e.toString(),
//           ),
//         ),
//       );
//     } finally {
//       setState(() {
//         isLoggingIn = false;
//       });
//     }
//   }

//   bool passwordObscure = true;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               color: AppColor.secondaryColor,
//             ),
//           ),
//           Center(
//             child: Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Container(
//                 width: 400,
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: AppColor.primaryColor.withOpacity(0.8),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: SingleChildScrollView(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Container(
//                         alignment: Alignment.center,
//                         child: Image.asset(
//                           "assets/new_logo.png",
//                           height: 85,
//                           width: 185,
//                           fit: BoxFit.contain,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       !isTryingToLoadUser
//                           ? Column(
//                               children: [
//                                 const Text(
//                                   "Jury Login ",
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 25,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 const SizedBox(height: 20),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10),
//                                     border: Border.all(
//                                       color: Colors.white,
//                                       width: 1,
//                                     ),
//                                   ),
//                                   child: TextField(
//                                     style: const TextStyle(color: Colors.white),
//                                     controller: emailController,
//                                     decoration: const InputDecoration(
//                                       prefixIcon: Icon(Icons.email,
//                                           color: Colors.white),
//                                       hintText: 'Email',
//                                       hintStyle: TextStyle(color: Colors.white),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10),
//                                     border: Border.all(
//                                       color: Colors.white,
//                                       width: 1,
//                                     ),
//                                   ),
//                                   child: TextField(
//                                     style: const TextStyle(color: Colors.white),
//                                     controller: passwordController,
//                                     obscureText: passwordObscure,
//                                     decoration: InputDecoration(
//                                       prefixIcon: const Icon(Icons.lock,
//                                           color: Colors.white),
//                                       hintText: 'Password',
//                                       suffixIcon: IconButton(
//                                           onPressed: () {
//                                             setState(() {
//                                               passwordObscure =
//                                                   !passwordObscure;
//                                             });
//                                           },
//                                           icon:
//                                               const Icon(Icons.visibility_off)),
//                                       hintStyle:
//                                           const TextStyle(color: Colors.white),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),
//                                 GestureDetector(
//                                   onTap: !isLoggingIn
//                                       ? () {
//                                           login(
//                                             emailController.text.toString(),
//                                             passwordController.text.toString(),
//                                           );
//                                         }
//                                       : null,
//                                   child: Container(
//                                     height: 60,
//                                     width: 200,
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(15),
//                                     ),
//                                     child: Center(
//                                       child: !isLoggingIn
//                                           ? const Text(
//                                               'Login',
//                                               style: TextStyle(
//                                                   color: AppColor.primaryColor),
//                                             )
//                                           : const CupertinoActivityIndicator(),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             )
//                           : const Column(
//                               children: [
//                                 SizedBox(
//                                   height: 20,
//                                 ),
//                                 CupertinoActivityIndicator(
//                                   color: Colors.white,
//                                   radius: 16,
//                                 ),
//                                 SizedBox(
//                                   height: 20,
//                                 ),
//                                 Text(
//                                   "Loading...",
//                                   style: TextStyle(
//                                     fontStyle: FontStyle.italic,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/api_request.dart';
import '../models/user.dart';
import '../providers/auth_provider.dart';
import '../utils.dart';
import '../view/all_campaign.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isTryingToLoadUser = false;
  bool isLoggingIn = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    tryLoggingInFromSavedToken();
  }

  Future<void> tryLoggingInFromSavedToken() async {
    try {
      setState(() {
        isTryingToLoadUser = true;
      });
      var pref = await SharedPreferences.getInstance();
      String? savedToken = pref.getString("AUTH_TOKEN");
      if (savedToken == null || savedToken.isEmpty) {
        print("No previous token found. Stopping.");
        return;
      }
      await APIRequest.setAuthToken(savedToken);
      final response = await http.get(
        Uri.parse("${APIRequest.baseURL}/profile"),
        headers: APIRequest.defaultHeaders,
      );
      if (response.statusCode == 200) {
        Provider.of<AuthProvider>(context, listen: false).session =
            User.fromJson(jsonDecode(response.body)['data']);
        print('Login successful');
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const Campaign_UI(),
          ),
        );
      } else {
        throw Exception('Failed to load user');
      }
    } catch (e) {
      print("Error Fetching User: $e");
      // Handle any error silently here
    } finally {
      setState(() {
        isTryingToLoadUser = false;
      });
    }
  }

  void login(String email, String password) async {
    try {
      setState(() {
        isLoggingIn = true;
      });

      final body = jsonEncode({'email': email, 'password': password});
      final response = await http.post(
        Uri.parse('${APIRequest.baseURL}/login'),
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await APIRequest.setAuthToken(data['data']['access_token']);
        await tryLoggingInFromSavedToken();
      } else {
        throw Exception('Failed to login');
      }
    } catch (e) {
      print("Error Logging in: $e");
      // Handle any error silently here
    } finally {
      setState(() {
        isLoggingIn = false;
      });
    }
  }

  bool passwordObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: AppColor.secondaryColor,
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: 400,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        child: Image.asset(
                          "assets/new_logo.png",
                          height: 85,
                          width: 185,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),
                      !isTryingToLoadUser
                          ? Column(
                              children: [
                                const Text(
                                  "Jury Login",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 25,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const SizedBox(height: 20),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1,
                                    ),
                                  ),
                                  child: TextField(
                                    style: const TextStyle(color: Colors.white),
                                    controller: emailController,
                                    decoration: const InputDecoration(
                                      prefixIcon: Icon(Icons.email,
                                          color: Colors.white),
                                      hintText: 'Email',
                                      hintStyle: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1,
                                    ),
                                  ),
                                  child: TextField(
                                    style: const TextStyle(color: Colors.white),
                                    controller: passwordController,
                                    obscureText: passwordObscure,
                                    decoration: InputDecoration(
                                      prefixIcon: const Icon(Icons.lock,
                                          color: Colors.white),
                                      hintText: 'Password',
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            passwordObscure = !passwordObscure;
                                          });
                                        },
                                        icon: const Icon(Icons.visibility_off),
                                      ),
                                      hintStyle:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                GestureDetector(
                                  onTap: !isLoggingIn
                                      ? () {
                                          login(
                                            emailController.text.toString(),
                                            passwordController.text.toString(),
                                          );
                                        }
                                      : null,
                                  child: Container(
                                    height: 60,
                                    width: 200,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                      child: !isLoggingIn
                                          ? const Text(
                                              'Login',
                                              style: TextStyle(
                                                  color: AppColor.primaryColor),
                                            )
                                          : const CupertinoActivityIndicator(),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : const Column(
                              children: [
                                SizedBox(
                                  height: 20,
                                ),
                                CupertinoActivityIndicator(
                                  color: Colors.white,
                                  radius: 16,
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  "Loading...",
                                  style: TextStyle(
                                    fontStyle: FontStyle.italic,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
