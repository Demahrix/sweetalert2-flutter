import 'package:flutter/material.dart';
import 'package:untitled_ui_icons/untitled_ui_icons.dart';
import 'sweetalert2_icons.dart';

export 'sweetalert2_icons.dart';


class Sweetalert2Flutter {

  static Future<void> fire({
    required BuildContext context,
    AlignmentGeometry alignment = Alignment.center,
    Sweetalert2Icons? icon,
    Widget? title,
    Widget? text,
    Widget? footer,
    bool? showConfirmButton,
    int? timer
  }) {
    return showDialog(
      context: context,
      animationStyle: AnimationStyle(
        duration: Duration(milliseconds: 0),
        reverseDuration: Duration(milliseconds: 0),
        curve: Curves.linear,
        reverseCurve: Curves.linear
      ),
      builder: (_) => _Dialog(
        alignment: alignment,
        icon: icon,
        title: title,
        text: text,
        footer: footer,
        showConfirmButton: showConfirmButton,
        timer: timer
      )
    );
  }

}



class _Dialog extends StatefulWidget {

  final AlignmentGeometry alignment;
  final Sweetalert2Icons? icon;
  final Widget? title;
  final Widget? text;
  final Widget? footer;
  final bool? showConfirmButton;
  final int? timer;

  const _Dialog({
    required this.alignment,
    required this.icon,
    required this.title,
    required this.text,
    required this.footer,
    required this.showConfirmButton,
    required this.timer
  });

  @override
  State<_Dialog> createState() => __DialogState();
}

class __DialogState extends State<_Dialog> with SingleTickerProviderStateMixin {


  late final AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    _animation = TweenSequence([
      TweenSequenceItem(
        tween: Tween(begin: 0.7, end: 1.05).chain(CurveTween(curve: Curves.ease)),
        weight: 45, // 0% -> 45%
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.05, end: 0.95).chain(CurveTween(curve: Curves.ease)),
        weight: 45, // 45% -> 80%
      ),
      TweenSequenceItem(
        tween: Tween(begin: 0.95, end: 1.0).chain(CurveTween(curve: Curves.ease)),
        weight: 20, // 80% -> 100%
      )
    ]).animate(_animationController);

    _animationController.forward();

    if (widget.timer != null)
      Future.delayed(Duration(milliseconds: widget.timer!)).then(_close);
  }

  void _close(value) {
    if (mounted) {
      setState(() {
        _animationController.duration = Duration(milliseconds: 150);
        _animation = Tween(begin: 1.0, end: 0.7).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeIn));
      });

      _animationController.forward(from: 0.0).then((_) {
        Navigator.of(context).pop(value);
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    var dialogWidth = 512.0;
    var logoSize = 80.0;

    var titleTextStyle = const TextStyle(
      fontFamily: 'Montserrat',
      package: 'sweetalert2_flutter',
      fontSize: 30.0,
      color: Color(0xff545454),
      fontVariations: [FontVariation.weight(600)]
    );

    var textTextStyle = const TextStyle(
      fontFamily: 'Montserrat',
      package: 'sweetalert2_flutter',
      fontSize: 18.0,
      color: Color(0xff545454),
      fontVariations: [FontVariation.weight(500)]
    );

    // Confirm button
    // text-size: 16.0, font-weigth: 500, 
    // border-radius: 4, background: #7066e0, margin: .3125em, padding: (top/bottom: 10px (.625em): left/right: 17.6px (1.1em))

    return ScaleTransition(
      scale: _animation,
      child: Align(
        alignment: widget.alignment,
        child: Container(
          width: dialogWidth,
          padding: const EdgeInsets.only(bottom: 20.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(5.0))
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              if (widget.icon != null)
                Padding(
                  padding: const EdgeInsets.only(top: 40.0, bottom: 9.6),
                  child: _buildLogo(icon: widget.icon!, size: logoSize)
                  // Container(
                  //   width: logoSize,
                  //   height: logoSize,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(logoSize / 2),
                  //     border: Border.all(color: Color(0xff87adbd), width: 3.0)
                  //   ),
                  // ),
                ),

              if (widget.title != null)
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 12.8),
                  child: DefaultTextStyle(
                    style: titleTextStyle,
                    textAlign: TextAlign.center,
                    child: widget.title!
                  )
                ),

              if (widget.text != null)
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 25.6, bottom: 4.8),
                  child: DefaultTextStyle(
                    style: textTextStyle,
                    textAlign: TextAlign.center,
                    child: widget.text!
                  )
                )

            ],
          ),
        ),
      )
    );
  }


  static Widget _buildLogo({ required Sweetalert2Icons icon, required double size }) {

    var iconData = switch(icon) {
      Sweetalert2Icons.success => UntitledUiIcons.check_circle,
      Sweetalert2Icons.error => UntitledUiIcons.x_close,
      Sweetalert2Icons.warning => UntitledUiIcons.alert_circle,
      Sweetalert2Icons.info => UntitledUiIcons.info_circle,
      Sweetalert2Icons.question => UntitledUiIcons.help_circle
    };

    var color = switch(icon) {
      Sweetalert2Icons.success => Color(0xffa5dc86),
      Sweetalert2Icons.error => Color(0xfff27474),
      Sweetalert2Icons.warning => Color(0xfff8bb86),
      Sweetalert2Icons.info => Color(0xff3fc3ee),
      Sweetalert2Icons.question => Color(0xff87adbd)
    };

    return Icon(
      iconData,
      size: size,
      color: color
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

}
