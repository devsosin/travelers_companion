import 'package:flutter/material.dart';

class AnimatedModalPage extends StatefulWidget {
  String title;
  Widget child;

  AnimatedModalPage({super.key, required this.title, required this.child});

  @override
  _AnimatedModalPageState createState() => _AnimatedModalPageState();
}

class _AnimatedModalPageState extends State<AnimatedModalPage>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<Offset>? _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    )..forward();
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller!,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _closeModal() {
    _controller?.reverse().then((value) => Navigator.of(context).pop());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF222222).withOpacity(0.4),
      body: GestureDetector(
        onTap: _closeModal,
        behavior: HitTestBehavior.opaque,
        child: SlideTransition(
            position: _offsetAnimation!,
            child: GestureDetector(
              onTap: () {},
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: ConstrainedBox(
                      constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.9),
                      child: Column(
                        mainAxisSize: MainAxisSize.min, // 자식의 크기에 맞춰 크기를 조절
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(16.0),
                            // header
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(widget.title, // title
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20.0)),
                                GestureDetector(
                                    onTap: _closeModal,
                                    child: Icon(Icons.close))
                              ],
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 16.0),
                              child: SingleChildScrollView(child: widget.child),
                            ),
                          )
                        ],
                      )),
                ),
              ),
            )),
      ),
    );
  }
}
