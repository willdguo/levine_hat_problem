// Exact upper bound in the signed, five-bucket game with one outside X sign.
// The input word in each mixed bucket has six possible head configurations.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <utility>
#include <vector>

using Column = std::array<int, 6>;
using Tuple = std::array<int, 5>;
constexpr int bound = 404;  // denominator 1024
constexpr int keys = 16807;  // 7^5
constexpr std::array<int, 5> powers{1, 7, 49, 343, 2401};
constexpr std::array<int, 14> thresholds{7, 8, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 1, 0};
std::array<std::array<int16_t, thresholds.size()>, keys> hinges{}, outside_hinges{};
std::vector<Column> profiles, maxima;
std::vector<std::vector<Column>> signed_columns;
std::vector<std::vector<int>> assigned;
long long maximal_tuples = 0, final_tuples = 0, signed_cases = 0;
int largest_remaining = 0;

int phase(int word, int j) {
    return (word >> j & 1) ? 1 : -1;
}

bool dominated(const Column &lower, const Column &upper) {
    for (int i = 0; i < 6; ++i) {
        if (lower[i] > upper[i]) return false;
    }
    return true;
}

std::vector<Tuple> class_zero(int first_tie, int second_tie) {
    const Tuple first{-1, -1, 1, -1, 1}, second{-1, 1, -1, 1, 1};
    std::map<Tuple, int> tie_choice;
    for (auto entry : {std::make_pair(first, first_tie), std::make_pair(second, second_tie)}) {
        Tuple word = entry.first;
        for (int j = 0; j < 5; ++j) {
            tie_choice[word] = (entry.second - j + 5) % 5;
            std::rotate(word.begin(), word.begin() + 1, word.end());
        }
    }
    std::vector<Tuple> result;
    for (int v = 1; v < 31; ++v) {
        Tuple x{};
        for (int i = 0; i < 5; ++i) x[i] = phase(v, i);
        std::vector<int> falls;
        for (int i = 0; i < 5; ++i) if (x[i] > x[(i + 1) % 5]) falls.push_back(i);
        assert(falls.size() == 1 || falls.size() == 2);
        int selected = falls.size() == 1 ? falls.front() : tie_choice.at(x);
        assert(std::find(falls.begin(), falls.end(), selected) != falls.end());
        if (selected == 0) result.push_back(x);
    }
    assert(result.size() == 6);
    return result;
}

void prepare_columns(const std::vector<Tuple> &words) {
    std::map<Column, std::set<Column>> choices;
    for (int pattern = 0; pattern < 729; ++pattern) {
        int digits = pattern;
        Column column{};
        for (int k = 0; k < 6; ++k) {
            int sign = digits % 3 - 1;
            digits /= 3;
            const Tuple &x = words[k];
            if (sign == 0) {
                ++column[5];
            } else {
                for (int i = 0; i < 5; ++i) column[i] += sign * x[i];
            }
        }
        Column magnitude = column;
        for (int &v : magnitude) v = std::abs(v);
        if (column[5] == 0) {
            Column opposite = column;
            for (int &v : opposite) v = -v;
            column = std::max(column, opposite);
        }
        choices[magnitude].insert(column);
    }
    for (const auto &[magnitude, signs] : choices) {
        profiles.push_back(magnitude);
        signed_columns.emplace_back(signs.begin(), signs.end());
    }
    for (const auto &p : profiles) {
        bool maximal = std::none_of(profiles.begin(), profiles.end(), [&](const Column &q) {
            return p != q && dominated(p, q);
        });
        if (maximal) maxima.push_back(p);
    }
    assigned.resize(maxima.size());
    for (size_t i = 0; i < profiles.size(); ++i) {
        auto first = std::find_if(maxima.begin(), maxima.end(), [&](const Column &q) {
            return dominated(profiles[i], q);
        });
        assert(first != maxima.end());
        assigned[first - maxima.begin()].push_back(static_cast<int>(i));
    }
}

void prepare_hinges() {
    for (int key = 0; key < keys; ++key) {
        std::array<std::array<int, thresholds.size()>, 5> shifted{};
        for (int z = 0; z < 32; ++z) {
            int score = 0;
            for (int j = 0; j < 5; ++j) score += phase(z, j) * (key / powers[j] % 7);
            for (size_t l = 0; l < thresholds.size(); ++l) {
                int excess = score - thresholds[l];
                hinges[key][l] += std::max(0, excess);
                for (int j = 0; j < 5; ++j) {
                    shifted[j][l] += std::max(0, excess + 2 * phase(z, j));
                }
            }
        }
        for (size_t l = 0; l < thresholds.size(); ++l) {
            int peak = 0;
            for (const auto &row : shifted) peak = std::max(peak, row[l]);
            outside_hinges[key][l] = 2 * peak;
        }
    }
}

bool needs_signed_check(const Tuple &ids, const std::vector<Column> &alphabet) {
    Column key{};
    for (int j = 0; j < 5; ++j) {
        const auto &p = alphabet[ids[j]];
        for (int i = 0; i < 5; ++i) key[(i + j) % 5] += p[i] * powers[j];
        key[5] += p[5] * powers[j];
    }
    for (size_t l = 0; l < thresholds.size(); ++l) {
        int value = 32 * thresholds[l] + outside_hinges[key[5]][l];
        for (int i = 0; i < 5; ++i) value += hinges[key[i]][l];
        if (value <= bound) return false;
    }
    return true;
}

void exact_evaluation(const std::array<Column, 5> &columns) {
    ++signed_cases;
    std::array<int, 32> head_max{}, outside{};
    for (int z = 0; z < 32; ++z) {
        Tuple head{};
        for (int j = 0; j < 5; ++j) {
            int sign = phase(z, j);
            for (int i = 0; i < 5; ++i) head[(i + j) % 5] += sign * columns[j][i];
            outside[z] += sign * columns[j][5];
        }
        head_max[z] = *std::max_element(head.begin(), head.end());
    }
    for (int a = 0; a < 10; ++a) {
        for (int b = 0; b < 10; ++b) {
            int sum = 0;
            for (int z = 0; z < 32; ++z) {
                int plus = outside[z] + (a < 5 ? 2 : -2) * phase(z, a % 5);
                int minus = -outside[z] + (b < 5 ? 2 : -2) * phase(z, b % 5);
                sum += std::max({head_max[z], plus, minus});
            }
            largest_remaining = std::max(largest_remaining, sum);
        }
    }
}

void choose_signs(int depth, const Tuple &ids, std::array<Column, 5> &columns) {
    if (depth == 5) {
        exact_evaluation(columns);
        return;
    }
    for (const auto &s : signed_columns[ids[depth]]) {
        columns[depth] = s;
        choose_signs(depth + 1, ids, columns);
    }
}

void choose_profiles(int depth, const Tuple &majorants, Tuple &ids) {
    if (depth == 5) {
        if (needs_signed_check(ids, profiles)) {
            ++final_tuples;
            std::array<Column, 5> columns{};
            choose_signs(0, ids, columns);
        }
        return;
    }
    for (int i : assigned[majorants[depth]]) {
        ids[depth] = i;
        choose_profiles(depth + 1, majorants, ids);
    }
}

bool least_rotation(const Tuple &ids) {
    for (int start = 1; start < 5; ++start) {
        for (int i = 0; i < 5; ++i) {
            int rotated = ids[(i + start) % 5];
            if (ids[i] < rotated) break;
            if (ids[i] > rotated) return false;
        }
    }
    return true;
}

void choose_maxima(int depth, Tuple &ids) {
    if (depth == 5) {
        if (!least_rotation(ids)) return;
        ++maximal_tuples;
        if (needs_signed_check(ids, maxima)) {
            Tuple smaller{};
            choose_profiles(0, ids, smaller);
        }
        return;
    }
    int start = depth == 0 ? 0 : ids[0];
    for (int i = start; i < static_cast<int>(maxima.size()); ++i) {
        ids[depth] = i;
        choose_maxima(depth + 1, ids);
    }
}

int main() {
    prepare_hinges();
    const std::array<int, 4> expected_profiles{72, 81, 81, 126};
    const std::array<int, 4> expected_signs{300, 323, 323, 593};
    const std::array<int, 4> expected_maxima{368, 404, 404, 404};
    int example = 0;
    for (int a : {2, 4}) {
        for (int b : {1, 4}) {
            profiles.clear();
            maxima.clear();
            signed_columns.clear();
            assigned.clear();
            maximal_tuples = final_tuples = signed_cases = largest_remaining = 0;
            prepare_columns(class_zero(a, b));
            Tuple ids{};
            choose_maxima(0, ids);
            std::cout << "tie choices " << a << ',' << b << ", " << profiles.size()
                      << " absolute profiles, " << maxima.size() << " maximal, " << maximal_tuples
                      << " cyclic tuples, " << final_tuples << " residual profiles, " << signed_cases
                      << " signed configurations, largest residual " << largest_remaining << "/1024\n";
            if (profiles.size() != 109 || maxima.size() != 39 || maximal_tuples != 18044871
                || final_tuples != expected_profiles[example] || signed_cases != expected_signs[example]
                || largest_remaining != expected_maxima[example]) return 1;
            ++example;
        }
    }
    return 0;
}
