import 'package:flutter/material.dart';
import 'package:flutter_web_sample/config/app_route_path.dart';
import 'package:flutter_web_sample/core/const/app_constants.dart';
import 'package:flutter_web_sample/core/const/app_enums.dart';
import 'package:flutter_web_sample/util/app_drawer.dart';
import 'package:flutter_web_sample/util/util.dart';
import 'package:go_router/go_router.dart';

final homeKey = GlobalKey();
final organizationKey = GlobalKey();
final integrationKey = GlobalKey();
final pricesKey = GlobalKey();

class ResponsiveHome extends StatelessWidget {
  ResponsiveHome({super.key});
  DeviceTypes deviceType = DeviceTypes.mobile;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWeb = false;
        if (constraints.maxWidth > 1200) {
          isWeb = true;
        }
        if (constraints.maxWidth < 600) {
          deviceType = DeviceTypes.mobile;
        } else if (constraints.maxWidth < 1200) {
          deviceType = DeviceTypes.tablet;
        } else {
          deviceType = DeviceTypes.web;
        }

        return Scaffold(
          appBar: _appBarHeader(context, isWeb: isWeb),
          endDrawer: AppDrawer(),

          body: SingleChildScrollView(
            child: Padding(
              padding: AppConstants.appPadding,
              child: Column(
                children: [
                  Center(child: _headerWidget(constraints.maxWidth, context)),
                ],
              ),
            ),
          ),
        );
      },
    );
  
  }

  PreferredSizeWidget _appBarHeader(
    BuildContext context, {
    bool isWeb = false,
  }) {
    return AppBar(
      title: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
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

      actions: [
        if (deviceType == DeviceTypes.web) _webAppActions(),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          onPressed: () {
            print('Button clicked');
          },
          child: Text('Access Now'),
        ),

        SizedBox(width: 16),
        if (!isWeb)
          Builder(
            builder: (context) {
              return IconButton(
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
                icon: Icon(Icons.menu),
              );
            },
          ),
      ],
    );
  }

  Widget _webAppActions() {
    return Row(
      children: [
        _webAppActionButton("Home", () {
          AppUtils.scrollTo(homeKey);
        }),
        _webAppActionButton("Organization", () {
          AppUtils.scrollTo(organizationKey);
        }),
        _webAppActionButton("Integrations", () {
          AppUtils.scrollTo(integrationKey);
        }),
        _webAppActionButton("Prices", () {
        }),
      ],
    );
  }

  Widget _webAppActionButton(String buttonTitle, void Function() buttonAction) {
    return TextButton(onPressed: buttonAction, child: Text(buttonTitle));
  }

  Widget _headerWidget(double maxWidth, BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Text(
          "This is a learning purpose dummy web app.",
          style: TextStyle(color: Colors.red),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          key: homeKey,
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star),
              SizedBox(width: 5),
              Text("Launching the version 1.0"),
            ],
          ),
        ),
        SizedBox(height: 20),
        SizedBox(
          width: 350,
          child: Text(
            "Find all your tasks in a single place",
            style: TextStyle(fontSize: 40),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(
          width: 500,
          child: Text(
            "TaskUpdate is a task management application integration platform, with it you can have all your demands in one place.",
            style: TextStyle(fontSize: 20),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            context.pushNamed(AppRoutePath.login);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Start using now"),
              SizedBox(width: 5),
              Icon(Icons.arrow_outward),
            ],
          ),
        ),
        _organizationWidget(maxWidth),
        _integrations(
          "You don't need to keep moving from different applications to follow up on your tasks",
          "With TaskUpdate, you centralize your tasks in one place, connecting different applications,integrating your boards, and creating custom views and searches.",
          maxWidth,
        ),
        SizedBox(height: 50),
      ],
    );
  }

  Widget _organizationWidget(double maxWidth) {
    return Container(
      key: organizationKey,
      child: Column(
        children: [
          SizedBox(height: 20),
          _imageHeader(
            "https://media.istockphoto.com/id/1369338497/photo/shot-of-a-young-businessman-using-his-digital-tablet.jpg?s=612x612&w=0&k=20&c=YBui7YXSzA1XSvYq31NqvH9_gTkQGxwlcvPVMSNwmw0=",
            "You can not only have all your tasks in one place, but you can organize in the way that you want",
            "Create custom views, bookmark tasks, block your calendar and more",
            "Create views and group tasks",
            "Create custom views to organize your tasks, all with just few clicks",
            "Start for free",
            [
              "Create custom views",
              "Set aside tasks and add them to views",
              "Set aside tasks and add them to views",
              "Your tasks will be set aside in views, making it easy to manage",
            ],
            maxWidth,
          ),
          SizedBox(height: 20),
          _imageHeader(
            "https://i0.wp.com/themockup.club/wp-content/uploads/2018/01/young-woman-working-on-macbook.jpg?fit=1200%2C900&quality=95&ssl=1",
            "",
            "",
            "Set aside time slots",
            "Can't keep and follow up your time slots? We have the best solution for you",
            "Start your free trial",
            ["Add your tasks to a calendar", "Create reminders of your tasks"],
            maxWidth,
            imgLeftAligned: false,
          ),
        ],
      ),
    );
  }

  Widget _imageHeader(
    String imgUrl,
    String header,
    String subTitle,
    String bottomText,
    String bottomSubText,
    String buttonText,
    List points,
    double maxWidth, {
    bool imgLeftAligned = true,
  }) {
    final imageItem = ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(imgUrl),
    );
    final columnItem = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          bottomText,
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
          textAlign: TextAlign.left,
        ),
        SizedBox(height: 20),
        Text(
          bottomSubText,
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.left,
        ),
        SizedBox(height: 20),

        bottomPoints(points),
        SizedBox(height: 20),
        _itemButton(buttonText, () {}),
      ],
    );

    return Column(
      children: [
        SizedBox(
          width: deviceType == DeviceTypes.web ? 1000 : double.infinity,
          child: Text(
            header,
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 20),
        Text(
          subTitle,
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20),

        deviceType != DeviceTypes.web
            ? Column(children: [imageItem, SizedBox(height: 20), columnItem])
            : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  imgLeftAligned
                      ? Expanded(child: imageItem)
                      : Expanded(child: columnItem),
                  SizedBox(width: 20),
                  imgLeftAligned
                      ? Expanded(child: columnItem)
                      : Expanded(child: imageItem),
                ],
              ),
            ),
      ],
    );
  }

  Widget _itemButton(String buttonText, VoidCallback buttonClick) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ElevatedButton(
        onPressed: buttonClick,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          side: BorderSide(color: Colors.black),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(buttonText),
            SizedBox(width: 5),
            Icon(Icons.arrow_outward),
          ],
        ),
      ),
    );
  }

  Widget _integrations(String header, String subTitle, double maxWidth) {
    final boxItems = [
      _integrationItemCard(
        "Integration with the main tools on the market",
        "Centralize your tasks in a single connected place",
        "Know more",
        () {},
      ),
      _integrationItemCard(
        "Security and privacy for you and for your company",
        "TaskUpdate does not store your personal data on our data bases",
        "Know more",
        () {},
      ),
    ];
    return Container(
      color: Colors.grey[50],
      child: Column(
        key: integrationKey,
        children: [
          SizedBox(height: 30),
          SizedBox(
            width: deviceType == DeviceTypes.web ? 1000 : double.infinity,
            child: Text(
              header,
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: deviceType == DeviceTypes.web ? 1000 : double.infinity,
            child: Text(
              subTitle,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
          ),
          deviceType == DeviceTypes.mobile
              ? Column(children: boxItems)
              : IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: boxItems,
                ),
              ),
        ],
      ),
    );
  }

  Widget _integrationItemCard(
    String cardTitle,
    String cardSubTitle,
    String buttonText,
    VoidCallback buttonClick,
  ) {
    final cardItem = Card(
      margin: EdgeInsets.only(
        bottom: deviceType == DeviceTypes.mobile ? 20 : 0,
        right: deviceType == DeviceTypes.mobile ? 0 : 20,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Text(
              cardTitle,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            Text(cardSubTitle, style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            _itemButton(buttonText, buttonClick),
          ],
        ),
      ),
    );
    return deviceType == DeviceTypes.mobile
        ? cardItem
        : Expanded(child: cardItem);
  }

  Widget bottomPoints(List pointLists) {
    var pontList =
        pointLists.map((e) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("•  ", style: TextStyle(fontSize: 25)),
              Expanded(child: Text(e, style: TextStyle(fontSize: 20))),
            ],
          );
        }).toList();
    return Column(children: pontList);
  }
}



