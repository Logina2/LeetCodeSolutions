class Solution {
  List<int> topKFrequent(List<int> nums, int k) {
    Map<int, int> countMap = {};
    for (int num in nums) {
      countMap[num] = (countMap[num] ?? 0) + 1;
    }

    List<List<int>> buckets = List.generate(nums.length + 1, (_) => []);

    countMap.forEach((num, frequency) {
      buckets[frequency].add(num);
    });

    List<int> result = [];
    for (int i = buckets.length - 1; i >= 0; i--) {
      for (int num in buckets[i]) {
        result.add(num);
        if (result.length == k) {
          return result;
        }
      }
    }

    return result;
  }
}
