import 'package:flutter/material.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBarHeader(context),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.blue[50],
                border: Border.all(color: Colors.blue),
              ),
              child: Text("PASSO 1/2"),
            ),
            SizedBox(height: 20),
            Text("User Name"),
            SizedBox(height: 20),
            Text("Welcome User", style: TextStyle(fontSize: 20)),
            SizedBox(
              width: 400,
              child: Form(
                child: Column(children: [TextField(controller: controller)]),
              ),
            ),
            ElevatedButton(onPressed: (){}, child: Text("Login"))
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _appBarHeader(BuildContext context) {
    return AppBar(
      title: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //Image.asset(AppAssets.titleImgae, height: 40, width: 40),
            Container(
              padding: EdgeInsets.all(4),
              color: Colors.blue,
              child: Text(
                "TU",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(width: 5),
            const Text('TaskUpdate'),
          ],
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      actions: [Text("User"), SizedBox(width: 20)],
    );
  }
}
