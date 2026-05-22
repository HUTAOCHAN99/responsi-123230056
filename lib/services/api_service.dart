import 'package:harry_potter/models/house.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/character.dart';
import '../models/spell.dart';

class ApiService {
  static const String charactersUrl = 'https://potterapi-fedeperin.vercel.app/en/characters';
  static const String spellsUrl = 'https://potterapi-fedeperin.vercel.app/en/spells';

  Future<List<Character>> getCharacters() async {
    final response = await http.get(Uri.parse(charactersUrl));
    if (response.statusCode == 200) {
      List jsonList = json.decode(response.body);
      return jsonList.map((json) => Character.fromJson(json)).toList();
    }
    throw Exception('Failed to load characters');
  }

  Future<List<Spell>> getSpells() async {
    final response = await http.get(Uri.parse(spellsUrl));
    if (response.statusCode == 200) {
      List jsonList = json.decode(response.body);
      return jsonList.map((json) => Spell.fromJson(json)).toList();
    }
    throw Exception('Failed to load spells');
  }

  Future<List<House>> getHouses() async {
    final response = await http.get(Uri.parse('https://potterapi-fedeperin.vercel.app/en/houses'));
    if (response.statusCode == 200) {
      List jsonList = json.decode(response.body);
      return jsonList.map((json) => House.fromJson(json)).toList();
    }
    throw Exception('Failed to load houses');
  }
}