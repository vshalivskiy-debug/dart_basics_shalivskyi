import 'dart:io';
import 'dart:convert';

void main() {
  print('=== Текстовий аналізатор Dart ===');

  stdout.write('Введіть текст: ');
  String text = stdin.readLineSync(encoding: utf8) ?? '';

  if (text.trim().isEmpty) {
    print('Помилка: текст порожній!');
    return;
  }

  List<String> words = text.trim().split(RegExp(r'\s+'));

  int characters = text.runes.length;
  int withoutSpaces = text.replaceAll(RegExp(r'\s'), '').runes.length;
  int spaces = RegExp(r' ').allMatches(text).length;

  int vowels = RegExp(
    r'[аеєиіїоуюяaeiou]',
    caseSensitive: false,
  ).allMatches(text).length;

  int consonants = RegExp(
    r'[бвгґджзйклмнпрстфхцчшщbcdfghjklmnpqrstvwxyz]',
    caseSensitive: false,
  ).allMatches(text).length;

  print('\n=== Результати аналізу ===');
  print('Кількість слів: ${words.length}');
  print('Кількість символів: $characters');
  print('Символів без пробілів: $withoutSpaces');
  print('Кількість пробілів: $spaces');
  print('Голосних літер: $vowels');
  print('Приголосних літер: $consonants');

  print('Верхній регістр: ${text.toUpperCase()}');
  print('Нижній регістр: ${text.toLowerCase()}');

  print('\nАналіз тексту завершено!');
}