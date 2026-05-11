import 'package:flutter/material.dart';
import 'package:flutter_application_1/Lessons/news_model.dart';

class CardLesson2 extends StatelessWidget {
  final NewsModel newData;
  
  const CardLesson2({super.key, required this.newData});

  @override
  Widget build(BuildContext context) {
    return Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      margin: EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12)),
                            child: Image.network(
                              newData.image, height: 180, width: double.infinity, fit: BoxFit.cover
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(newData.category, 
                                style: TextStyle(
                                  fontSize: 14, 
                                  )
                                ),
                                SizedBox(height: 6),
                                Text(newData.title, 
                                style: TextStyle(
                                  fontSize: 16, 
                                  fontWeight: FontWeight.bold)
                                ),
                                SizedBox(height: 6),  
                                Text(newData.summary, 
                                style: TextStyle(
                                  fontSize: 16, 
                                  color: Colors.grey.shade700)
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "By ${newData.author}", 
                                style: TextStyle(
                                  fontSize: 14, 
                                  fontStyle: FontStyle.italic)
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
  }
}