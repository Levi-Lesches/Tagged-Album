import "package:flutter/material.dart";
import "package:flutter_rating_bar/flutter_rating_bar.dart";

export "package:go_router/go_router.dart";

export "src/widgets/generic/reactive_widget.dart";
export "src/widgets/generic/text_field.dart";

/// Helpful methods on [BuildContext].
extension ContextUtils on BuildContext {
	/// Gets the app's color scheme.
	ColorScheme get colorScheme => Theme.of(this).colorScheme;

	/// Gets the app's text theme.
	TextTheme get textTheme => Theme.of(this).textTheme;

	/// Formats a date according to the user's locale.
	String formatDate(DateTime date) => MaterialLocalizations.of(this).formatCompactDate(date);

	/// Formats a time according to the user's locale.
	String formatTime(DateTime time) => MaterialLocalizations.of(this).formatTimeOfDay(TimeOfDay.fromDateTime(time));
}

RatingWidget ratingBar = RatingWidget(
  empty: const Icon(Icons.star_border_outlined),
  half: const Icon(Icons.star_half, color: Colors.amber),
  full: const Icon(Icons.star, color: Colors.amber),
);
