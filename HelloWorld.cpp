#include <iostream>
#include <vector>
#include <map>
#include <algorithm>

std::map<int, int> findHistogram(const std::vector<int>& arr) {
    std::map<int, int> histogram;
    for (int value : arr) {
        histogram[value]++;
    }
    return histogram;
}

void printHistogram(const std::map<int, int>& histogram) {
    std::cout << "\nHistogram Results:" << std::endl;
    std::cout << "Value\tFrequency" << std::endl;
    std::cout << "-----\t---------" << std::endl;

    for (const auto& pair : histogram) {
        std::cout << pair.first << "\t" << pair.second << std::endl;
    }
}

void testHistogram() {
    std::vector<int> testArray = {1, 2, 3, 2, 4, 1, 5, 2, 3, 1, 6, 4, 2, 1};

    std::cout << "Test Array: ";
    for (int val : testArray) {
        std::cout << val << " ";
    }
    std::cout << std::endl;

    std::map<int, int> histogram = findHistogram(testArray);
    printHistogram(histogram);
}

int main() {
    std::cout << "Hello, World!" << std::endl;
    std::cout << "\n=== Histogram Test ===" << std::endl;

    testHistogram();

    return 0;
}
