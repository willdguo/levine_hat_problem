"""Optional exact super-space feasibility filter for the rank-five physical scan."""

INJECT=r'''
    // A final physical cut space must contain every star added so far. In
    // codimension at most three, all spaces extending their span are cheap
    // to enumerate and cache. Discard a branch only if none passes the
    // original unsigned necessary tests for a completed physical cover.
    std::unordered_map<uint64_t, bool> potential_cache;
    auto viable = [&](auto &&self, const Basis &rows, int rank) -> bool {
        if (full_index >= 0 && !reduce(full_index, rows)) return false;
        if (dim-rank > 3) return true;
        uint64_t key = key_of(rows);
        auto known = potential_cache.find(key);
        if (known != potential_cache.end()) return known->second;
        bool okay = candidate(rows, rank);
        if (!okay && rank < dim) {
            std::array<int, 8> free{};
            int count = 1;
            for (int j = 0; j < dim; ++j) {
                if (rows[j]) continue;
                for (int i = 0; i < count; ++i) free[count+i] = free[i] ^ (1 << j);
                count *= 2;
            }
            for (int i = 1; i < count && !okay; ++i) {
                Basis child = rows;
                insert(child, free[i]);
                okay = self(self, child, rank+1);
            }
        }
        potential_cache.emplace(key, okay);
        return okay;
    };
'''
def enhance(src):
    before="    // A physical vertex contributes one nonzero incidence row."
    assert src.count(before)==1
    src=src.replace(before,INJECT+before)
    before="                ++nr;\n            }\n            int lower"
    assert src.count(before)==1
    return src.replace(before,"                ++nr;\n                if (!viable(viable, next, nr)) continue;\n            }\n            int lower")
