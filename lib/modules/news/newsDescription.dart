
import 'package:animator/animator.dart';
import 'package:adevindustries/constance/constance.dart';
import 'package:adevindustries/constance/themes.dart';
import 'package:flutter/material.dart';
import 'package:adevindustries/constance/global.dart' as globals;
import 'package:webview_flutter/webview_flutter.dart';

class NewsDescription extends StatefulWidget {
  final String title;
  final String url;

  const NewsDescription({
    super.key,
    required this.title,
    required this.url,
  });

  @override
  State<NewsDescription> createState() => _NewsDescriptionState();
}

class _NewsDescriptionState extends State<NewsDescription> {
  var appBarheight = 0.0;

  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar();
    appBarheight = appBar.preferredSize.height;

    return Stack(
      children: <Widget>[
        Container(
          foregroundDecoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                HexColor(globals.primaryColorString).withOpacity(0.6),
                HexColor(globals.primaryColorString).withOpacity(0.6),
                HexColor(globals.primaryColorString).withOpacity(0.6),
                HexColor(globals.primaryColorString).withOpacity(0.6),
              ],
            ),
          ),
        ),
        Scaffold(
          backgroundColor: AllCoustomTheme.getThemeData().primaryColor,
          body: Column(
            children: <Widget>[
              SizedBox(
                height: appBarheight,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  right: 16,
                  left: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    InkWell(
                      highlightColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Animator<Offset>(
                        tween: Tween<Offset>(
                          begin: Offset(0, 0),
                          end: Offset(0.2, 0),
                        ),
                        duration: Duration(milliseconds: 500),
                        cycles: 0,
                        builder: (_, anim, __) => FractionalTranslation(
                          translation: anim.value,
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: AllCoustomTheme.getTextThemeColors(),
                          ),
                        ),
                      ),
                    ),
                    Animator<double>(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.decelerate,
                      cycles: 1,
                      builder: (_, anim, __) => Transform.scale(
                        scale: anim.value,
                        child: Text(
                          'Crypto News',
                          style: TextStyle(
                            color: AllCoustomTheme.getTextThemeColors(),
                            fontSize: ConstanceData.SIZE_TITLE18,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Expanded(
                child: WebViewWidget(
                  controller: _controller,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
