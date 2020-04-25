import 'package:flutter/material.dart';

class SignButton extends StatefulWidget {
  final Function onPressed;
  final double radius;
  final String text;
  final Color fillColor;
  final Color borderColor;
  final Color fontColor;

  SignButton(
      {this.onPressed,
      this.radius,
      this.text,
      this.fillColor,
      this.borderColor,
      this.fontColor});
  @override
  _SignButtonState createState() => _SignButtonState();
}

class _SignButtonState extends State<SignButton> {
  @override
  Widget build(BuildContext context) {
    return RaisedButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(widget.radius),
        side: BorderSide(
            color: widget.borderColor ?? widget.fillColor, width: 1.0),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 20.0,
        vertical: 10.0,
      ),
      child: Text(
        widget.text,
        style: TextStyle(
          color: widget.fontColor ?? widget.borderColor,
          fontSize: 30.0,
        ),
      ),
      color: widget.fillColor,
      onPressed: widget.onPressed,
    );
  }
}
