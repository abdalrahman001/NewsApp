import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubid/states.dart';
import '../screens/bussines.dart';
import '../screens/science.dart';
import '../screens/sports.dart';
import 'dio_helper.dart';
class AppCubit extends Cubit<Appstates>{

  AppCubit():super(AppsInitialtate());
  static AppCubit get(context)=>BlocProvider.of(context);
  int currentIndex=0;
  List<BottomNavigationBarItem> bottomItems=[
    BottomNavigationBarItem(
      icon: Icon(Icons.business_center),
     label: "Bussiness",
   ),
    BottomNavigationBarItem(
      icon: Icon(Icons.sports),
     label: "Sports",
   ),
    BottomNavigationBarItem(
      icon: Icon(Icons.science),
     label: "Science",
   ),
  ];
  bool showTextField = false;
  List<dynamic> allArticles = []; // All fetched articles
  List<dynamic> filteredArticles = []; // Articles after filtering

// Call this after fetching from API
  void setArticles(List<dynamic> articles) {
    allArticles = articles;
    filteredArticles = List.from(allArticles);
    emit(ArticlesUpdatedState());
  }

// Call this when typing in the search bar
  void searchArticles(String query) {
    if (query.length < 3) {
      filteredArticles = List.from(business);
    } else {
      filteredArticles = business.where((article) {
        final title = article['title']?.toLowerCase() ?? '';
        return title.contains(query.toLowerCase());
      }).toList();
    }

    // ✅ Print filtered article titles for debugging
    print('Filtered Articles (${filteredArticles.length}):');
    for (var article in filteredArticles) {
      print(article['title']);
    }

    emit(NewsSearchSuccessState());
  }


  List<Widget> screens=[
    BusinessScreen(),
    SportsScreen(),
    ScienceScreen(),
  ];
  void changeBotNavBar(int index){
    currentIndex=index;
    if (index==1){
      getSports();
    }else{
      if(index==2){
        getScience();
      }
    }
    emit(BottomNavState());
  }
  List <dynamic> business=[];
  List <dynamic> sports=[];
  List <dynamic> science=[];
  void getBuisiness(){
    if (business.length==0){emit(NewsGetBusinessNewsTrueState());
    DioHelper.getData(url:
    "v2/top-headlines",
      query: {
        'country':'us',
        'category': 'business',
        'apiKey':'b36bc4baefad4fd2a1f33b14ce194de8'
      }, ).then((value) {
      print("true");
      business = value?.data['articles'];
      filteredArticles = List.from(business);
      emit(NewsGetBusinessNewsTrueState());
    }).catchError((error){
      emit(NewsGetBusinessNewsFalseState(error.toString()));
      print("error");
      print(error.toString());}
    );}
     else{
    emit(NewsGetBusinessNewsTrueState());
  }}

  void filterArticles(String query) {
    if (query.length < 3) {
      filteredArticles = List.from(business); // reset
    } else {
      filteredArticles = business.where((article) {
        final title = article['title']?.toLowerCase() ?? '';
        return title.contains(query.toLowerCase());
      }).toList();
    }
    emit(NewsFilterChangedState());
  }

  void toggleTextField() {
    showTextField = !showTextField;

    // Optionally clear the previous search when closing the field
    if (!showTextField) {
      filteredArticles = List.from(business); // reset to full list
      emit(NewsSearchSuccessState());
    }

    emit(NewsToggleSearchFieldState()); // define this new state
  }
  void getSports(){
    if (sports.length==0){
      emit(NewsGetSportsNewsTrueState());
      DioHelper.getData(url:
      "v2/top-headlines",
        query: {
          'country':'us',
          'category': 'sports',
          'apiKey':'b36bc4baefad4fd2a1f33b14ce194de8'
        }, ).then((value) {
        print("true");
        sports=value?.data['articles'];
        print(sports[1 ]['urlToImage']);
        emit(NewsGetSportsNewsTrueState());
      }).catchError((error){
        emit(NewsGetSportsNewsFalseState(error.toString()));
        print("error");
        print(error.toString());}
      );
    }else{emit(NewsGetSportsNewsTrueState());}
    }
  void getScience(){
    if (science.length==0){emit(NewsGetScienceNewsTrueState());
    DioHelper.getData(url:
    "v2/top-headlines",
      query: {
        'country':'us',
        'category': 'science',
        'apiKey':'b36bc4baefad4fd2a1f33b14ce194de8'
      }, ).then((value) {
      print("true");
      science=value?.data['articles'];
      print(science[1 ]['urlToImage']);
      emit(NewsGetScienceNewsTrueState());
    }).catchError((error){
      emit(NewsGetScienceNewsFalseState(error.toString()));
      print("error");
      print(error.toString());}
    );}
     }

}

