import 'dart:convert';

import 'package:http/http.dart' as http;

import 'config.dart';

class DashboardSummary {
  final int id;
  final String title;
  final String? slug;
  final bool published;

  DashboardSummary({
    required this.id,
    required this.title,
    required this.slug,
    required this.published,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      id: json['id'] as int,
      title: json['title'] as String,
      slug: json['slug'] as String?,
      published: json['published'] as bool? ?? true,
    );
  }
}

Future<List<DashboardSummary>> fetchDashboards() async {
  final uri = Uri.parse('$apiBaseUrl/api/v1/visualization/dashboards');
  final response = await http.get(uri);

  if (response.statusCode != 200) {
    throw Exception('Failed to load dashboards: ${response.statusCode}');
  }

  final decoded = json.decode(response.body) as Map<String, dynamic>;
  final result = decoded['result'] as List<dynamic>;
  return result
      .map((e) => DashboardSummary.fromJson(e as Map<String, dynamic>))
      .toList();
}


