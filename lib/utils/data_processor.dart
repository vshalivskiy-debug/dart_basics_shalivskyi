class DataProcessor {
  List<int> filterEven(List<int> numbers) {
    return numbers.where((n) => n.isEven).toList();
  }

  List<int> squareNumbers(List<int> numbers) {
    return numbers.map((n) => n * n).toList();
  }

  int sum(List<int> numbers) {
    return numbers.fold(0, (a, b) => a + b);
  }

  double average(List<int> numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    return sum(numbers) / numbers.length;
  }
}