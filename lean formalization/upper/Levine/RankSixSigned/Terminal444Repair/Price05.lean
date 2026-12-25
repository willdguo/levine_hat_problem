import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows05 : List (ℕ × ℕ) := [(2078, 160), (2079, 161), (2081, 162), (2080, 163), (2405, 164), (511, 165), (2404, 166), (2403, 167), (2583, 168), (2584, 169), (2586, 170), (2585, 171), (2912, 172), (2913, 173), (2911, 174), (2910, 175), (41, 176), (2085, 177), (2087, 178), (2086, 179), (2412, 180), (2413, 181), (2411, 182), (2410, 183), (2577, 184), (869, 185), (2579, 186), (2578, 187), (2904, 188), (2905, 189), (2903, 190), (2902, 191)]

def planes05 : Planes := [0x0, 0xa5a5f5f5aaaa0af5a55a55aaa5a5a55af50aaaaa0a0a5a5a5aa5505055aa50af5a5af5f5aaaa050aa55aaa55aa5aa55a05f5aaaa0a0aa5a55aa5a0afaa5550affff0aaaa00005a5a5aa55aaa55aa5aa5a5a55555aaaaaa5a05fa55aa050aa55a00ffaaaa0000a5a55aa5a5a5aa555aa55a5a5555aaaa55aa05faaa55fafaa55a, 0x5fa01be45a551ee4e4415f0a1b140055b44ef505b14ea55a5a0fe111affa1e4e050a72725a557d887228f5af77280faa2d22f505d8d800f0aaf0d82705a08827d727fff0d8d8a0afa0057728a5ff772df000d8d805f57d22777205a07782550fb1befff0b14e0af55f0ab4bb0055e1445aa5b14e05f5b114e11b5f0a14e4aaff, 0x365a1e05cc0a1f05550e1b7db1b5bb275eebb1725aeb4e2796f0eafacc05f41b4e88f00f44820d87a058aa96afa755938a78f536a05f05c61bd25f78eed2af875d8211ddaa5511ddfa3cd88fffc92785af6c728d5f9c5da00a004ed7f5804e87a05e33ffa0eec305118d51554127ea111b72bbf54e8dbbb5fb1e33ff15056300, 0x1fd8041e28d8fb1e88820a163c38a51e29c2bb36d2c2f5365c820414be821f147df5b1417d024cc18820e13a877744ce27a7eed327871eec2dd54e6139da1e161b4928d74e1bd7d7eb2127871ee50f8db102d25fee92df7244442857bec4275711b07282115f42871bb478780b3362885fb4c6824bc6c63def0e4e720b1b5e82, 0x1fd82c10f8d8d810cc020a01fc30a0013bcabb32e6caf0325e022201fe02320170f0f07370024c038734a4ba8033008a22e1eef222ce0eee08d00ae808da4a8e1bc808d0fad8d0d0ea202291fee02293bb0ada1bfa9ad8364e822a02fe0222023cf172f23c4e420714b034f8043326885af1cef24acece3fc81a0afa281b0a8a, 0xe027f3ef072727ef33fdf5ff03cf5fffc43544cd0d350fcda1fdddff01fdcdff8f0f0f8c8ffdb3fc7fcf5f457fccff75dd1f110ddd31f111f72ff517f725f571e437f72f05272f2f15dfdd7f011fdd7f44f525e4056527cdb1fdd5fd01fdddfdcf0f8d0dcfb1bdf8ef4fcf07ffccdd77a50f310db53131c037e5f505f7e4f575, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok05 : (pairChunk input.layout bank rows05 == planes05) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
