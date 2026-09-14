#include <map>
#include <sstream>
#include <string>

static std::string integer_histogram(const std::map<int,int>& histogram) {
    std::ostringstream out;
    bool first=true;
    for (const auto& item:histogram) {
        if (!first) out << ',';
        first=false;
        out << item.first << ':' << item.second;
    }
    return out.str();
}

#define main wave19_catalog_probe_v1_main
#include "wave19_catalog_probe_v1.cpp"
#undef main

int main() { return wave19_catalog_probe_v1_main(); }
