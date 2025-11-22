import 'package:flutter/material.dart';
class CardData {
  final String title;
  final String description;
  final String imageUrl;
  final IconData icon;

  CardData( this.title, {
    required this.description,
    required this.imageUrl,
    this.icon = Icons.ac_unit_outlined});

}