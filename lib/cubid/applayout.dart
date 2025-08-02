import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/components/sharedPref.dart';
import 'package:news_app/cubid/states.dart';
import 'cubit.dart';

class AppLayout extends StatelessWidget {
  const AppLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool theme = true;
    return BlocProvider(
      create: (BuildContext context) =>
      AppCubit()
        ..getBuisiness(),
      child: BlocConsumer<AppCubit, Appstates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text("NewsApp"),
              actions: [
                cubit.showTextField
                    ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: SizedBox(
                    width: 150,
                    child: TextField(
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: "Search...",
                        border: OutlineInputBorder(),
                        isDense: true,
                        contentPadding: EdgeInsets.all(8),
                      ),
                      onSubmitted: (value) {
                        cubit.searchArticles(value);
                      },
                    ),
                  ),
                )
                    : IconButton(
                  onPressed: () {
                    cubit.toggleTextField();
                  },
                  icon: const Icon(Icons.search),
                ),

                IconButton(
                  onPressed: () {
                    theme = !theme;
                    DarkThemePreference.setDarkTheme(theme);
                  },
                  icon: const Icon(Icons.brightness_4),
                ),
              ],
            ),
            body: cubit.screens[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: cubit.currentIndex,
              items: cubit.bottomItems,
              onTap: (index) {
                cubit.changeBotNavBar(index);
              },
            ),
          );
        },
      ),
    );
  }
}
