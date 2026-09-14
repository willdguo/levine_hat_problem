#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <sys/resource.h>
#include <tuple>
#include <utility>
#include <vector>

namespace {

using Word = std::array<std::uint8_t, 14>;
using u128 = unsigned __int128;

constexpr std::uint64_t DOMAIN_SIZE = 65766991ULL;
constexpr std::uint64_t INTERFACE_SIZE = 56656567ULL;
constexpr std::uint16_t ALL_TOKENS = (1U << 14U) - 1U;

[[noreturn]] void fail(const std::string& message) { throw std::runtime_error(message); }

std::uint64_t peak_rss_kib() {
    struct rusage usage {};
    if (getrusage(RUSAGE_SELF, &usage) != 0) return 0;
#if defined(__APPLE__)
    return static_cast<std::uint64_t>(usage.ru_maxrss / 1024);
#else
    return static_cast<std::uint64_t>(usage.ru_maxrss);
#endif
}

struct Context {
    std::chrono::steady_clock::time_point start = std::chrono::steady_clock::now();
    std::uint64_t transforms = 0;
    std::uint64_t enumerated_leaves = 0;
    std::uint64_t expectation_terms = 0;
    static constexpr double DEADLINE_SECONDS = 1800.0;
    static constexpr std::uint64_t TRANSFORM_CAP = 500000000ULL;
    static constexpr std::uint64_t EXPECTATION_TERM_CAP = 1500000000ULL;

    void check(const std::string& phase) const {
        const double elapsed = std::chrono::duration<double>(
                                   std::chrono::steady_clock::now() - start)
                                   .count();
        if (elapsed > DEADLINE_SECONDS) fail("internal timeout at " + phase);
        if (peak_rss_kib() > 2ULL * 1024ULL * 1024ULL) fail("RSS cap at " + phase);
    }

    void add_transforms(std::uint64_t count) {
        if (count > TRANSFORM_CAP - transforms) fail("affine transform cap");
        transforms += count;
        if ((transforms & ((1ULL << 20U) - 1U)) < count) check("affine transforms");
    }

    void add_terms(std::uint64_t count) {
        if (count > EXPECTATION_TERM_CAP - expectation_terms) fail("expectation term cap");
        expectation_terms += count;
    }
};

class Bitset {
  public:
    explicit Bitset(std::uint64_t bits) : words_((bits + 63U) / 64U, 0), bits_(bits) {}

    bool get(std::uint64_t index) const {
        if (index >= bits_) fail("bitset read out of range");
        return ((words_[index >> 6U] >> (index & 63U)) & 1ULL) != 0;
    }

    bool set(std::uint64_t index) {
        if (index >= bits_) fail("bitset write out of range");
        std::uint64_t& word = words_[index >> 6U];
        const std::uint64_t mask = 1ULL << (index & 63U);
        const bool prior = (word & mask) != 0;
        word |= mask;
        if (!prior) ++count_;
        return !prior;
    }

    std::uint64_t count() const { return count_; }

  private:
    std::vector<std::uint64_t> words_;
    std::uint64_t bits_ = 0;
    std::uint64_t count_ = 0;
};

std::string word_string(const Word& word) {
    std::ostringstream out;
    for (int i = 0; i < 14; ++i) {
        if (i != 0) out << ',';
        out << unsigned(word[i]);
    }
    return out.str();
}

int classes_of(const Word& word) {
    int maximum = 0;
    for (std::uint8_t value : word) maximum = std::max(maximum, int(value));
    return maximum + 1;
}

int validate_word(const Word& word) {
    if (word[0] != 0) fail("RGS does not start at zero");
    int maximum = 0;
    for (int position = 1; position < 14; ++position) {
        if (word[position] > maximum + 1) fail("RGS first-occurrence violation");
        maximum = std::max(maximum, int(word[position]));
    }
    for (int position = 0; position < 14; position += 2) {
        if (word[position] == word[position + 1]) fail("non-separated endpoint pair");
    }
    return maximum + 1;
}

Word parse_word(const std::string& text) {
    Word word {};
    std::size_t begin = 0;
    int position = 0;
    while (true) {
        if (position >= 14 || begin >= text.size()) fail("bad 14-token word");
        const std::size_t end = text.find(',', begin);
        const std::string field = text.substr(
            begin, end == std::string::npos ? std::string::npos : end - begin);
        if (field.empty() || (field.size() > 1 && field.front() == '0')) {
            fail("noncanonical decimal word field");
        }
        std::size_t used = 0;
        const unsigned long value = std::stoul(field, &used, 10);
        if (used != field.size() || value >= 14) fail("bad word label");
        word[position++] = static_cast<std::uint8_t>(value);
        if (end == std::string::npos) break;
        begin = end + 1;
    }
    if (position != 14) fail("word token count mismatch");
    validate_word(word);
    return word;
}

struct Loss {
    std::uint64_t numerator = 0;
    std::uint64_t denominator = 1;
};

Loss reduce_loss(std::uint64_t numerator, std::uint64_t denominator) {
    if (denominator == 0) fail("zero loss denominator");
    const std::uint64_t divisor = std::gcd(numerator, denominator);
    return {numerator / divisor, denominator / divisor};
}

Loss parse_loss(const std::string& text) {
    const std::size_t slash = text.find('/');
    if (slash == std::string::npos || text.find('/', slash + 1) != std::string::npos) {
        fail("bad loss token");
    }
    std::size_t used_n = 0;
    std::size_t used_d = 0;
    const auto n = std::stoull(text.substr(0, slash), &used_n, 10);
    const auto d = std::stoull(text.substr(slash + 1), &used_d, 10);
    if (used_n != slash || used_d != text.size() - slash - 1 || d == 0 ||
        (d & (d - 1U)) != 0 || std::gcd(n, d) != 1) {
        fail("non-reduced dyadic loss token");
    }
    return {n, d};
}

bool operator==(const Loss& left, const Loss& right) {
    return static_cast<u128>(left.numerator) * right.denominator ==
           static_cast<u128>(right.numerator) * left.denominator;
}

int threshold_bucket(const Loss& loss) {
    const u128 left = static_cast<u128>(16) * loss.numerator;
    const u128 right = static_cast<u128>(9) * loss.denominator;
    return left < right ? 0 : (left == right ? 1 : 2);
}

std::string loss_string(const Loss& loss) {
    return std::to_string(loss.numerator) + "/" + std::to_string(loss.denominator);
}

struct Ranker {
    std::array<std::array<std::uint64_t, 17>, 7> descendants {};
    std::array<std::array<std::uint64_t, 15>, 8> class_recurrence {};

    Ranker() {
        for (int k = 0; k <= 16; ++k) descendants[0][k] = 1;
        for (int remaining = 1; remaining <= 6; ++remaining) {
            for (int k = 2; k <= 14; ++k) {
                descendants[remaining][k] =
                    std::uint64_t(k) * (k - 1) * descendants[remaining - 1][k] +
                    std::uint64_t(2 * k) * descendants[remaining - 1][k + 1] +
                    descendants[remaining - 1][k + 2];
            }
        }
        class_recurrence[1][2] = 1;
        for (int depth = 1; depth < 7; ++depth) {
            for (int k = 2; k <= 2 * depth; ++k) {
                const std::uint64_t value = class_recurrence[depth][k];
                class_recurrence[depth + 1][k] += value * std::uint64_t(k) * (k - 1);
                class_recurrence[depth + 1][k + 1] += value * std::uint64_t(2 * k);
                class_recurrence[depth + 1][k + 2] += value;
            }
        }
        if (descendants[6][2] != DOMAIN_SIZE) fail("descendant recurrence mismatch");
        std::uint64_t total = 0;
        for (int k = 2; k <= 14; ++k) total += class_recurrence[7][k];
        if (total != DOMAIN_SIZE) fail("class recurrence mismatch");
    }

    std::uint64_t rank(const Word& word) const {
        validate_word(word);
        if (word[0] != 0 || word[1] != 1) fail("forced first pair mismatch");
        std::uint64_t answer = 0;
        int k = 2;
        for (int depth = 1; depth < 7; ++depth) {
            const int remaining = 6 - depth;
            const int u = word[2 * depth];
            const int v = word[2 * depth + 1];
            if (u < 0 || u > k) fail("rank first endpoint out of range");
            const std::uint64_t old_u_block =
                std::uint64_t(k - 1) * descendants[remaining][k] +
                descendants[remaining][k + 1];
            answer += std::uint64_t(u) * old_u_block;
            if (u < k) {
                if (v < 0 || v > k || v == u) fail("rank old-u second endpoint invalid");
                if (v < k) {
                    const int old_before = v - (u < v ? 1 : 0);
                    answer += std::uint64_t(old_before) * descendants[remaining][k];
                } else {
                    answer += std::uint64_t(k - 1) * descendants[remaining][k];
                    ++k;
                }
            } else {
                if ((v < 0 || v >= k) && v != k + 1) {
                    fail("rank new-u second endpoint invalid");
                }
                if (v < k) {
                    answer += std::uint64_t(v) * descendants[remaining][k + 1];
                    ++k;
                } else {
                    answer += std::uint64_t(k) * descendants[remaining][k + 1];
                    k += 2;
                }
            }
        }
        if (answer >= DOMAIN_SIZE) fail("rank outside domain");
        return answer;
    }

    Word unrank(std::uint64_t rank_value) const {
        if (rank_value >= DOMAIN_SIZE) fail("unrank outside domain");
        Word word {};
        word[0] = 0;
        word[1] = 1;
        int k = 2;
        for (int depth = 1; depth < 7; ++depth) {
            const int remaining = 6 - depth;
            bool chosen = false;
            for (int u = 0; u <= k && !chosen; ++u) {
                const int maximum_v = u < k ? k : k + 1;
                for (int v = 0; v <= maximum_v; ++v) {
                    if (v == u) continue;
                    const int next_k = std::max(k, std::max(u, v) + 1);
                    const std::uint64_t block = descendants[remaining][next_k];
                    if (rank_value >= block) {
                        rank_value -= block;
                        continue;
                    }
                    word[2 * depth] = static_cast<std::uint8_t>(u);
                    word[2 * depth + 1] = static_cast<std::uint8_t>(v);
                    k = next_k;
                    chosen = true;
                    break;
                }
            }
            if (!chosen) fail("unrank choice failure");
        }
        if (rank_value != 0 || rank(word) >= DOMAIN_SIZE) fail("unrank residual failure");
        return word;
    }
};

int parity(unsigned value) { return std::popcount(value) & 1U; }

struct LossTables {
    std::array<std::uint8_t, 1U << 14U> direct {};
    std::array<std::uint8_t, 1U << 14U> walsh {};
    std::array<std::int64_t, 1U << 14U> fourier_direct {};
    std::array<std::int64_t, 1U << 14U> fourier_walsh {};
    Context* context = nullptr;

    explicit LossTables(Context& supplied) : context(&supplied) {
        for (unsigned mask = 0; mask < direct.size(); ++mask) {
            int best_literal = 8;
            int best_cut_direct = 8;
            int best_cut_walsh = 8;
            for (int row = 0; row < 16; ++row) {
                int literal = 0;
                int cut_direct = 0;
                int cut_walsh = 0;
                for (int a = 1; a <= 7; ++a) {
                    const int endpoint0 = (mask >> (2 * (a - 1))) & 1U;
                    const int endpoint1 = (mask >> (2 * (a - 1) + 1)) & 1U;
                    const int selected = parity(unsigned(a & row)) ? endpoint0 : endpoint1;
                    literal += std::max(endpoint0, endpoint1) - selected;
                    if (endpoint0 != endpoint1) {
                        cut_direct += parity(unsigned(a & row)) != endpoint0;
                        cut_walsh += parity(unsigned(a & row)) != endpoint1;
                    }
                }
                best_literal = std::min(best_literal, literal);
                best_cut_direct = std::min(best_cut_direct, cut_direct);
                best_cut_walsh = std::min(best_cut_walsh, cut_walsh);
            }
            if (best_literal != best_cut_direct) fail("literal/cut mask loss mismatch");
            direct[mask] = static_cast<std::uint8_t>(best_literal);
            walsh[mask] = static_cast<std::uint8_t>(best_cut_walsh);
        }
        for (unsigned mask = 0; mask < direct.size(); ++mask) {
            if (direct[mask] != walsh[mask ^ ALL_TOKENS]) {
                fail("endpoint-polarity complement identity mismatch");
            }
            fourier_direct[mask] = direct[mask];
            fourier_walsh[mask] = walsh[mask];
        }
        for (unsigned length = 1; length < direct.size(); length <<= 1U) {
            for (unsigned begin = 0; begin < direct.size(); begin += 2U * length) {
                for (unsigned offset = 0; offset < length; ++offset) {
                    const auto d0 = fourier_direct[begin + offset];
                    const auto d1 = fourier_direct[begin + offset + length];
                    const auto w0 = fourier_walsh[begin + offset];
                    const auto w1 = fourier_walsh[begin + offset + length];
                    fourier_direct[begin + offset] = d0 + d1;
                    fourier_direct[begin + offset + length] = d0 - d1;
                    fourier_walsh[begin + offset] = w0 + w1;
                    fourier_walsh[begin + offset + length] = w0 - w1;
                }
            }
        }
        for (unsigned mask = 0; mask < direct.size(); ++mask) {
            const std::int64_t expected =
                (std::popcount(mask) & 1U) ? -fourier_direct[mask] : fourier_direct[mask];
            if (fourier_walsh[mask] != expected) fail("Fourier polarity identity mismatch");
        }
    }

    std::array<std::uint16_t, 14> class_masks(const Word& word, int classes) const {
        std::array<std::uint16_t, 14> masks {};
        for (int token = 0; token < 14; ++token) {
            if (word[token] >= classes) fail("class-mask label overflow");
            masks[word[token]] |= static_cast<std::uint16_t>(1U << token);
        }
        return masks;
    }

    Loss evaluate_primal(const Word& word) {
        const int classes = classes_of(word);
        const auto masks = class_masks(word, classes);
        const std::uint64_t states = 1ULL << classes;
        context->add_terms(states);
        std::uint64_t total_direct = 0;
        std::uint64_t total_walsh = 0;
        std::uint64_t prior_gray = 0;
        std::uint16_t token_mask = 0;
        for (std::uint64_t index = 0; index < states; ++index) {
            const std::uint64_t gray = index ^ (index >> 1U);
            if (index != 0) {
                const unsigned changed = std::countr_zero(gray ^ prior_gray);
                token_mask ^= masks[changed];
            }
            prior_gray = gray;
            total_direct += direct[token_mask];
            total_walsh += walsh[token_mask];
        }
        if (total_direct != total_walsh) fail("full-state endpoint-polarity expectation mismatch");
        return reduce_loss(total_direct, states);
    }

    Loss evaluate_dual(const Word& word) {
        const int classes = classes_of(word);
        const auto masks = class_masks(word, classes);
        std::array<std::uint16_t, 12> basis {};
        int dimension = 0;
        for (int cls = 0; cls < classes; ++cls) {
            if (masks[cls] == 0) fail("empty active class");
            const unsigned pivot = std::countr_zero(unsigned(masks[cls]));
            std::uint16_t rest = static_cast<std::uint16_t>(masks[cls] & ~(1U << pivot));
            while (rest != 0) {
                const unsigned token = std::countr_zero(unsigned(rest));
                rest &= static_cast<std::uint16_t>(rest - 1U);
                basis[dimension++] = static_cast<std::uint16_t>((1U << pivot) | (1U << token));
            }
        }
        if (dimension != 14 - classes) fail("dual-subspace dimension mismatch");
        const std::uint64_t states = 1ULL << dimension;
        context->add_terms(states);
        std::int64_t sum_direct = 0;
        std::int64_t sum_walsh = 0;
        std::uint64_t prior_gray = 0;
        std::uint16_t mask = 0;
        for (std::uint64_t index = 0; index < states; ++index) {
            const std::uint64_t gray = index ^ (index >> 1U);
            if (index != 0) {
                const unsigned changed = std::countr_zero(gray ^ prior_gray);
                mask ^= basis[changed];
            }
            prior_gray = gray;
            if ((std::popcount(mask) & 1U) != 0) fail("odd dual mask");
            sum_direct += fourier_direct[mask];
            sum_walsh += fourier_walsh[mask];
        }
        if (sum_direct < 0 || sum_direct != sum_walsh) {
            fail("dual endpoint-polarity expectation mismatch");
        }
        return reduce_loss(static_cast<std::uint64_t>(sum_direct), 1U << 14U);
    }

    Loss evaluate(const Word& word) {
        const int classes = classes_of(word);
        return classes <= 7 ? evaluate_primal(word) : evaluate_dual(word);
    }

    Loss evaluate_both_routes(const Word& word) {
        const Loss primal = evaluate_primal(word);
        const Loss dual = evaluate_dual(word);
        if (!(primal == dual)) fail("primal/Fourier-dual expectation mismatch");
        return primal;
    }
};

unsigned apply_n(std::uint16_t matrix, unsigned vector) {
    unsigned result = 0;
    for (unsigned coordinate = 0; coordinate < 4; ++coordinate) {
        if (((vector >> coordinate) & 1U) != 0) {
            result ^= (static_cast<unsigned>(matrix) >> (4U * coordinate)) & 15U;
        }
    }
    return result;
}

bool invertible(std::uint16_t matrix) {
    std::array<bool, 16> seen {};
    for (unsigned vector = 0; vector < 16; ++vector) {
        const unsigned image = apply_n(matrix, vector);
        if (seen[image]) return false;
        seen[image] = true;
    }
    return true;
}

bool preserves_u(std::uint16_t matrix) {
    unsigned images = 0;
    for (unsigned label = 1; label <= 7; ++label) images |= 1U << apply_n(matrix, label);
    return images == 0x00feU;
}

struct Permutation {
    std::array<std::uint8_t, 14> destination {};
};

using GL3Map = std::array<std::uint8_t, 8>;

struct GroupData {
    std::vector<Permutation> effective;
    std::vector<GL3Map> gl3_maps;
    std::uint64_t full_count = 0;
    std::uint64_t kernel = 0;
};

GroupData make_group(const LossTables& tables, Context& context) {
    std::set<std::array<std::uint8_t, 14>> matrix_action;
    std::uint64_t full_count = 0;
    for (unsigned bits = 0; bits < 65536; ++bits) {
        const auto matrix = static_cast<std::uint16_t>(bits);
        if (!invertible(matrix) || !preserves_u(matrix)) continue;
        for (unsigned translation = 0; translation < 16; ++translation) {
            ++full_count;
            std::array<std::uint8_t, 14> destination {};
            std::array<bool, 14> seen {};
            for (int label = 1; label <= 7; ++label) {
                const unsigned image_label = apply_n(matrix, unsigned(label));
                if (image_label < 1 || image_label > 7) fail("G7 image escaped U");
                for (int endpoint = 0; endpoint < 2; ++endpoint) {
                    const int source = 2 * (label - 1) + endpoint;
                    const int image_endpoint = endpoint ^ parity(unsigned(label) & translation);
                    const int target = 2 * (int(image_label) - 1) + image_endpoint;
                    if (seen[target]) fail("G7 token collision");
                    seen[target] = true;
                    destination[source] = static_cast<std::uint8_t>(target);
                }
            }
            matrix_action.insert(destination);
        }
    }
    if (full_count != 21504 || matrix_action.size() != 1344) {
        fail("full/effective G7 order mismatch");
    }

    std::vector<GL3Map> maps;
    std::set<std::array<std::uint8_t, 14>> basis_action;
    for (int a = 1; a <= 7; ++a) {
        for (int b = 1; b <= 7; ++b) {
            if (b == a) continue;
            for (int c = 1; c <= 7; ++c) {
                if (c == a || c == b || c == (a ^ b)) continue;
                GL3Map mapping {};
                for (int x = 0; x < 8; ++x) {
                    mapping[x] = static_cast<std::uint8_t>(
                        ((x & 1) ? a : 0) ^ ((x & 2) ? b : 0) ^ ((x & 4) ? c : 0));
                }
                maps.push_back(mapping);
                for (int translation = 0; translation < 8; ++translation) {
                    std::array<std::uint8_t, 14> destination {};
                    for (int label = 1; label <= 7; ++label) {
                        for (int endpoint = 0; endpoint < 2; ++endpoint) {
                            const int source = 2 * (label - 1) + endpoint;
                            destination[source] = static_cast<std::uint8_t>(
                                2 * (mapping[label] - 1) +
                                (endpoint ^ parity(unsigned(label & translation))));
                        }
                    }
                    basis_action.insert(destination);
                }
            }
        }
    }
    if (maps.size() != 168 || std::set<GL3Map>(maps.begin(), maps.end()).size() != 168 ||
        basis_action.size() != 1344 || basis_action != matrix_action) {
        fail("independent GL3/effective-G7 reconstruction mismatch");
    }

    GroupData group;
    group.gl3_maps = maps;
    group.full_count = full_count;
    group.kernel = full_count / matrix_action.size();
    for (const auto& destination : matrix_action) group.effective.push_back({destination});
    if (group.kernel != 16) fail("G7 kernel mismatch");

    for (const auto& permutation : group.effective) {
        for (unsigned mask = 0; mask <= ALL_TOKENS; ++mask) {
            unsigned transformed = 0;
            unsigned remaining = mask;
            while (remaining != 0) {
                const unsigned source = std::countr_zero(remaining);
                remaining &= remaining - 1U;
                transformed |= 1U << permutation.destination[source];
            }
            if (tables.direct[mask] != tables.direct[transformed] ||
                tables.walsh[mask] != tables.walsh[transformed]) {
                fail("G7 loss-table invariance mismatch");
            }
        }
        context.check("G7 loss invariance");
    }
    return group;
}

Word transform_word(const Word& word, const Permutation& permutation) {
    std::array<int, 14> raw {};
    raw.fill(-1);
    for (int source = 0; source < 14; ++source) {
        const int target = permutation.destination[source];
        if (raw[target] != -1) fail("transformed token collision");
        raw[target] = word[source];
    }
    std::array<int, 14> rename {};
    rename.fill(-1);
    int next = 0;
    Word output {};
    for (int position = 0; position < 14; ++position) {
        const int prior = raw[position];
        if (prior < 0 || prior >= 14) fail("transformed class label invalid");
        if (rename[prior] < 0) rename[prior] = next++;
        output[position] = static_cast<std::uint8_t>(rename[prior]);
    }
    if (validate_word(output) != classes_of(word)) fail("transformed RGS invalid");
    return output;
}

struct Record {
    Word word {};
    int classes = 0;
    Loss loss {};
    std::uint64_t orbit_size = 0;
    std::uint64_t stabilizer = 0;
    std::uint64_t generated_members = 0;
};

std::vector<Record> read_interface(const std::string& path) {
    std::ifstream input(path, std::ios::binary);
    if (!input) fail("cannot open authenticated interface");
    std::string line;
    if (!std::getline(input, line) || line != "R_DIRECT_WAVE4_S15_G7_CORE_INTERFACE_V5") {
        fail("interface identifier mismatch");
    }
    const std::string semantics =
        "semantics=canonical retained separated RGS on frequencies 1..7; exact loss is E rho_7; orbit under effective G7; every omitted all-separated depth7 partition has E rho_7 >= 9/16";
    if (!std::getline(input, line) || line != semantics) fail("interface semantics mismatch");
    if (!std::getline(input, line) ||
        line != "columns:canonical classes loss orbit_size stabilizer generated_members") {
        fail("interface columns mismatch");
    }
    std::vector<Record> records;
    while (std::getline(input, line)) {
        if (line.empty()) fail("blank interface record");
        std::istringstream row(line);
        std::string word_text;
        std::string loss_text;
        Record record;
        if (!(row >> word_text >> record.classes >> loss_text >> record.orbit_size >>
              record.stabilizer >> record.generated_members)) {
            fail("truncated interface row");
        }
        std::string extra;
        if (row >> extra) fail("extra interface field");
        record.word = parse_word(word_text);
        record.loss = parse_loss(loss_text);
        if (record.classes != classes_of(record.word) || record.generated_members == 0) {
            fail("interface class/generated mismatch");
        }
        if (!records.empty() && !(records.back().word < record.word)) {
            fail("interface canonical names not strictly sorted");
        }
        records.push_back(record);
    }
    if (!input.eof() || records.size() != 44928) fail("interface record-count/read mismatch");
    return records;
}

Word canonical_partition(const std::array<std::array<int, 2>, 7>& edges) {
    std::array<int, 14> rename {};
    rename.fill(-1);
    int next = 0;
    Word word {};
    for (int edge = 0; edge < 7; ++edge) {
        for (int endpoint = 0; endpoint < 2; ++endpoint) {
            const int old = edges[edge][endpoint];
            if (old < 0 || old >= 14) fail("sharp template class label invalid");
            if (rename[old] < 0) rename[old] = next++;
            word[2 * edge + endpoint] = static_cast<std::uint8_t>(rename[old]);
        }
    }
    validate_word(word);
    return word;
}

struct CatalogData {
    Bitset membership {DOMAIN_SIZE};
    std::vector<std::uint64_t> ids;
    std::array<std::uint64_t, 5> template_sizes {};
};

CatalogData build_catalog(const GroupData& group, const Ranker& ranker) {
    const std::array<std::array<std::array<int, 2>, 7>, 5> templates {{
        {{{0, 1}, {0, 1}, {2, 3}, {0, 2}, {1, 2}, {1, 3}, {0, 3}}},
        {{{0, 1}, {0, 1}, {0, 2}, {0, 3}, {1, 3}, {1, 3}, {0, 3}}},
        {{{0, 1}, {0, 1}, {2, 3}, {0, 4}, {1, 4}, {1, 4}, {0, 4}}},
        {{{0, 1}, {0, 2}, {0, 3}, {0, 4}, {1, 4}, {2, 4}, {3, 4}}},
        {{{0, 1}, {0, 2}, {0, 3}, {0, 4}, {1, 4}, {2, 4}, {4, 5}}},
    }};
    const std::array<std::uint64_t, 5> expected {1344, 672, 112, 448, 1344};
    CatalogData catalog;
    std::set<std::uint64_t> global;
    for (int kind = 0; kind < 5; ++kind) {
        std::set<std::uint64_t> orbit;
        for (int orientation = 0; orientation < 128; ++orientation) {
            bool allowed = false;
            if (kind < 3) {
                allowed = parity(unsigned(orientation & 75)) == 0 &&
                          parity(unsigned(orientation & 51)) == 0;
            } else if (kind == 3) {
                allowed = parity(unsigned(orientation & 75)) == 0 &&
                          parity(unsigned(orientation & 45)) == 0 &&
                          parity(unsigned(orientation & 30)) == 0;
            } else {
                allowed = parity(unsigned(orientation & 75)) == 1 &&
                          parity(unsigned(orientation & 45)) == 0 &&
                          parity(unsigned(orientation & 30)) == 0;
            }
            if (!allowed) continue;
            std::array<std::array<int, 2>, 7> oriented {};
            for (int edge = 0; edge < 7; ++edge) {
                oriented[edge] = templates[kind][edge];
                if (((orientation >> edge) & 1) != 0) {
                    std::swap(oriented[edge][0], oriented[edge][1]);
                }
            }
            for (const GL3Map& mapping : group.gl3_maps) {
                std::array<std::array<int, 2>, 7> transformed {};
                std::array<bool, 7> seen {};
                for (int label = 1; label <= 7; ++label) {
                    const int target = mapping[label] - 1;
                    if (target < 0 || target >= 7 || seen[target]) fail("bad sharp GL3 map");
                    seen[target] = true;
                    transformed[target] = oriented[label - 1];
                }
                orbit.insert(ranker.rank(canonical_partition(transformed)));
            }
        }
        if (orbit.size() != expected[kind]) fail("sharp template image-size mismatch");
        for (const std::uint64_t id : orbit) {
            if (!global.insert(id).second) fail("sharp template image overlap");
        }
        catalog.template_sizes[kind] = orbit.size();
    }
    if (global.size() != 3920) fail("sharp catalog total mismatch");
    for (const std::uint64_t id : global) {
        if (!catalog.membership.set(id)) fail("sharp catalog duplicate bit");
        catalog.ids.push_back(id);
    }
    return catalog;
}

template <class Callback>
std::uint64_t enumerate_domain(const Ranker& ranker, Context& context, bool verify_rank,
                               Callback&& callback, const std::string& phase) {
    Word word {};
    word[0] = 0;
    word[1] = 1;
    std::uint64_t sequential = 0;
    auto recurse = [&](auto&& self, int depth, int classes) -> void {
        if (depth == 7) {
            if (verify_rank && ranker.rank(word) != sequential) fail("rank/enumeration mismatch");
            callback(word, sequential, classes);
            ++sequential;
            if ((sequential & ((1ULL << 20U) - 1U)) == 0) context.check(phase);
            return;
        }
        for (int u = 0; u <= classes; ++u) {
            const int maximum_v = u < classes ? classes : classes + 1;
            for (int v = 0; v <= maximum_v; ++v) {
                if (v == u) continue;
                word[2 * depth] = static_cast<std::uint8_t>(u);
                word[2 * depth + 1] = static_cast<std::uint8_t>(v);
                const int next_classes = std::max(classes, std::max(u, v) + 1);
                self(self, depth + 1, next_classes);
            }
        }
    };
    recurse(recurse, 1, 2);
    if (sequential != DOMAIN_SIZE) fail("complete enumeration count mismatch");
    context.enumerated_leaves += sequential;
    return sequential;
}

struct SharpOrbit {
    Word canonical {};
    std::uint64_t orbit_size = 0;
    bool in_interface = false;
};

struct ExceptionOrbit {
    Word canonical {};
    int classes = 0;
    Loss loss {};
    std::uint64_t orbit_size = 0;
};

std::string uint128_string(u128 value) {
    if (value == 0) return "0";
    std::string answer;
    while (value != 0) {
        answer.push_back(static_cast<char>('0' + value % 10));
        value /= 10;
    }
    std::reverse(answer.begin(), answer.end());
    return answer;
}

}  // namespace

int main(int argc, char** argv) {
    try {
        if (argc != 5) {
            fail("usage: kill_union_census_v3 INTERFACE OUTPUT CERTIFICATE ADDITIONS");
        }
        Context context;
        const Ranker ranker;
        LossTables tables(context);
        const GroupData group = make_group(tables, context);
        CatalogData catalog = build_catalog(group, ranker);

        for (const std::uint64_t id : catalog.ids) {
            const Word word = ranker.unrank(id);
            const Loss loss = tables.evaluate_both_routes(word);
            if (!(loss == Loss {3, 16})) fail("sharp catalog loss is not 3/16");
        }

        const std::vector<Record> records = read_interface(argv[1]);
        Bitset interface_membership(DOMAIN_SIZE);
        std::uint64_t interface_orbit_sum = 0;
        std::uint64_t interface_sharp_orbits = 0;
        std::uint64_t interface_sharp_relations = 0;
        std::array<std::uint64_t, 15> interface_class_orbits {};
        for (std::size_t index = 0; index < records.size(); ++index) {
            const Record& record = records[index];
            const Loss checked_loss = tables.evaluate(record.word);
            if (!(checked_loss == record.loss) || threshold_bucket(record.loss) != 0) {
                fail("interface representative exact-loss mismatch");
            }
            ++interface_class_orbits[record.classes];
            std::vector<std::uint64_t> orbit;
            orbit.reserve(group.effective.size());
            Word canonical = record.word;
            std::uint64_t effective_stabilizer = 0;
            for (const Permutation& permutation : group.effective) {
                const Word image = transform_word(record.word, permutation);
                canonical = std::min(canonical, image);
                if (image == record.word) ++effective_stabilizer;
                orbit.push_back(ranker.rank(image));
            }
            context.add_transforms(group.effective.size());
            std::sort(orbit.begin(), orbit.end());
            orbit.erase(std::unique(orbit.begin(), orbit.end()), orbit.end());
            if (canonical != record.word || orbit.size() != record.orbit_size ||
                effective_stabilizer * group.kernel != record.stabilizer ||
                record.orbit_size * record.stabilizer != group.full_count ||
                orbit.size() * effective_stabilizer != group.effective.size()) {
                fail("interface canonical/orbit/stabilizer mismatch");
            }
            for (const std::uint64_t id : orbit) {
                if (!interface_membership.set(id)) fail("duplicate image between interface rows");
            }
            interface_orbit_sum += orbit.size();
            if (record.loss == Loss {3, 16}) {
                ++interface_sharp_orbits;
                interface_sharp_relations += orbit.size();
                if (!catalog.membership.get(ranker.rank(record.word))) {
                    fail("interface 3/16 orbit outside sharp catalog");
                }
            }
        }
        if (interface_membership.count() != INTERFACE_SIZE ||
            interface_orbit_sum != INTERFACE_SIZE || interface_sharp_orbits != 5 ||
            interface_sharp_relations != 3136) {
            fail("interface global image reconciliation mismatch");
        }

        Bitset sharp_orbit_seen(DOMAIN_SIZE);
        std::vector<SharpOrbit> sharp_orbits;
        std::uint64_t sharp_seen_relations = 0;
        for (const std::uint64_t id : catalog.ids) {
            if (sharp_orbit_seen.get(id)) continue;
            const Word seed = ranker.unrank(id);
            std::vector<std::uint64_t> orbit;
            orbit.reserve(group.effective.size());
            for (const Permutation& permutation : group.effective) {
                const std::uint64_t image_id = ranker.rank(transform_word(seed, permutation));
                if (!catalog.membership.get(image_id)) fail("sharp catalog not G7 invariant");
                orbit.push_back(image_id);
            }
            context.add_transforms(group.effective.size());
            std::sort(orbit.begin(), orbit.end());
            orbit.erase(std::unique(orbit.begin(), orbit.end()), orbit.end());
            if (orbit.front() != id) fail("sharp orbit canonical rank mismatch");
            const bool in_interface = interface_membership.get(orbit.front());
            for (const std::uint64_t image_id : orbit) {
                if (interface_membership.get(image_id) != in_interface) {
                    fail("interface is not union of sharp G7 orbits");
                }
                sharp_orbit_seen.set(image_id);
            }
            sharp_seen_relations += orbit.size();
            sharp_orbits.push_back({seed, orbit.size(), in_interface});
        }
        if (sharp_orbits.size() != 8 || sharp_seen_relations != 3920 ||
            sharp_orbit_seen.count() != 3920) {
            fail("sharp effective-G7 orbit census mismatch");
        }
        std::uint64_t retained_sharp_orbits = 0;
        std::uint64_t retained_sharp_relations = 0;
        std::uint64_t omitted_sharp_orbits = 0;
        std::uint64_t omitted_sharp_relations = 0;
        for (const SharpOrbit& orbit : sharp_orbits) {
            if (orbit.in_interface) {
                ++retained_sharp_orbits;
                retained_sharp_relations += orbit.orbit_size;
            } else {
                ++omitted_sharp_orbits;
                omitted_sharp_relations += orbit.orbit_size;
            }
        }
        if (retained_sharp_orbits != 5 || retained_sharp_relations != 3136 ||
            omitted_sharp_orbits != 3 || omitted_sharp_relations != 784) {
            fail("v2 sharp omission was not preserved");
        }

        for (std::uint64_t index = 0; index < 1024; ++index) {
            const std::uint64_t id = static_cast<std::uint64_t>(
                (static_cast<u128>(index) * (DOMAIN_SIZE - 1)) / 1023);
            const Word word = ranker.unrank(id);
            if (ranker.rank(word) != id) fail("deterministic rank-grid round trip mismatch");
            (void)tables.evaluate_both_routes(word);
        }

        std::array<std::array<std::array<std::uint64_t, 3>, 2>, 2> census {};
        std::array<std::uint64_t, 15> domain_class_hist {};
        std::array<std::uint64_t, 15> exception_class_hist {};
        std::map<std::pair<std::uint64_t, std::uint64_t>, std::uint64_t> outside_loss_hist;
        Bitset low_loss(DOMAIN_SIZE);
        Bitset exceptions(DOMAIN_SIZE);
        bool have_exception = false;
        Word smallest_exception {};
        Loss smallest_exception_loss {};

        enumerate_domain(
            ranker, context, true,
            [&](const Word& word, std::uint64_t id, int classes) {
                ++domain_class_hist[classes];
                const bool in_interface = interface_membership.get(id);
                const bool sharp = catalog.membership.get(id);
                int bucket = 0;
                Loss loss {3, 16};
                if (!in_interface && !sharp) {
                    loss = tables.evaluate(word);
                    bucket = threshold_bucket(loss);
                    ++outside_loss_hist[{loss.numerator, loss.denominator}];
                }
                ++census[in_interface ? 1 : 0][sharp ? 1 : 0][bucket];
                if (bucket == 0) low_loss.set(id);
                if (!in_interface && !sharp && bucket == 0) {
                    if (!exceptions.set(id)) fail("duplicate exception rank");
                    ++exception_class_hist[classes];
                    if (!have_exception) {
                        have_exception = true;
                        smallest_exception = word;
                        smallest_exception_loss = loss;
                    }
                }
            },
            "complete census");

        std::uint64_t census_total = 0;
        for (const auto& by_interface : census) {
            for (const auto& by_sharp : by_interface) {
                for (const auto value : by_sharp) census_total += value;
            }
        }
        if (census_total != DOMAIN_SIZE || low_loss.count() == 0) fail("census total mismatch");
        for (int classes = 2; classes <= 14; ++classes) {
            if (domain_class_hist[classes] != ranker.class_recurrence[7][classes]) {
                fail("active-class recurrence census mismatch");
            }
        }

        Bitset exception_seen(DOMAIN_SIZE);
        std::vector<ExceptionOrbit> exception_orbits;
        std::uint64_t exception_orbit_relation_sum = 0;
        std::ofstream additions(argv[4], std::ios::binary);
        if (!additions) fail("cannot open augmented additions artifact");
        additions << "R_ZEROSHARP_COMP_LOSS_ONLY_AUGMENTED_ADDITIONS_V3\n"
                  << "semantics=canonical effective-G7 representatives of all nonsharp exact-loss-<9/16 relations outside the authenticated interface\n"
                  << "columns:canonical classes loss orbit_size\n";
        if (exceptions.count() != 0) {
            enumerate_domain(
                ranker, context, false,
                [&](const Word& word, std::uint64_t id, int classes) {
                    if (!exceptions.get(id) || exception_seen.get(id)) return;
                    const Loss loss = tables.evaluate_both_routes(word);
                    if (threshold_bucket(loss) != 0 || catalog.membership.get(id) ||
                        interface_membership.get(id)) {
                        fail("exception representative predicate mismatch");
                    }
                    std::vector<std::uint64_t> orbit;
                    orbit.reserve(group.effective.size());
                    for (const Permutation& permutation : group.effective) {
                        const std::uint64_t image_id = ranker.rank(transform_word(word, permutation));
                        if (!exceptions.get(image_id)) fail("exception set not G7 invariant");
                        orbit.push_back(image_id);
                    }
                    context.add_transforms(group.effective.size());
                    std::sort(orbit.begin(), orbit.end());
                    orbit.erase(std::unique(orbit.begin(), orbit.end()), orbit.end());
                    if (orbit.front() != id) fail("exception canonical name mismatch");
                    for (const std::uint64_t image_id : orbit) exception_seen.set(image_id);
                    exception_orbit_relation_sum += orbit.size();
                    exception_orbits.push_back({word, classes, loss, orbit.size()});
                    additions << word_string(word) << ' ' << classes << ' ' << loss_string(loss)
                              << ' ' << orbit.size() << '\n';
                },
                "exception orbit decomposition");
        }
        additions << "summary:addition_orbits=" << exception_orbits.size()
                  << " addition_relations=" << exception_orbit_relation_sum << '\n';
        additions.close();
        if (!additions || exception_seen.count() != exceptions.count() ||
            exception_orbit_relation_sum != exceptions.count()) {
            fail("exception orbit/additions reconciliation mismatch");
        }

        std::uint64_t augmented_uncovered_nonsharp_strict = 0;
        std::uint64_t augmented_remaining_sharp_strict = 0;
        enumerate_domain(
            ranker, context, false,
            [&](const Word&, std::uint64_t id, int) {
                if (!low_loss.get(id) || interface_membership.get(id) || exceptions.get(id)) return;
                if (catalog.membership.get(id)) {
                    ++augmented_remaining_sharp_strict;
                } else {
                    ++augmented_uncovered_nonsharp_strict;
                }
            },
            "augmented-interface rescan");
        if (augmented_uncovered_nonsharp_strict != 0 ||
            augmented_remaining_sharp_strict != omitted_sharp_relations) {
            fail("loss-only augmented-interface construction failed");
        }

        const std::uint64_t interface_nonstrict_relations =
            INTERFACE_SIZE - retained_sharp_relations;
        const std::uint64_t smallest_safe_zero_sharp_representatives =
            (records.size() - retained_sharp_orbits) + exception_orbits.size();
        const std::uint64_t smallest_safe_zero_sharp_relations =
            interface_nonstrict_relations + exceptions.count();
        const std::uint64_t complete_low_loss_orbits =
            records.size() + omitted_sharp_orbits + exception_orbits.size();
        const std::uint64_t complete_low_loss_relations = low_loss.count();
        const std::uint64_t augmented_inherited_union = INTERFACE_SIZE + exceptions.count();

        std::ofstream output(argv[2], std::ios::binary);
        std::ofstream certificate(argv[3], std::ios::binary);
        if (!output || !certificate) fail("cannot open census output artifacts");
        output << "result=" << (exceptions.count() == 0 ? "REPAIRED_UNION_CLAIM_TRUE"
                                                        : "OMITTED_NONSHARP_LOW_LOSS_FOUND")
               << "\n"
               << "domain_relations=" << DOMAIN_SIZE << "\n"
               << "interface_records=" << records.size() << "\n"
               << "interface_union_relations=" << interface_membership.count() << "\n"
               << "sharp_catalog_relations=" << catalog.membership.count() << "\n"
               << "sharp_catalog_orbits=" << sharp_orbits.size() << "\n"
               << "interface_sharp_relations=" << retained_sharp_relations << "\n"
               << "interface_sharp_orbits=" << retained_sharp_orbits << "\n"
               << "omitted_sharp_relations=" << omitted_sharp_relations << "\n"
               << "omitted_sharp_orbits=" << omitted_sharp_orbits << "\n"
               << "low_loss_relations=" << complete_low_loss_relations << "\n"
               << "low_loss_orbits=" << complete_low_loss_orbits << "\n"
               << "exception_relations=" << exceptions.count() << "\n"
               << "exception_orbits=" << exception_orbits.size() << "\n"
               << "smallest_exception="
               << (have_exception ? word_string(smallest_exception) : "NONE") << "\n"
               << "smallest_exception_loss="
               << (have_exception ? loss_string(smallest_exception_loss) : "NONE") << "\n"
               << "augmented_inherited_union_relations=" << augmented_inherited_union << "\n"
               << "augmented_uncovered_nonsharp_strict="
               << augmented_uncovered_nonsharp_strict << "\n"
               << "augmented_remaining_sharp_strict=" << augmented_remaining_sharp_strict
               << "\n"
               << "smallest_safe_zero_sharp_representatives="
               << smallest_safe_zero_sharp_representatives << "\n"
               << "smallest_safe_zero_sharp_relations=" << smallest_safe_zero_sharp_relations
               << "\n";
        for (int interface_flag = 0; interface_flag < 2; ++interface_flag) {
            for (int sharp_flag = 0; sharp_flag < 2; ++sharp_flag) {
                output << "census_i" << interface_flag << "_s" << sharp_flag
                       << "_lt=" << census[interface_flag][sharp_flag][0] << "\n"
                       << "census_i" << interface_flag << "_s" << sharp_flag
                       << "_eq=" << census[interface_flag][sharp_flag][1] << "\n"
                       << "census_i" << interface_flag << "_s" << sharp_flag
                       << "_gt=" << census[interface_flag][sharp_flag][2] << "\n";
            }
        }

        certificate << "R_ZEROSHARP_COMP_COMPLETE_UNION_CENSUS_V3\n"
                    << "source=EVIDENCE/R-ZEROSHARP-COMP/kill_union_census_v3.cpp\n"
                    << "input_interface_sha256=78b28d2798f47b0dbec2c5a06a4f04772a41b5b4ce28b2c77b7d4c286b66fc5c\n"
                    << "stdin=closed_by_driver\nnetwork=not_used\n"
                    << "internal_timeout_seconds=1800\nrss_cap_gib=2\n"
                    << "arithmetic=exact_integer_dyadic_signed64_fourier_unsigned128_threshold\n"
                    << "rank_order=lexicographic_complete_paired_RGS\n"
                    << "recurrence=D(r,k)=k(k-1)D(r-1,k)+2kD(r-1,k+1)+D(r-1,k+2)\n"
                    << "domain_relations=" << DOMAIN_SIZE << "\n"
                    << "enumerated_leaf_visits=" << context.enumerated_leaves << "\n"
                    << "effective_G7=" << group.effective.size() << "\n"
                    << "full_G7=" << group.full_count << "\n"
                    << "effective_kernel=" << group.kernel << "\n"
                    << "interface_records=" << records.size() << "\n"
                    << "interface_union_relations=" << interface_membership.count() << "\n"
                    << "interface_duplicate_images=0\n"
                    << "sharp_template_sizes=" << catalog.template_sizes[0] << ','
                    << catalog.template_sizes[1] << ',' << catalog.template_sizes[2] << ','
                    << catalog.template_sizes[3] << ',' << catalog.template_sizes[4] << "\n"
                    << "sharp_relations=" << catalog.membership.count() << "\n"
                    << "sharp_orbits=" << sharp_orbits.size() << "\n"
                    << "v1_failure_preserved=UNLISTED_TRANSITIVE_V4_SOURCE\n"
                    << "v2_failure_preserved=784_SHARP_RELATIONS_IN_3_ORBITS_OUTSIDE_INTERFACE\n"
                    << "loss_mask_literal_cut_reconciliation=PASS_ALL_16384\n"
                    << "polarity_complement_identity=PASS_ALL_16384\n"
                    << "fourier_polarity_identity=PASS_ALL_16384\n"
                    << "G7_loss_invariance=PASS_ALL_1344_TIMES_16384\n"
                    << "deterministic_primal_dual_rank_grid=PASS_1024\n"
                    << "equality_threshold_kept_separate=YES\n"
                    << "membership_weighting=NONE\n"
                    << "class_histogram_begin\n";
        for (int classes = 2; classes <= 14; ++classes) {
            certificate << classes << ' ' << domain_class_hist[classes] << ' '
                        << exception_class_hist[classes] << '\n';
        }
        certificate << "class_histogram_end\nsharp_G7_orbits_begin\n";
        for (const SharpOrbit& orbit : sharp_orbits) {
            certificate << word_string(orbit.canonical) << ' ' << classes_of(orbit.canonical) << ' '
                        << orbit.orbit_size << ' ' << (orbit.in_interface ? "IN" : "OUT") << '\n';
        }
        certificate << "sharp_G7_orbits_end\ncensus_begin\n";
        for (int interface_flag = 0; interface_flag < 2; ++interface_flag) {
            for (int sharp_flag = 0; sharp_flag < 2; ++sharp_flag) {
                certificate << interface_flag << ' ' << sharp_flag << ' '
                            << census[interface_flag][sharp_flag][0] << ' '
                            << census[interface_flag][sharp_flag][1] << ' '
                            << census[interface_flag][sharp_flag][2] << '\n';
            }
        }
        certificate << "census_end\noutside_nonsharp_loss_histogram_begin\n";
        for (const auto& [loss_key, count] : outside_loss_hist) {
            certificate << loss_key.first << '/' << loss_key.second << ' ' << count << '\n';
        }
        certificate << "outside_nonsharp_loss_histogram_end\nexception_orbits_begin\n";
        for (const ExceptionOrbit& orbit : exception_orbits) {
            certificate << word_string(orbit.canonical) << ' ' << orbit.classes << ' '
                        << loss_string(orbit.loss) << ' ' << orbit.orbit_size << '\n';
        }
        certificate << "exception_orbits_end\n"
                    << "exception_relations=" << exceptions.count() << "\n"
                    << "exception_orbits=" << exception_orbits.size() << "\n"
                    << "exception_orbit_relation_sum=" << exception_orbit_relation_sum << "\n"
                    << "augmented_inherited_union_relations=" << augmented_inherited_union << "\n"
                    << "augmented_uncovered_nonsharp_strict=0\n"
                    << "augmented_remaining_sharp_strict=" << augmented_remaining_sharp_strict
                    << "\n"
                    << "complete_low_loss_relations=" << complete_low_loss_relations << "\n"
                    << "complete_low_loss_orbits=" << complete_low_loss_orbits << "\n"
                    << "smallest_safe_zero_sharp_representatives="
                    << smallest_safe_zero_sharp_representatives << "\n"
                    << "smallest_safe_zero_sharp_relations=" << smallest_safe_zero_sharp_relations
                    << "\n"
                    << "affine_transforms=" << context.transforms << "\n"
                    << "expectation_terms=" << context.expectation_terms << "\n"
                    << "peak_rss_kib=" << peak_rss_kib() << "\n"
                    << "elapsed_seconds=" << std::fixed << std::setprecision(6)
                    << std::chrono::duration<double>(std::chrono::steady_clock::now() - context.start)
                           .count()
                    << "\nvalidation=PASS\n";
        output.close();
        certificate.close();
        if (!output || !certificate) fail("census artifact write failure");
        std::cout << "result="
                  << (exceptions.count() == 0 ? "REPAIRED_UNION_CLAIM_TRUE"
                                              : "OMITTED_NONSHARP_LOW_LOSS_FOUND")
                  << " exception_relations=" << exceptions.count()
                  << " exception_orbits=" << exception_orbits.size() << '\n';
        return 0;
    } catch (const std::exception& error) {
        std::cerr << "FAIL_CLOSED: " << error.what() << '\n';
        return 1;
    }
}
