import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubid/states.dart';
import '../components/shared.dart';
import '../cubid/cubit.dart';

class BusinessScreen extends StatelessWidget {
  const BusinessScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, Appstates>(
      listener: (context, state) {},
      builder: (context, state) {
        var list = AppCubit
            .get(context)
            .filteredArticles;

        return ConditionalBuilder(
          condition: list.isNotEmpty,
          builder: (context) =>
              ListView.separated(
                itemBuilder: (context, index) => buildAritcleItem(list[index]),
                separatorBuilder: (context, index) =>
                const SizedBox(height: 20),
                itemCount: list.length,
                physics: const BouncingScrollPhysics(),
              ),
          fallback: (context) {
            if (state is NewsGetBusinessLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return const Center(
                child: Text(
                  'No news found',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              );
            }
          },
        );
      },
    );
  }
}

