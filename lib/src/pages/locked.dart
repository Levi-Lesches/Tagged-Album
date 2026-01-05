import "package:album/pages.dart";
import "package:album/services.dart";
import "package:album/view_models.dart";
import "package:album/widgets.dart";
import "package:flutter/material.dart";

class LockedViewModel extends ViewModel {

}

class LockedPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Text("Albums", style: context.textTheme.headlineLarge,),
          const SizedBox(height: 256),
          IconButton.filled(
            iconSize: 48,
            padding: const EdgeInsets.all(16),
            icon: const Icon(Icons.lock_open),
            onPressed: unlock,
          ),
          const Spacer(),
        ],
      ),
    ),
  );

  Future<void> unlock() async {
    if (await services.auth.auth()) {
      router.go(Routes.home);
    }
  }
}
