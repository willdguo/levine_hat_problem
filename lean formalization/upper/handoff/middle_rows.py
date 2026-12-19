"""Rebuild the middle-rank price and graph-minor certificates.

Use Python 3.11+ with no third-party packages. Run without options to
compare the committed rows, or --all --audit to check every
proposal with integer arithmetic. Use --write to emit Lean.
A row is a theorem only after Lean checks the corresponding source.
"""

import argparse
import ast
from functools import cache
from itertools import combinations
import json
from pathlib import Path
import re
import tarfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent / "Levine"
SINGLES = [(4, 52), (4, 1949), (5, 17), (6, 7), (6, 12), (6, 94), (6, 103), (6, 107), (6, 125), (6, 290), (6, 297), (6, 436), (6, 474), (6, 479)]
# Groups share an import header, but keep a separate theorem for every row.
BATCHES = {
    "R5Batch1": (5, [4108, 4171, 1185, 372, 3507, 702, 2548, 2920]),
    "R6Batch1": (6, [521, 390, 641, 146, 50]),
    "R5Batch2": (5, [576, 1082, 1797, 2896, 3624, 1829, 1148, 2822]),
    "R5Batch3": (5, [1327, 2638, 3893, 3734, 91, 2653, 3423, 3046, 354]),
    "R5Batch4": (5, [151, 262, 86, 77, 1741, 2222, 1180, 2710]),
    "R5Batch5": (5, [517, 3226, 1468, 3244, 2171, 568, 1087, 2466]),
    "R4Batch1": (4, [5571, 1854, 1294, 1133]),
    "R4Batch2": (4, [3481, 4286, 5927, 2474, 2625, 3400, 1134, 1147, 2716, 2746, 3746, 4112]),
    "R4Batch3": (4, [1338, 1631, 1696, 2470, 2721, 4115, 4137, 5594, 377, 1170, 1192, 1394, 1687, 1724, 5856, 1179, 1694, 2553, 2633, 188]),
    "R4Batch4": (4, [682, 1040, 1985, 2000, 671, 529, 1255, 1544, 1714, 2663, 5704, 5582, 4583, 1057, 4563, 621, 1905, 1931, 2636, 3274]),
    "R4Batch5": (4, [5790, 3546, 4707, 239, 778, 2833, 2854, 4092, 4127, 5441, 3462, 154, 248, 967]),
    "R4Batch6": (4, [2343, 2801, 4124, 5101, 499, 794, 937, 2778, 2893, 1231, 2130, 2896, 3487, 3517]),
    "R5Batch6": (5, [1126, 487, 1597, 756, 3903, 2552, 3946, 3455]),
    "R4Batch7": (4, [471, 3502, 1277, 2832, 2885, 4215, 88, 501, 901, 900, 2863, 3512, 5135, 1159]),
    "R5Batch7": (5, [2473, 3662, 220, 1178, 820, 3379, 2553, 3926]),
    "R4Batch8": (4, [1479, 3597, 3069, 4332, 2891, 4031, 775, 2066, 2820, 2842, 2979, 5014, 904, 2404]),
    "R4Batch9": (4, [540, 324, 497, 515, 884, 906, 918, 933, 1190, 1336, 1531, 2048, 2072, 2381, 2684, 2853]),
    "R4Batch10": (4, [2984, 3895, 3961, 4097, 4625, 4657, 4709, 4820, 5111, 5190, 5243, 5733, 245, 317, 423, 425]),
    "R4Batch11": (4, [547, 606, 796, 1432, 1435, 1706, 2031, 2173, 2318, 2476, 2629, 2649, 2765, 2922, 3170]),
    "R4Batch12": (4, [3500, 3520, 4033, 5113, 5267, 500, 770, 856, 908, 1308, 1506, 2597, 2766, 2840]),
    "R4Batch13": (4, [2882, 2897, 3024, 3210, 4245, 4325, 4891, 138, 318, 1424, 1607, 1654, 2359]),
    "R5Batch8": (5, [1358, 1396, 1152, 1266, 1653, 1745, 2024, 2084, 2198, 2207, 2752, 3503]),
    "R4Batch14": (4, [2592, 2798, 2881, 3557, 3580, 3772, 4354, 5098, 126, 143, 310]),
    "R5Batch9": (5, [3519, 3525, 3971, 4010, 4315, 19, 281, 639, 1017, 1078, 1101, 1465]),
    "R4Batch15": (4, [323, 349, 360, 857, 1431, 2391, 2756, 2878, 3044, 4295]),
    "R5Batch10": (5, [2290, 2296, 2347, 2745, 2786, 3309, 3484, 3605, 3660, 3675, 3811, 3873]),
    "R4Outer1": (4, [5329, 3293, 4028, 4364, 5536]),
    "R4Outer2": (4, [5907, 1417, 3005, 3267, 5172, 5603, 1344, 1792, 3123, 3853, 5314, 1833]),
    "R4Outer3": (4, [2278, 5932, 1911, 5268, 5580, 5798, 1790, 5532, 5540, 1864, 3114, 3724]),
    "R4Outer4": (4, [1034, 1878, 4362, 5884, 5284, 2520, 4513, 3330, 4567, 5522, 4723, 5615]),
    "R4Outer5": (4, [1271, 1278, 3834, 4417, 4151, 3401, 4240, 4385, 4640, 5799, 5925, 3684]),
    "R4Outer6": (4, [5066, 5613, 1489, 1866, 4253, 4422, 4694, 185, 1127, 4711, 3945, 4282]),
    "R4Outer7": (4, [4618, 4254, 5620, 5850, 1249, 4280, 5410]),
    "R4Batch16": (4, [394, 719, 756, 1447, 1454, 1538, 2096, 2118, 2246, 2934]),
    "R5Batch11": (5, [102, 560, 689, 736, 737, 790, 981, 1364, 1384, 1510, 1842]),
    "R5Batch12": (5, [1843, 1864, 1966, 2291, 2336, 2408, 2770, 2966, 3271, 3318, 3319]),
    "R5Batch13": (5, [3528, 3647, 3790, 3875, 3877, 3956, 4060, 4119, 4324, 4325, 20]),
    "R4Batch17": (4, [2960, 3181, 4593, 4920, 5052, 249, 503, 560, 565]),
    "R4Batch18": (4, [752, 1406, 1460, 2275, 2437, 2547, 2551, 2587, 2821]),
    "R5Batch14": (5, [250, 334, 480, 563, 607, 799, 802, 987, 1059, 1103]),
    "R5Batch15": (5, [1106, 1348, 1371, 1380, 1486, 1547, 1582, 1853, 1910, 2011]),
    "R5Batch16": (5, [2168, 2173, 2753, 2754, 2806, 2923, 2932, 2942, 2977, 3001]),
    "R4Batch19": (4, [4098, 4216, 4316, 4352, 4525, 4641, 4664, 4983, 139]),
    "R5Batch17": (5, [3056, 3669, 3670, 3712, 3880, 4175, 4216, 4331, 469, 599]),
    "R4Batch20": (4, [223, 780, 1172, 1429, 1478, 1759, 2200, 2386]),
    "R5Batch18": (5, [1006, 1028, 1055, 1074, 1145, 1244, 1256, 1285, 1301]),
    "R5Batch19": (5, [1318, 1331, 1639, 1805, 2458, 2486, 2610, 2721, 2769]),
    "R5Batch20": (5, [2908, 2915, 2969, 3031, 3068, 3240, 3340, 3510, 3515]),
    "R5Batch21": (5, [3633, 3653, 3668, 3674, 3832, 3888, 3993, 4176, 4269]),
    "R4Batch21": (4, [2436, 2868, 2892, 4077, 5875, 197, 212, 495]),
    "R5Batch22": (5, [4292, 390, 618, 834, 1020, 1166, 1292, 1762, 2021]),
    "R4Batch22": (4, [548, 1997, 2009, 2262, 2364, 2512, 3464]),
    "R5Batch23": (5, [2715, 2772, 2816, 2975, 3430, 3458, 3640, 3859]),
    "R5Batch24": (5, [3884, 3943, 4005, 4067, 4180, 118, 332, 350, 686, 723, 926, 946, 1195, 1196, 1560, 1778, 2051, 2183, 2562, 2582, 2913, 3282, 3439, 3477]),
    "R4Batch23": (4, [4032, 4094, 5647, 5861, 89, 270, 344, 626, 790, 1772, 2385, 2438, 2781, 3394, 3644, 4865, 5327, 5535, 5752, 5854, 5892]),
    "R5Batch25": (5, [3552, 3715, 3925, 4001, 4083, 4294, 4312, 101, 320, 414, 507, 743, 922, 1008, 1333, 1375, 1420, 1481, 1674, 1776, 2050, 2148]),
    "R4Batch24": (4, [5919, 140, 217, 251, 589, 599, 1651, 2073, 2193, 2375, 2398, 2409, 5640, 5748, 5776, 535, 744, 806]),
    "R5Batch26": (5, [2213, 2583, 2811, 2812, 2907, 3667, 3839, 4091, 4194, 4231, 105, 167, 355, 464, 670, 679, 801, 1425, 1504, 1657, 1780]),
    "R4Batch25": (4, [1352, 1725, 2182, 2884, 3625, 3642, 4016, 4220, 4303, 4324, 5846, 172, 219, 474, 541, 874, 2157, 2179]),
    "R5Batch27": (5, [2319, 2344, 2420, 2554, 2667, 2668, 2709, 2934, 2994, 3078, 3222, 3345, 3429, 3450, 3702, 4009, 4101, 4167, 4235, 131, 370]),
    "R4Batch26": (4, [2289, 2480, 2994, 3596, 3669, 4413, 4701, 213, 330, 473, 520, 791, 895, 1475, 2055, 2164]),
    "R5Batch28": (5, [475, 1205, 1951, 2311, 2546, 2927, 3317, 3354, 3368, 3467, 3573, 3760, 3810, 4130, 4280, 4287, 421, 700]),
    "R4Batch27": (4, [2222, 2243, 2799, 3371, 3588, 3641, 4323, 5735, 588, 1381, 1434, 2600, 2734, 3630, 3694]),
    "R5Batch29": (5, [835, 1076, 1335, 1441, 1802, 1915, 2013, 2019, 2122, 2312, 2536, 3245, 3322, 3464, 3788, 4254, 571, 986]),
    "R4Batch28": (4, [4020, 4026, 4327, 4949, 5743, 128, 221, 836, 873, 1219, 1350, 220, 1423, 2662, 3457]),
    "R5Batch30": (5, [1973, 2145, 2702, 3607, 3671, 3700, 3767, 4057, 4109, 4333, 4345, 1332, 1421, 3116, 3211, 3539, 3708]),
    "R5Batch31": (5, [3714, 3745, 3761, 3965, 4084, 4188, 1330, 2049, 2395, 2768, 2990, 3509, 3824, 3895, 4170]),
    "R4Batch29": (4, [4165, 4351, 4637, 5739, 265, 427, 482, 850, 1187, 1324, 1358, 1733]),
    "R4Batch30": (4, [2366, 4041, 4197, 4212, 4530, 5055, 5462, 580, 763, 776, 1414, 1713]),
    "R5Batch32": (5, [1026, 1485, 1971, 2307, 2840, 3127, 3564, 3754, 4244, 406, 644, 884, 1565, 1765, 2108]),
    "R4Batch31": (4, [2047, 2344, 2864, 3507, 398, 745, 783, 1426, 2780, 3212, 3363, 4030]),
    "R5Batch33": (5, [3408, 3721, 4115, 4225, 4236, 4313, 92, 690, 1495, 1827, 1940, 2180, 2565, 2765, 3678]),
    "R4Batch32": (4, [4344, 4647, 127, 809, 1105, 2715, 3565, 4008, 5480, 442, 1964, 4150]),
    "R5Batch34": (5, [3749, 675, 857, 1587, 1777, 1969, 2910, 3546, 3835, 4330, 1156, 1457]),
    "R5Batch35": (5, [2260, 2386, 3303, 3400, 4256, 874, 2093, 2485, 461, 2066, 2430, 2891]),
    "R4Batch33": (4, [726, 1481, 2397, 4207, 4217, 886, 1566, 2290, 2327]),
    "R4Batch34": (4, [2348, 3857, 5507, 141, 760, 840, 2208, 2923, 3949]),
    "R5Batch36": (5, [2900, 4259, 531, 819, 1167, 1269, 1709, 1872, 2598, 2707, 3093, 402]),
    "R4Batch35": (4, [4321, 411, 536, 1416, 2791, 3215, 5843, 639, 2065]),
    "R5Batch37": (5, [1160, 2115, 2656, 2699, 2843, 3052, 3088, 1096, 1399, 2681, 3082]),
    "R5Batch38": (5, [3343, 4323, 935, 1334, 2723, 4310, 773, 1407, 1677]),
    "R4Batch36": (4, [93, 285, 476, 961, 1014, 1364, 1408, 2349, 5377]),
    "R4Batch37": (4, [312, 314, 350, 397, 1323, 1692, 4843, 354, 443]),
    "R5Batch39": (5, [2382, 2604, 3187, 4147, 875, 1349, 3820, 4172, 865]),
    "R4Batch38": (4, [454, 1106, 2449, 2712, 4602, 4700, 124, 343, 428]),
    "R4Batch39": (4, [573, 685, 1891, 2060, 2732, 5712, 2376, 4639]),
    "R5Batch40": (5, [3087, 3750, 222, 1165, 2579, 182, 2496, 4291, 260]),
    "R4Batch40": (4, [4900, 559, 563, 647, 716, 5666]),
    "R4Batch41": (4, [255, 426, 652, 700, 3390, 4091]),
    "R4Batch42": (4, [4684, 5181, 359, 1653, 2270, 2378]),
    "R4Batch43": (4, [2928, 4110, 4747, 5690, 5815, 115]),
    "R4Batch44": (4, [452, 1438, 5082, 85, 475, 2046]),
    "R5Batch41": (5, [3250, 3791, 4153, 2504, 2544, 459, 491]),
    "R4Batch45": (4, [5340, 109, 486, 2221, 2753, 4715]),
    "R4Batch46": (4, [5182, 2920, 58, 1002, 1353, 1430]),
    "R5Batch42": (5, [693, 1023, 3357, 4307, 937, 1509]),
    "R5Batch43": (5, [248, 725, 1414, 2192, 3803, 2329]),
    "R4Batch47": (4, [2114, 2604, 2717, 380, 381, 384]),
    "R5Batch44": (5, [2337, 3807, 2491, 2650, 589, 3813]),
    "R4Batch48": (4, [1088, 1751, 604, 1003, 1555, 5041]),
    "R4Batch49": (4, [5634, 328, 4692, 313, 581, 1356]),
    "R5Batch45": (5, [4327, 3727, 2611, 462, 1434, 791]),
    "R4Batch50": (4, [2162, 2955, 651, 3362, 4705]),
    "R4Batch51": (4, [1663, 2418, 3568]),
    "R4Batch52": (4, [125, 1046, 5257]),
    "R4Batch53": (4, [5260, 2768, 4672]),
    "R4Batch54": (4, [2165, 2576, 2531]),
    "R4Batch55": (4, [5025, 2129, 2406]),
    "R4Batch56": (4, [2566, 3542, 1799]),
    "R5Batch46": (5, [4260, 3703, 3784, 1012]),
    "R4Batch57": (4, [392, 1556, 715]),
    "R4Batch58": (4, [2102, 1335, 2541]),
    "R4Batch59": (4, [3899, 4666, 2128]),
    "R4Batch60": (4, [2750, 1595, 3418]),
    "R4Batch61": (4, [1086, 332]),
    "R6Batch2": (6, [178]),
    "R5Batch47": (5, [1038, 3826, 1470]),
    "R6Batch3": (6, [122]),
    "R6Batch4": (6, [31]),
    "R5Batch48": (5, [1723, 3768, 4346]),
    "R6Batch5": (6, [72]),
    "R5Batch49": (5, [2892]),
    "R6Batch6": (6, [29]),
    "R6Batch7": (6, [462]),
    "R6Batch8": (6, [360]),
    "R6Batch9": (6, [139]),
    "R6Batch10": (6, [123]),
}
GEOMETRY = {4: "four", 5: "five", 6: "six"}


@cache
def bases():
    raw = (ROOT / "FourSubspaceData.lean").read_text()
    expr = raw.split("def bases : Array (List Code) := #")[1].split("end Levine")[0]
    result = ast.literal_eval(expr.strip())
    assert len(result) == 67
    return result


@cache
def forbidden_roster():
    raw = (ROOT / "GraphicMinorForbidden.lean").read_text()
    return ast.literal_eval(raw.split("def roster : List ℕ :=")[1].split("\n\n")[0].strip())


@cache
def entries(r):
    raw = (ROOT / "Quotient/Archive/Ranks.lean").read_text()
    group = raw.split(f"namespace Levine.SpaceCensus.Archive.Rank{r}\n")[1].split("end Levine")[0]
    words = [int(a, 16) for a in re.findall(r"\.leaf (0x\w+)", group)]
    count = int(re.search(r"def count : ℕ := (\d+)", group)[1])
    return [[(words[k // 32] >> (11 * (r * (k % 32) + j))) & 2047
             for j in range(r)] for k in range(count)]


def span(basis):
    xs = [0]
    for a in basis:
        xs += [x ^ a for x in xs]
    return xs


SIMPLEX = span([21845, 26214, 30840, 32640])


def section(q):
    return ((q & 1) << 2) | ((q & 14) << 3) | ((q & 2032) << 4)


@cache
def exterior(m):
    # An edge receives the additional charge if it is in any winning intersection.
    hits = [m & s for s in SIMPLEX]
    peak = max(x.bit_count() for x in hits)
    union = 0
    for x in hits:
        if x.bit_count() == peak:
            union |= x
    return peak, union


def chart(r, k, mass):
    words = [section(q) for q in span(entries(r)[k])]
    assert len(set(words)) == 1 << r
    assert sum(min((w ^ a).bit_count() for a in SIMPLEX) for w in words) == mass
    return [w ^ a for w in words for a in SIMPLEX]


def hyperplanes(raw):
    # If T is the Walsh transform then H[a] = (T[0] + T[a]) / 2.
    spec = list(raw)
    d = 1
    while d < len(spec):
        for start in range(0, len(spec), 2 * d):
            for j in range(start, start + d):
                a, b = spec[j], spec[j + d]
                spec[j], spec[j + d] = a + b, a - b
        d *= 2
    return [(a + spec[0]) // 2 for a in spec]


def price(tag, words, peaks, short):
    if tag == "C":
        return ".short", short
    if tag[0] == "M":
        edge = int(tag[1:])
        assert 0 <= edge < 16
        if not edge:
            return ".marked 0", [30 - 5 * n for n, _ in peaks]
        return f".marked {edge}", [32 - 5 * (n + ((v >> (edge - 1)) & 1)) for n, v in peaks]
    assert tag[0] == "P"
    *cost, threshold, scale = map(int, tag[1:].split(","))
    fields = [scale, threshold, *cost]
    assert len(fields) == 17 and all(0 <= m < 64 for m in fields)
    ticket = sum(x << (6 * j) for j, x in enumerate(fields))
    raw = [0 if m == 0 else min(0, sum(c for j, c in enumerate(cost) if m >> j & 1)
                                 + scale * penalty - threshold)
           for m, penalty in zip(words, short, strict=True)]
    return f".star (WeightedStarData.ticket {hex(ticket)})", raw


def fee(tag, p, q):
    if tag == "C":
        return q
    if tag.startswith(("M", "E")):
        return 0
    *cost, threshold, scale = map(int, tag[1:].split(","))
    return 2 * sum(cost) + scale * (q - 10) + 1 - threshold * (p + 1)


def minor(v, words):
    rows = [words[x] for x in v["rows"]]
    cols = [sum(((m >> j) & 1) << i for i, m in enumerate(rows)) for j in range(15)]
    assert [cols[j] for j in v["units"]] == [1, 2, 4, 8]
    assert all(cols[j] == 0 for j in v["rest"])
    assert all(any(not (mask >> c & 1) for c in cols) for mask in forbidden_roster())
    pivots = sum(1 << t for t in set(v["units"] + v["rest"]))
    assert sorted(v["missing"]) == [i for i, w in enumerate(words) if w and not (w & pivots)]
    required = sum(1 << i for i in v["rows"])
    excluded = sum(1 << i for i in v["missing"])
    assert not required & excluded
    literal = (f'⟨⟨!{v["rows"]}, !{v["units"]}, {v["rest"]}⟩, '
               f'{hex(required)}, {hex(excluded)}⟩')
    return literal, required, excluded


@cache
def normals(r):
    n = 1 << (r + 4)
    return [sum(1 << j for j in range(n) if (j & a).bit_count() % 2 == 0) for a in range(n)]


def router(r, mass, levels, prices, minors, skipped=(), groups=None):
    # Even indices select a price. Odd indices select a minor.
    width = max(1, max(2 * len(prices) - 2, 2 * len(minors) - 1).bit_length())
    table = normals(r)
    encoded = []
    for ss in bases():
        if groups is not None:
            groups.append([])
        counts = {}
        p = r + 4 - len(ss)
        q = (7 * (1 << (r - 1)) - mass) << (p - r)
        if q <= 8 + max(0, 8 * (p + 1) - 60):
            encoded.append(0)
            continue
        assert len(ss) <= 2 and q >= 10 and q % 2 == 0
        choices = []
        for tag in levels[str(p)]:
            if tag in prices:
                j, totals = prices[tag]
                choices.append((2 * j, totals, totals[0] + 2 * fee(tag, p, q)))
            else:
                j, required, excluded = minors[tag]
                choices.append((2 * j + 1, required, excluded))
        packed = 0
        first = range(ss[0], len(table), 16) if ss else [0]
        second = range(ss[1], len(table), 16) if len(ss) == 2 else [0]
        for a in first:
            for b in second:
                mask = table[a] & table[b]
                if mask in skipped:
                    continue
                for code, v, w in choices:
                    if code & 1:
                        if mask & v != v or mask & w:
                            continue
                    elif v[a] + v[b] + v[a ^ b] < w:
                        continue
                    idx = ((a >> 4) << r) + (b >> 4)
                    packed |= code << (width * idx)
                    if groups is not None and ss and code % 2 == 0:
                        j = code // 2
                        counts[j] = counts.get(j, 0) + 1
                    break
                else:
                    raise ValueError(f"uncovered normal pair {a}, {b}")
        if groups is not None:
            # A parallel comparison is useful when several entries share
            # the price. The threshold only affects the running time.
            threshold = 8 if len(ss) == 2 else 2
            groups[-1] = [j for j in sorted(counts, key=counts.get, reverse=True)
                          if counts[j] >= threshold]
        encoded.append(packed)
    codes = ", ".join(hex(e) if e else "0" for e in encoded)
    return f"⟨{width}, fun a => #[{codes}][a.val]?.getD 0⟩"


def lift_directions(r, offers, early):
    """Choose the last split first. Keep the direction that leaves the
    fewest pairs still unpaid after grouping the two coset representatives.
    The next round uses representatives with that pivot bit cleared.
    """
    assert early
    first, *rest = early
    a, threshold = offers[first]
    b, target = offers[rest[0]] if rest else (a, threshold)
    pairs = [ss for ss in bases() if len(ss) == 2]
    reps = list(range(0, 16 << r, 16))
    directions = []
    while len(reps) > 1:
        best = None
        for d in reps[1:]:
            leaders = [i for i in reps if i < (i ^ d)]
            lo = [min(val, a[i ^ d]) for i, val in enumerate(a)]
            hi = [min(val, b[i ^ d]) for i, val in enumerate(b)]
            failed = 0
            for s, t in pairs:
                for i in leaders:
                    x = i + s
                    ca, cb = threshold - lo[x], target - hi[x]
                    for j in leaders:
                        y = j + t
                        z = x ^ y
                        if lo[y] + lo[z] < ca and hi[y] + hi[z] < cb:
                            failed += 1
                if best is not None and failed >= best:
                    break
            if best is None or failed < best:
                best, pick, keep = failed, d, (leaders, lo, hi)
                if not failed:
                    break
        directions.append(pick)
        reps, a, b = keep
    assert len(set(span(directions))) == 1 << r
    return directions[::-1]


def inputs(src, directed=False, groups=None):
    r, k, mass = src["r"], src["k"], src["m"]
    words = chart(r, k, mass)
    peaks = [exterior(m) for m in words]
    short = [2 * max(0, 4 - n) for n, _ in peaks]
    price_tags = sorted({t for ts in src["levels"].values() for t in ts if not t.startswith("G")})
    offers, witnesses = [], []
    prices, minors = {}, {}
    for tag in price_tags:
        constr, raw = price(tag, words, peaks, short)
        vals = hyperplanes(raw)
        assert all(-(1 << 31) <= v < (1 << 31) for v in vals)
        packed = sum(((1 << 31) + v) << (32 * i) for i, v in enumerate(vals))
        prices[tag] = len(offers), vals
        offers.append(f"⟨{constr}, {hex(packed)}⟩")
    for tag, v in src["geos"].items():
        text, req, exc = minor(v, words)
        minors[tag] = len(witnesses), req, exc
        witnesses.append(text)
    path = router(r, mass, src["levels"], prices, minors, groups=groups)
    # The first two prices are chosen by the archive's greedy covering search.
    # Their prefix minima often pay for most complete pairs.
    p = r + 2
    tags = [tag for tag in src["levels"].get(str(p), []) if tag in prices][:2]
    early = [prices[tag][0] for tag in tags]
    directions = []
    if directed and tags:
        q = 4 * (7 * (1 << (r - 1)) - mass)
        bounds = {}
        for tag in tags:
            i, table = prices[tag]
            bounds[i] = (table, table[0] + 2 * fee(tag, p, q))
        directions = lift_directions(r, bounds, early)
    return offers, witnesses, path, directions, early


@cache
def minimal_patterns():
    # Patterns 0 and 2^j occur in every allowed roster. Enumerate subsets
    # of the other eleven in order of size and retain minimal obstructions.
    found = []
    available = [i for i in range(16) if i.bit_count() > 1]
    for n in range(1, len(available) + 1):
        for subset in combinations(available, n):
            mask = sum(1 << x for x in subset)
            if any(mask & u == u for u, _ in found):
                continue
            if not any(mask & r == mask for r in forbidden_roster()):
                found.append((mask, list(subset)))
    assert len(found) == 89
    return found


def patterns(words, example):
    rows = [words[i] for i in example["rows"]]
    cols = {sum(((v >> j) & 1) << i for i, v in enumerate(rows)) for j in range(15)}
    mask = sum(1 << col for col in cols)
    return next(values for u, values in minimal_patterns() if u & mask == u)


# The first groups were checked before later validators were available.
# Keep their source stable while applying the latest validator to new rows.
FIRST_SPECTRUM_BATCH = {4: 21, 5: 20, 6: 2}
FIRST_XOR_BATCH = {4: 21}
FIRST_GRID_BATCH = {4: 23, 5: 23}
VALIDATORS = {
    "plain": ("", "", (12, 12, 4)),
    "compact": ("LocalDoublePackedMinor", "Fast.data_of_concise", (6, 6, 1)),
    "cached": ("LocalDoubleCached", "Fast.data_of_cached", (24, 10, 1)),
    "shared": ("LocalDoubleReuse", "Fast.data_of_shared", (24, 10, 1)),
    "table": ("LocalDoubleMinorTable", "MinorTable.data", (24, 10, 1)),
    "spectrum": ("LocalDoubleSpectrumTest", "Spectrum.data", (24, 10, 1)),
    "xor": ("LocalDoubleSpectrumTest", "Spectrum.data", (24, 10, 1)),
    "grid": ("LocalDoubleSpectrumTest", "Spectrum.data", (24, 10, 1)),
}


@cache
def versions():
    known = dict.fromkeys(SINGLES, "plain")
    for method, names in [
        ("plain", ("R5Batch1", "R5Batch2", "R5Batch3", "R5Batch4", "R5Batch5", "R6Batch1")),
        ("compact", ("R4Batch6", "R5Batch6")),
        ("shared", ("R4Batch12", "R4Batch13", "R5Batch8")),
        ("cached", ("R4Batch7", "R4Batch8", "R4Batch9", "R4Batch10", "R4Batch11", "R5Batch7")),
    ]:
        for name in names:
            rank, indices = BATCHES[name]
            known.update({(rank, k): method for k in indices})
    # Earlier certificates retain the validators used in their original checks.
    for name, (rank, indices) in BATCHES.items():
        match = re.fullmatch(r"R[456]Batch([0-9]+)", name)
        if match and int(match[1]) >= FIRST_SPECTRUM_BATCH[rank]:
            method = "spectrum"
            if rank in FIRST_XOR_BATCH and int(match[1]) >= FIRST_XOR_BATCH[rank]:
                method = "xor"
            if rank in FIRST_GRID_BATCH and int(match[1]) >= FIRST_GRID_BATCH[rank]:
                method = "grid"
            known.update({(rank, k): method for k in indices})
    return known


def precheck(src, offers, witnesses, method):
    # Split large receipts into manageable kernel reductions. Concatenation
    # leaves the indices used by the routing table unchanged.
    r, k, mass = src["r"], src["k"], src["m"]
    dependency, validator, _ = VALIDATORS[method]
    if method in ("spectrum", "xor", "grid"):
        validator += (f" ChartWalshPrice.Adaptive.patterns{r} (by decide)"
                      f" (Archive.dims{r} {k} (by decide) (by decide))")
    price_limit, minor_limit = (8 << (6 - r)), 128
    proof, import_path = "precheck", ""
    if validator:
        price_limit, minor_limit = (4 << (6 - r)), 48
        proof = "data"
        import_path = f"import Levine.{dependency}\n"
        words = chart(r, k, mass)
        hints = [patterns(words, v) for v in src["geos"].values()]
    parts = max(1, (len(offers) + price_limit - 1) // price_limit,
                (len(witnesses) + minor_limit - 1) // minor_limit)

    def part(xs, i, limit):
        return ",\n    ".join(xs[i * limit:(i + 1) * limit])

    definitions = []
    for i in range(parts):
        name = "cert" if parts == 1 else f"packet{i}"
        tag = "valid" if parts == 1 else f"ok{i}"
        justify = " by kernel_check_true"
        if validator:
            subset = hints[i * minor_limit:(i + 1) * minor_limit]
            justify = f"\n  {validator} {name} {subset} (by kernel_check_true)"
        definitions.append(f"""private def {name} : Receipt {r} where
  prices := [
    {part(offers, i, price_limit)}]
  minors := [
    {part(witnesses, i, minor_limit)}]

private theorem {tag} : Fast.{proof} {mass} {k} {name} = true :={justify}""")
    if parts == 1:
        return import_path, definitions[0]

    body, result = f"packet{parts - 1}", f"ok{parts - 1}"
    for i in reversed(range(parts - 1)):
        body = f"(Fast.merge packet{i} {body})"
        result = f"(Fast.{proof}_merge ok{i} {result})"
    definitions.append(f"""private def cert : Receipt {r} := {body}

private theorem valid : Fast.{proof} {mass} {k} cert = true :=
  {result}""")
    return import_path or "import Levine.LocalDoubleBatch\n", "\n\n".join(definitions)


@cache
def price_pool():
    """Replacement price orderings for the most expensive archived charts."""
    out = {}
    for line in (HERE / "middle-price-pool.jsonl").read_text().splitlines():
        item = json.loads(line)
        key = item["r"], item["k"]
        assert key not in out
        out[key] = item["levels"]
    return out


def pooled(src):
    # A star ticket from another chart is only a proposed price. Recompute
    # every payment on this chart. Retain the original witnesses for any
    # forbidden minor still used by the new lists.
    levels = price_pool().get((src["r"], src["k"]))
    if levels is None:
        return src
    geos = {tag: src["geos"][tag] for tags in levels.values() for tag in tags
            if tag.startswith("G")}
    return dict(src, levels=levels, geos=geos)


def module(src, direct=False):
    src = pooled(src)
    r, k, mass = src["r"], src["k"], src["m"]
    method = versions().get((r, k), "table")
    directed = method in ("table", "spectrum") and r >= 5 and not direct
    groups = [] if method == "grid" and not direct else None
    offers, witnesses, path, directions, early = inputs(src, directed, groups)
    _, validator, steps = VALIDATORS[method]
    batch, checks = precheck(src, offers, witnesses, method)
    validity = "valid" if validator else "(Fast.data_of_precheck cert valid)"
    prune = early and not direct
    check = "Fast.trimmed" if prune else "Fast.routed"
    initial = f" {early}" if prune else ""
    checked = "Fast.checked_of_trimmed" if prune else "Fast.checked_of_routed"
    extra = ""
    proof = "import Levine.LocalDoublePruned\n" if prune else ""
    if directions:
        proof = "import Levine.LocalDoubleDirections\n"
        check = "Fast.Directions.test"
        checked = "Fast.Directions.checked_of_test"
        initial += f" {directions}"
        extra = " (by kernel_check_true)"
    if method == "grid" and prune:
        proof = "import Levine.LocalDoubleGridSingles\n"
        check = f"Grid.Mixed.test Grid.grid{r}"
        checked = "Grid.Mixed.checked_of_test"
        path += (f"\n\nprivate def bank : Grid.Mixed.Choices := "
                 f"fun a => #{groups}[a.val]?.getD []")
        initial = " bank"
        extra = f" Grid.layout{r}"
    elif method == "xor" and prune:
        proof = "import Levine.LocalDoubleSpectrumXor\n"
        check = "Spectrum.Route.test"
        checked = "Spectrum.Route.checked_of_test"
        extra = " (by decide)"
    name = f"R{r}K{k}"
    geometry = "LocalDoubleFastSix" if r == 6 else "LocalDoubleFastTables"
    step = steps[r - 4]
    parts = [(i, min(i + step, 67)) for i in range(0, 67, step)]

    def join(xs):
        if len(xs) == 1:
            return f"part{xs[0][0]}"
        mid = len(xs) // 2
        return f"(join {join(xs[:mid])} {join(xs[mid:])})"

    theorems = "\n".join(f"private theorem part{i} : Holds atRow {i} {j} := "
                        f"@tile atRow {i} {j - i} (by kernel_check_true)" for i, j in parts)
    return f"""import Levine.{geometry}
import Levine.LocalDoubleMinors
{proof}{batch}import Levine.WeightedStarData
import Levine.MarkedCutTests

namespace Levine.LocalDoubleCut.{name}
open SpaceCensus SpaceCensus.CensusTable

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

{checks}

private def path : Routing := {path}

private def atRow (a : ℕ) := {check} {mass} cert path{initial} (Fin.ofNat 67 a)
{theorems}

private theorem allRows : Holds atRow 0 67 := {join(parts)}

theorem result : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := by
  apply {checked} Fast.agrees_{GEOMETRY[r]} (Archive.dims{r} {k} (by decide) (by decide)) (by decide)
    (show conditions {r} {mass}=true by kernel_check_true) MarkedCutTable.all_words cert path{initial}{extra} {validity}
  intro a
  simpa only [atRow, Fin.ofNat, Nat.mod_eq_of_lt a.isLt, Fin.eta] using allRows a.val (Nat.zero_le _) a.isLt

end Levine.LocalDoubleCut.{name}
"""


def outer_ticket(weights, words):
    """Pack the exact character maxima and the sums over each hyperplane."""
    assert len(weights) == 15 and all(0 <= w < 65536 for w in weights)
    assert sum(weights) > 0
    # The fifteen nonzero characters index both the edges and the weights.
    edges = [sum(w for w, v in zip(weights, SIMPLEX[1:], strict=True) if v >> j & 1)
             for j in range(15)]
    scores = [0]
    for cost in edges:
        scores += [s + cost for s in scores]
    top = [max(scores[x & y] for y in SIMPLEX) for x in words]
    gain = [16 * sum(weights) - 5 * a for a in top]
    assert max(map(abs, gain)) <= 1048576
    totals = hyperplanes(gain)
    assert all(0 <= a < 1 << 31 for a in top)
    assert all(-(1 << 31) <= a < 1 << 31 for a in totals)
    packed = sum(w << (16 * j) for j, w in enumerate(weights))
    upper = sum(a << (32 * j) for j, a in enumerate(top))
    table = sum(((1 << 31) + a) << (32 * j) for j, a in enumerate(totals))
    return f"⟨⟨{hex(packed)}, {hex(upper)}⟩, {hex(table)}⟩", totals


def exterior_inputs(src, skipped=()):
    r, k, mass = src["r"], src["k"], src["m"]
    words = chart(r, k, mass)
    prices, minors = {}, {}
    tickets, witnesses = [], []
    for i, weights in enumerate(src["weights"]):
        ticket, values = outer_ticket(weights, words)
        tickets.append(ticket)
        prices[f"E{i}"] = i, values
    for i, (tag, v) in enumerate(src["geos"].items()):
        text, req, exc = minor(v, words)
        witnesses.append(text)
        minors[tag] = i, req, exc
    levels = {str(p): list(prices) + list(minors) for p in range(r + 2, r + 5)}
    path = router(r, mass, levels, prices, minors, skipped)
    _, checks = precheck(src, [], witnesses, "table")
    return path, checks, tickets


def exterior_module(src):
    r, k, mass = src["r"], src["k"], src["m"]
    path, checks, tickets = exterior_inputs(src)
    name = f"R{r}K{k}"
    geometry = "LocalDoubleFastSix" if r == 6 else "LocalDoubleFastTables"
    descriptions = ",\n    ".join(tickets)
    return f"""import Levine.{geometry}
import Levine.LocalDoubleExterior

namespace Levine.LocalDoubleCut.{name}
open SpaceCensus

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

{checks}

private def tickets : List Outer.Ticket := [
    {descriptions}]

private def path : Routing := {path}

private theorem pricesOK : tickets.all (Outer.valid {r} {k}) = true := by kernel_check_true

private theorem complete : (List.finRange 67).all (Outer.test {mass} cert tickets path) = true :=
  by kernel_check_true

theorem result : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := by
  apply Outer.checked Fast.agrees_{GEOMETRY[r]} ChartWalshPrice.Adaptive.patterns{r}
    (Archive.dims{r} {k} (by decide) (by decide)) (by decide) cert tickets path valid pricesOK
  exact fun a => List.all_eq_true.mp complete a (List.mem_finRange a)

end Levine.LocalDoubleCut.{name}
"""


def exterior_rows():
    rows = {}
    for line in (HERE / "middle-exterior.jsonl").read_text().splitlines():
        src = json.loads(line)
        key = src["r"], src["k"]
        assert key not in rows
        rows[key] = src
    return rows


def archive():
    rows = {}
    with tarfile.open(HERE / "middle-rank-replay.tar.gz") as data:
        for member in data:
            if not re.fullmatch(r"levine_middle_hybrid[456]_\w+\.jsonl", member.name):
                continue
            for line in data.extractfile(member):
                src = json.loads(line)
                key = src["r"], src["k"]
                assert key not in rows
                rows[key] = src
    assert len(rows) == 1126
    prices = {tag for row in rows.values() for tags in row["levels"].values()
              for tag in tags if not tag.startswith("G")}
    for key, levels in price_pool().items():
        assert set(levels) == set(rows[key]["levels"])
        for tags in levels.values():
            assert all(t in prices or t in rows[key]["geos"] for t in tags)
    return rows


def bundles(keys):
    remaining = set(keys)
    for name, (r, ids) in BATCHES.items():
        group = [(r, k) for k in ids]
        if remaining.issuperset(group):
            yield name, group
            remaining.difference_update(group)
    for r, k in sorted(remaining):
        yield f"R{r}K{k}", [(r, k)]


def plan(keys, rows, size):
    """Keep registered modules stable. Group additional rows by rank and mass."""
    pending = {}
    for name, group in bundles(keys):
        if size == 1 or name in BATCHES or group[0] in SINGLES:
            yield name, group
            continue
        key = group[0]
        pending.setdefault((key[0], rows[key]["m"]), []).append(key)
    for (rank, mass), group in pending.items():
        for start in range(0, len(group), size):
            part = group[start:start + size]
            yield f"R{rank}M{mass}From{part[0][1]}", part


def uniform_four(group, rows):
    """Small blocks share the price-independent checks for one mass."""
    mass = rows[group[0]]["m"]
    # At mass 54 only the empty and singleton projections need tests.
    # A mass-52 row also covers every pair of normal lifts, so check one
    # candidate at a time to bound peak memory.
    size = (2 if len(group) > 12 else 4) if mass == 54 else 1
    entries, conclusions = [], []
    for i, (r, k) in enumerate(group):
        assert r == 4 and rows[r, k]["m"] == mass
        offers, witnesses, path, _, early = inputs(rows[r, k])
        prices = ",\n      ".join(offers)
        minors = ",\n      ".join(witnesses)
        entries.append(f"""private def e{i} : Fast.Entry 4 where
  key := {k}
  cert := ⟨[
      {prices}], [
      {minors}]⟩
  path := {path}
  early := {early}""")
        conclusions.append(f"""theorem R4K{k}.result : PhysicalChartRanks.Checked (Archive.basis 4 {k}) := by
  intro n
  exact @checkedAt {i} (by decide) n""")
    ids = [f"e{i}" for i in range(len(group))]
    if len(ids) <= size:
        validations = f"""private def rows : List (Fast.Entry 4) := [{", ".join(ids)}]
private theorem passed : rows.all (Fast.accepts {mass}) = true := by kernel_check_true"""
    else:
        blocks, passes, parts = [], [], []
        for i in range(0, len(ids), size):
            name, test = f"block{i}", f"passed{i}"
            blocks.append(name)
            passes.append(test)
            parts.append(f"""private def {name} : List (Fast.Entry 4) := [{", ".join(ids[i:i+size])}]
private theorem {test} : {name}.all (Fast.accepts {mass}) = true := by kernel_check_true""")
        parts.append(f"""private def rows : List (Fast.Entry 4) := {" ++ ".join(blocks)}
private theorem passed : rows.all (Fast.accepts {mass}) = true := by
  simp only [rows, List.all_append, {", ".join(passes)}, Bool.and_true]""")
        validations = "\n\n".join(parts)
    defs = "\n\n".join(entries)
    results = "\n\n".join(conclusions)
    return f"""import Levine.LocalDoubleFastTables
import Levine.LocalDoubleUniform
import Levine.WeightedStarData
import Levine.MarkedCutTests

namespace Levine.LocalDoubleCut
open SpaceCensus

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

{defs}

{validations}

private theorem checkedAt (i : ℕ) (inside : i < rows.length) :
    PhysicalChartRanks.Checked (Archive.basis 4 rows[i].key) := by
  intro n
  exact @Fast.checked_in_list 4 {mass} _ Fast.agrees_four Archive.dims4 (by decide)
    (show conditions 4 {mass} = true by kernel_check_true)
    MarkedCutTable.all_words rows passed i inside n

{results}

end Levine.LocalDoubleCut
"""


def emit(group, rows, direct=False):
    if len(group) > 1 and not direct and all(r == 4 and "weights" not in rows[r, k] for r, k in group):
        if rows[group[0]]["m"] == 54 or group == [(4, k) for k in BATCHES["R4Batch5"][1]]:
            return uniform_four(group, rows)
    headers, bodies = {}, []
    for key in group:
        src = rows[key]
        text = exterior_module(src) if "weights" in src else module(src, direct)
        header, body = text.split("\n\n", 1)
        headers.update(dict.fromkeys(header.splitlines()))
        bodies.append(body)
    return "\n".join(headers) + "\n\n" + "\n".join(bodies)


def selection(keys, modules=None, data="LocalDoubleData", namespace="Levine.LocalDoubleCut"):
    """An index bit is set by the checked theorem for that rank and key."""
    if modules is None:
        modules = bundles(keys)
    imports = "\n".join(f"import Levine.{data}.{name}" for name, _ in modules)
    definitions, cases = [], []
    for r in sorted({r for r, _ in keys}):
        rows = [f"Verified.single R{r}K{k}.result" for rank, k in keys if rank == r]
        if len(rows) > 64:
            pieces = []
            for i in range(0, len(rows), 64):
                name = f"group{r}_{i}"
                body = ",\n    ".join(rows[i:i+64])
                definitions.append(f"private def {name} : Verified {r} := Verified.ofList [\n    {body}]\n\n")
                pieces.append(name)
            rows = pieces
        body = ",\n      ".join(rows)
        cases.append(f"  | {r} => Verified.ofList [\n      {body}]")
    branches = "\n".join(cases)
    return f"""import Levine.MiddleRankIndex
{imports}

/-! Union of the verified singleton indices for each rank. Only the
corresponding proof can introduce a bit into this lookup table. -/
namespace {namespace}

open MiddleRankIndex PhysicalChartRanks SpaceCensus

{''.join(definitions)}private def index : (r : ℕ) → Verified r
{branches}
  | r => Verified.empty r

def selected (r k : ℕ) : Bool := (index r).bits.testBit k

theorem checked_of_selected {{r : ℕ}} (k : Fin (Archive.count r)) (h : selected r k.val = true) :
    Checked (Archive.basis r k.val) :=
  (index r).sound k h

end {namespace}
"""


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    group = cli.add_mutually_exclusive_group()
    group.add_argument("--all", action="store_true", help="use all archived and exterior rows")
    group.add_argument("--row", type=int, nargs=2, action="append", metavar=("R", "K"))
    action = cli.add_mutually_exclusive_group()
    action.add_argument("--write", action="store_true", help="emit Lean instead of comparing")
    action.add_argument("--audit", action="store_true", help="test integer proposals only")
    cli.add_argument("--direct", action="store_true", help="skip the prefix optimization")
    cli.add_argument("--per-module", type=int, default=1, metavar="N",
                     help="combine up to N extra rows of one rank and mass per source")
    cli.add_argument("--registry", action="store_true", help="include the exact selection module")
    cli.add_argument("--out", type=Path, default=ROOT / "LocalDoubleData")
    args = cli.parse_args()
    if args.per_module < 1:
        cli.error("--per-module must be positive")
    if not __debug__:
        cli.error("assertions are required, run Python without -O")
    rows = archive()
    extra = exterior_rows()
    assert not (rows.keys() & extra.keys())
    rows.update(extra)
    keys = SINGLES + [(r, k) for r, ids in BATCHES.values() for k in ids]
    assert len(set(keys)) == len(keys)
    if args.all:
        keys = list(rows)
    elif args.row:
        keys = list(set(map(tuple, args.row)))
    keys.sort()
    for key in keys:
        if key not in rows:
            cli.error(f"no archived receipt for rank {key[0]}, index {key[1]}")
    if args.write:
        args.out.mkdir(parents=True, exist_ok=True)
    n = 0
    modules = list(plan(keys, rows, args.per_module))
    for name, group in modules:
        n += len(group)
        dest = args.out / f"{name}.lean"
        try:
            text = emit(group, rows, args.direct)
        except Exception:
            print(f"failed to generate {dest.name}")
            raise
        if args.write:
            dest.write_text(text)
        elif not args.audit and dest.read_text() != text:
            raise ValueError(f"generated output differs from {dest}")
        if n % 100 == 0:
            print(f"{n} of {len(keys)} rows", flush=True)
    if args.registry:
        dest = args.out / "Selection.lean"
        text = selection(keys, modules)
        if args.write:
            dest.write_text(text)
        elif not args.audit and dest.read_text() != text:
            raise ValueError(f"generated output differs from {dest}")
    print(f"{len(keys)} rows " + ("written" if args.write else
          "checked in Python" if args.audit else "reproduced"))


if __name__ == "__main__":
    main()
