import 'package:flutter/material.dart';
import 'package:flutter_application_1/Lessons/card_lesson_2.dart';
import 'package:flutter_application_1/Lessons/news_model.dart';
import 'package:flutter_application_1/services/api_service.dart';
import 'package:flutter_application_1/Lessons/local_storage_service.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final LocalStorageService lsservice = LocalStorageService();
  String username = "";
  String errorMessage = "";

  final ApiService apiService = ApiService();
  bool isLoading = false;
  List<NewsModel> newsList = [];

  TextEditingController searchController = TextEditingController();

  Future<void> loadUserame() async {
    try {
      final data = await lsservice.getData();
      setState(() {
        username = data!;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load username";
      });
    }
  }

  Future<void> loadNewsData() async {
    
    try {
      setState(() {
      isLoading = true;
    });

    //final data = await apiService.fetchNews();

    setState(() {
      //newsList = data;
      isLoading = false;
    });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load news data";
        isLoading = false;
      });
    } 
  }

  @override
  void initState() {
    loadUserame();
    loadNewsData();
    super.initState();
  }

  filterNews(String query) {
    final filteredNews = newsList.where((news) {
      final categoryLower = news.category.toLowerCase();
      final titleLower = news.title.toLowerCase();
      final summaryLower = news.summary.toLowerCase();
      final authorLower = news.author.toLowerCase();
      final searchLower = query.toLowerCase();

      return categoryLower.contains(searchLower) || titleLower.contains(searchLower) || summaryLower.contains(searchLower) || authorLower.contains(searchLower);
    }).toList();

    setState(() {
      newsList = filteredNews;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Welcome ${username.toUpperCase()}!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

                  IconButton(onPressed: (){
                    setState(() {
                      loadNewsData();
                    });
                  }, 
                  icon: Icon(Icons.refresh)
                  ),
                ],
              ),

              Text("Here are the latest news articles:", style: TextStyle(fontSize: 15, color: Colors.grey)),
              
              SizedBox(height: 20),

              TextField(
                controller: searchController,
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    filterNews(value);
                  } else {
                    setState(() {
                      loadNewsData();
                    });
                  }
                },
                decoration: InputDecoration(
                  hintText: "Search news...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade200,

                ),
              ),

              SizedBox(height: 20),

              Expanded(
                child: !isLoading ? 
                Center(child: CircularProgressIndicator()) : errorMessage.isNotEmpty ? Center(child: Text(errorMessage)) :
                ListView.builder(
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    final newData = newsList[index];
                
                    return CardLesson2(newData: newData);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}