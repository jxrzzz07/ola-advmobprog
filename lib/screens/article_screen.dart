import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/article_model.dart';
import '../widgets/custom_text.dart';
import 'article_detail_screen.dart';

class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => ArticleScreenState();
}

class ArticleScreenState extends State<ArticleScreen> {
  late Future<List<Article>> _futureArticles;

  List<Article> _allArticles = [];
  List<Article> _filteredArticles = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    _futureArticles = _getAllArticles();
  }

  Future<List<Article>> _getAllArticles() async {
    // MJ Fitness articles
    final articles = [
      Article(
        userId: 1,
        id: 1,
        title: 'Nutrition: The Foundation of Your Fitness Journey',
        imagePath:'assets/images/nutritionnn.jpg',
        body:
            'Nutrition plays an important role in achieving your fitness goals. Whether your goal is to build muscle, lose body fat, or simply become healthier, the food you eat provides the energy and nutrients your body needs to perform and recover.\n\n'
            'A balanced diet should include protein, carbohydrates, healthy fats, fruits, vegetables, and enough water. Protein helps support muscle repair and growth, while carbohydrates provide energy for workouts. Healthy fats are also important for normal body functions and overall health.\n\n'
            'Remember that fitness is not only about what happens inside the gym. Consistent training combined with proper nutrition can help you make better progress and maintain a healthier lifestyle.',
      ),
      Article(
        userId: 1,
        id: 2,
        title: 'Meal Plan & Diet: Eat With a Purpose',
        imagePath:'assets/images/meal_plan.jpg',
        body:
            'Having a meal plan can make it easier to stay consistent with your fitness goals. Instead of randomly choosing what to eat every day, planning your meals allows you to make better decisions and maintain a balanced diet.\n\n'
            'A good meal plan should be realistic and fit your daily schedule. Include sources of protein such as chicken, eggs, fish, lean meat, beans, and other protein-rich foods. Add carbohydrates such as rice, oats, potatoes, fruits, and whole grains, along with vegetables and healthy sources of fat.\n\n'
            'Your diet does not have to be perfect. What matters most is consistency. Choose meals that you enjoy, control your portions, stay hydrated, and adjust your food intake according to your personal fitness goals.',
      ),
      Article(
        userId: 1,
        id: 3,
        title: 'Proper Form and Technique: Quality Over Weight',
        imagePath:'assets/images/proper_form.jpg',
        body:
            'Proper exercise form is one of the most important parts of strength training. Performing an exercise correctly helps you target the intended muscles and reduces the risk of unnecessary strain or injury.\n\n'
            'Before increasing the weight, learn the correct movement pattern. Keep your movements controlled, maintain proper posture, and avoid using momentum to complete repetitions. If you cannot perform an exercise with good form, consider reducing the weight.\n\n'
            'Progressive overload is important for improving strength and muscle development, but adding more weight should never come at the expense of proper technique. Focus on performing each repetition with control and consistency.',
      ),
      Article(
        userId: 1,
        id: 4,
        title: 'Workout Split & Routine: Build a Plan That Works',
        imagePath:'assets/images/workout_routine.jpg',
        body:
            'A workout routine gives your training structure and helps you stay consistent. Instead of training randomly, a workout split allows you to organize exercises according to different muscle groups or training goals.\n\n'
            'Common approaches include full-body workouts, upper-body and lower-body splits, and push-pull-legs routines. Beginners may benefit from a simple routine that allows them to practice basic movements regularly while giving their muscles enough time to recover.\n\n'
            'Your routine should match your experience, schedule, and goals. Consistency is more important than having the most complicated program. Choose a routine you can realistically follow and gradually improve over time.',
      ),
      Article(
        userId: 1,
        id: 5,
        title: 'Supplementation Guide: Supplements Are Not a Shortcut',
        imagePath:'assets/images/supplementation.jpg',
        body:
            'Supplements can be useful for supporting a fitness routine, but they should not replace a balanced diet. Your main focus should always be proper nutrition, training, recovery, and adequate hydration.\n\n'
            'Some commonly used supplements include protein powder, creatine, and certain vitamins or minerals. However, the usefulness of a supplement depends on your individual diet, goals, and circumstances.\n\n'
            'Before using a supplement, understand what it does and how it should be used. Avoid products that promise unrealistic results. Remember that supplements can support your progress, but consistent training and proper nutrition remain the foundation of a successful fitness journey.',
      ),
      Article(
        userId: 1,
        id: 6,
        title: 'Fitness Do’s and Don’ts',
        imagePath:'assets/images/dos_dontsss.jpg',
        body:
            'DO’S\n\n'
            '• Do warm up before exercising.\n'
            '• Do learn proper exercise technique.\n'
            '• Do gradually increase training difficulty.\n'
            '• Do stay hydrated.\n'
            '• Do give your body enough time to recover.\n'
            '• Do maintain a balanced diet.\n'
            '• Do stay consistent with your routine.\n\n'
            'DON’TS\n\n'
            '• Don’t sacrifice proper form just to lift heavier weights.\n'
            '• Don’t skip recovery because you want faster results.\n'
            '• Don’t compare your progress with someone else’s.\n'
            '• Don’t rely entirely on supplements.\n'
            '• Don’t ignore persistent pain or unusual symptoms.\n'
            '• Don’t expect results overnight.\n\n'
            'Fitness is a long-term process. Focus on building sustainable habits rather than looking for quick fixes.',
      ),
      Article(
        userId: 1,
        id: 7,
        title: 'BMI Computation: Understanding Your Body Mass Index',
        imagePath:'assets/images/bmiii.jpg',
        body:
            'Body Mass Index, or BMI, is a simple calculation that compares a person’s weight to their height. It is commonly used as a general screening measurement.\n\n'
            'The formula is:\n\n'
            'BMI = Weight (kg) ÷ Height² (m²)\n\n'
            'For example, if a person weighs 70 kg and is 1.75 meters tall:\n\n'
            'BMI = 70 ÷ (1.75 × 1.75)\n\n'
            'BMI ≈ 22.9\n\n'
            'BMI can provide a general indication of weight status, but it does not directly measure body fat or distinguish between muscle and fat. Because of this, athletes and people with significant muscle mass may have a higher BMI without necessarily having excess body fat.\n\n'
            'Use BMI as one measurement among others rather than treating it as a complete assessment of your health or fitness.',
      ),
      Article(
        userId: 1,
        id: 8,
        title: 'Proper Rest Days: Recovery Is Part of Training',
        imagePath:'assets/images/rest_days.jpg',
        body:
            'Rest days are an important part of a successful workout routine. Your muscles need time to recover after training, especially after challenging strength workouts.\n\n'
            'Taking a rest day does not mean you are being lazy or losing progress. Recovery allows your body to adapt to training and can help you return to your next workout feeling stronger and more prepared.\n\n'
            'Rest does not always have to mean complete inactivity. Depending on your training routine, light activities such as walking or gentle movement can be used on recovery days.\n\n'
            'Listen to your body, get enough sleep, eat properly, and give your muscles sufficient time to recover. Remember: training provides the stimulus, but recovery allows adaptation.',
      ),
      Article(
        userId: 1,
        id: 9,
        title: 'Warm Up and Cooldowns: Prepare, Perform, Recover',
        imagePath:'assets/images/warmup_cooldown.jpg',
        body:
            'A proper warm-up prepares your body for physical activity. Start with light movement to gradually increase your heart rate and body temperature, followed by movements that prepare the muscles and joints for the exercises you are about to perform.\n\n'
            'For strength training, you can also perform lighter warm-up sets before your working sets. This gives you an opportunity to practice the movement and prepare for heavier loads.\n\n'
            'After your workout, a cooldown can help you gradually transition from exercise back to a resting state. Light movement and gentle stretching can be included as part of your cooldown routine.\n\n'
            'Making warm-ups and cooldowns part of your regular workout routine can help you approach each session more safely and consistently.',
      ),
    ];

    _allArticles = articles;
    _filteredArticles = articles;

    return articles;
  }

  void _filterArticles(String query) {
    setState(() {
      _searchQuery = query;

      _filteredArticles = _allArticles.where((article) {
        final title = article.title.toLowerCase();
        final body = article.body.toLowerCase();
        final search = query.toLowerCase();

        return title.contains(search) || body.contains(search);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
              vertical: 10.h,
            ),
            child: TextField(
              onChanged: _filterArticles,
              decoration: InputDecoration(
                hintText: 'Search articles...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Article>>(
              future: _futureArticles,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: CustomText(
                        text: 'No articles to display.',
                        fontSize: 14.sp,
                      ),
                    ),
                  );
                }

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator.adaptive(
                          strokeWidth: 3.5.sp,
                        ),
                        SizedBox(height: 10.h),
                        CustomText(
                          text: 'Loading articles...',
                          fontSize: 14.sp,
                        ),
                      ],
                    ),
                  );
                }

                final articles = _searchQuery.isEmpty
                    ? (snapshot.data ?? [])
                    : _filteredArticles;

                if (articles.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: CustomText(
                        text: 'No articles found.',
                        fontSize: 14.sp,
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  itemCount: articles.length,
                  separatorBuilder: (_, __) =>
                      SizedBox(height: 8.h),
                  itemBuilder: (context, index) {
                    final article = articles[index];

                    return Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12.r),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ArticleDetailScreen(
                                article: article,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.asset(
                                  article.imagePath,
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 100.w,
                                      height: 100.h,
                                      alignment: Alignment.center,
                                      child: Icon(
                                        Icons.broken_image,
                                        size: 35.sp,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              SizedBox(width: 10.w),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: article.title,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w700,
                                      maxLines: 2,
                                      overflow:
                                          TextOverflow.ellipsis,
                                    ),

                                    SizedBox(height: 6.h),

                                    CustomText(
                                      text: article.body,
                                      fontSize: 13.sp,
                                      maxLines: 3,
                                      overflow:
                                          TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}