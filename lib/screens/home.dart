import 'package:flutter/material.dart';
import 'package:weatherapp/services/weather_service.dart';

import '../constants/app_colors.dart';
import '../widgets/custom_text.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: CustomText(text: 'Weather Information', weight: FontWeight.bold, size: 16), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: 'Real-time weather'),
            SizedBox(height: 8),
            FutureBuilder(
              future: WeatherService.getCurrentWeather(),
              builder: (context, snapshot) {
                return snapshot.data == null
                    ? Center(child: CircularProgressIndicator())
                    : Table(
                      border: TableBorder.all(color: AppColors.blackColor1.withOpacity(0.5)),
                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                      children: [
                        TableRow(
                          children: [
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Location', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Last Updated', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Condition', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Humidity', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Cloud', size: 11, weight: FontWeight.w500)),
                          ],
                        ),
                        ...[snapshot.data].map((item) {
                          return TableRow(
                            children: [
                              Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: item?.location.name ?? '', size: 10)),
                              Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: item?.current.lastUpdated ?? '', size: 10)),
                              Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: item?.current.condition.text ?? '', size: 10)),
                              Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: item?.current.humidity.toString() ?? '', size: 10)),
                              Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: item?.current.cloud.toString() ?? '', size: 10)),
                            ],
                          );
                        }).toList(),
                      ],
                    );
              },
            ),
            Divider(height: 30),
            CustomText(text: 'Marine weather'),
            SizedBox(height: 8),
            FutureBuilder(
              future: WeatherService.getMarineWeather(),
              builder: (context, snapshot) {
                return snapshot.data == null
                    ? Center(child: CircularProgressIndicator())
                    : Table(
                      border: TableBorder.all(color: AppColors.blackColor1.withOpacity(0.5)),
                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                      children: [
                        TableRow(
                          children: [
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Location', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Forecast date', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Avg Humidity', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Tide', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Condition', size: 11, weight: FontWeight.w500)),
                          ],
                        ),
                        ...[snapshot.data].map((item) {
                          return TableRow(
                            children: [
                              Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: item?.location.name ?? '', size: 10)),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].date ?? '', size: 10),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].day.avghumidity.toString() ?? '', size: 10),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].day.tides[0].tide[0].tideType ?? '', size: 10),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].day.condition.text ?? '', size: 10),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    );
              },
            ),
            Divider(height: 30),
            CustomText(text: 'Future weather'),
            SizedBox(height: 8),
            FutureBuilder(
              future: WeatherService.getFutureWeather(),
              builder: (context, snapshot) {
                return snapshot.data == null
                    ? Center(child: CircularProgressIndicator())
                    : Table(
                      border: TableBorder.all(color: AppColors.blackColor1.withOpacity(0.5)),
                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                      children: [
                        TableRow(
                          children: [
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Location', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Forecast date', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Avg Humidity', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Time', size: 11, weight: FontWeight.w500)),
                            Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: 'Condition', size: 11, weight: FontWeight.w500)),
                          ],
                        ),
                        ...[snapshot.data].map((item) {
                          return TableRow(
                            children: [
                              Padding(padding: const EdgeInsets.all(8.0), child: CustomText(text: item?.location.name ?? '', size: 10)),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].date ?? '', size: 10),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].day.avghumidity.toString() ?? '', size: 10),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].hour[0].time ?? '', size: 10),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomText(text: item?.forecast.forecastday[0].day.condition.text ?? '', size: 10),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    );
              },
            ),
          ],
        ),
      ),
    );
  }
}
