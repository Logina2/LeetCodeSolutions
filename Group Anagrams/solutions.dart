class Solution {
  List<List<String>> groupAnagrams(List<String> strs) {
    Map<String, List<String>> groups = {};

    for (String s in strs) {
      List<String> characters = s.split('');
      characters.sort();
      String sortedKey = characters.join('');

      if (!groups.containsKey(sortedKey)) {
        groups[sortedKey] = [];
      }

      groups[sortedKey]!.add(s);
    }

    return groups.values.toList();
  }
}
