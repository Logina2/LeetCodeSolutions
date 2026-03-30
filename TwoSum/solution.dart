class Solution {
  List<int> twoSum(List<int> nums, int target) {
    Map<int, int> visitedNums = {};

    for (int i = 0; i < nums.length; i++) {
      int currentNum = nums[i];
      int complement = target - currentNum;

      if (visitedNums.containsKey(complement)) {
        return [visitedNums[complement]!, i];
      }

      visitedNums[currentNum] = i;
    }

    return [];
  }
}
