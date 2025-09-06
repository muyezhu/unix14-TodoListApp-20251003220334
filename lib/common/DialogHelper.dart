import 'package:flutter/material.dart';
import 'package:flutter_example/helpers/motivational_center.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_example/mixin/app_locale.dart';

class DialogHelper {
  static Future<bool?> showAlertDialog(
      BuildContext context,
      String title,
      String message, // Renamed 'text' to 'message' for clarity
      VoidCallback? onOkButton, // This callback should ideally do Navigator.pop(context, true)
      VoidCallback? onCancelButton, // This callback should ideally do Navigator.pop(context, false
        {
          String? okBtnTxt,
          String? cancelBtnTxt,
          Color? okColor,
          Color? cancelColor,
        }
      ) async { // Added async and Future<bool?>

    // set up the button
    Widget okButton = TextButton(
      child: Text(okBtnTxt ?? AppLocale.okButtonText.getString(context), style: TextStyle(color: okColor),),
      onPressed: onOkButton, // Caller's callback, expected to pop with true
    );

    Widget? cancelButtonWidget; // Nullable
    if (onCancelButton != null) {
      cancelButtonWidget = TextButton(
        child: Text(cancelBtnTxt ?? AppLocale.cancelButtonText.getString(context), style: TextStyle(color: cancelColor,),),
        onPressed: onCancelButton, // Caller's callback, expected to pop with false
      );
    }

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(title),
      content: Text(message), // Used renamed parameter
      actions: <Widget>[ // Explicitly typed
        if(cancelButtonWidget != null) cancelButtonWidget,
        if(onOkButton != null) okButton, // Ensure okButton is only added if onOkButton is provided
      ],
    );

    // show the dialog and return its result
    return await showDialog<bool>( // Added await and return, specified type for showDialog
      context: context,
      barrierDismissible: onCancelButton == null, // Dismiss by clicking outside if no cancel button
      builder: (BuildContext dialogContext) { // Use dialogContext for builder
        return alert;
      },
    );
  }

  static Future<bool?> showRandomTaskDialog(
      BuildContext context, {
        required String taskTitle,
        required String categoryName,
        VoidCallback? onOkButton,
        VoidCallback? onCancelButton,
      }) async {
    // Generate the motivational quote here (adapt as needed for your app)
    final String motivationalQuote = MotivationalCenter.getRandom(context);

    AlertDialog alert = AlertDialog(
      title: Text(AppLocale.randomTaskDialogTitle.getString(context)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            taskTitle,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.label, size: 18, color: Theme.of(context).colorScheme.primary),
              SizedBox(width: 4),
              Text(
                categoryName,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            "\"$motivationalQuote\"",
            style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey[700]),
          ),
        ],
      ),
      actions: <Widget>[
        if (onCancelButton != null)
          TextButton(
            child: Text(AppLocale.cancelButtonText.getString(context)),
            onPressed: onCancelButton,
          ),
        if (onOkButton != null)
          TextButton(
            child: Text(AppLocale.okButtonText.getString(context)),
            onPressed: onOkButton,
          ),
      ],
    );

    return await showDialog<bool>(
      context: context,
      barrierDismissible: onCancelButton == null,
      builder: (BuildContext dialogContext) => alert,
    );
  }
}
