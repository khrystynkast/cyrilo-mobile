import 'dart:io';

class DataProvider {
  Future<List<Map<String, dynamic>>> loadCSVData(String filePath) async {
    try {
      File file = File(filePath);
      List<String> lines = await file.readAsLines();
      List<Map<String, dynamic>> data = [];

      for (String line in lines) {
        List<String> row = line.split(',');
        String imagePath = row[0];
        int label = int.parse(row[1]);
        data.add({'imagePath': imagePath, 'label': label});
      }

      return data;
    } catch (e) {
      print('Помилка завантаження даних: $e');
      return [];
    }
  }
}

void main() async {
  DataProvider provider = DataProvider();
  List<Map<String, dynamic>> data = await provider.loadCSVData('dataset.csv');
  print(data);
}
