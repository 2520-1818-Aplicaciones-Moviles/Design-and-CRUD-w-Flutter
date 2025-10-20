import 'package:flutter/material.dart';

class View1 extends StatelessWidget {
  const View1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: const Text('Validation', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height - kToolbarHeight - MediaQuery.of(context).padding.top,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              /** Center the children vertically and horizontally with mainAxisAlignment
               * and crossAxisAlignment respectively.
               * It only works because Column takes the entire width of the screen
               * and the entire height of the screen
               **/
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                    Icons.phonelink_lock_outlined,
                  color: Colors.pink,
                  size: 100
                ),

                SizedBox(height: 20),

                Text('Login Users',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                  ),
                ),

                SizedBox(height: 30),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: TextField(
                      decoration: InputDecoration(
                          hintText: 'Enter your username',
                          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          border: InputBorder.none
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20.0),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                          hintText: 'Enter your password',
                          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          border: InputBorder.none
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20.0),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                    onPressed: (){},
                    child: Text("Login")
                ),

                SizedBox(height: 20.0),

                Row(
                  /**
                   * If you want to center the row itself, you need to use
                   * mainAxisAlignment horizontally because Row takes the entire width of the screen
                   * If you want to center the contents of the row, you need to use
                   * crossAxisAlignment vertically because Row takes the entire height of its contents
                   * */
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Text("Are you signed up? ",
                  style: TextStyle(fontSize: 15),),
                  Text('Sign Up',
                    style: TextStyle(
                        fontSize: 15,
                        color: Colors.pink,
                        fontWeight: FontWeight.bold
                    ),)
                ],
                ),

              ],
            ),
          ),
        ),
      )

    );
  }
}