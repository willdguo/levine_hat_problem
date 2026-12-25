import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows08 : List (ℕ × ℕ) := [(2104, 256), (2105, 257), (2107, 258), (2106, 259), (2241, 260), (2242, 261), (2240, 262), (2239, 263), (2749, 264), (2750, 265), (2752, 266), (2751, 267), (2886, 268), (2887, 269), (2885, 270), (2884, 271), (2111, 272), (2112, 273), (2114, 274), (2113, 275), (2233, 276), (2234, 277), (2232, 278), (2231, 279), (2756, 280), (2757, 281), (2758, 282), (1112, 283), (2878, 284), (2879, 285), (2877, 286), (1338, 287)]

def planes08 : Planes := [0x0, 0x3030b8b888228888882200aa842e8484fca91144a50fa9a9d1d13c3caaffa6595500b812ed12b41ee11e0c0cd12e8822fcfcb847669900aa114455ff6a6a0c59953fd1d1cc99aaff114455aaa9a9cfcf00aad12e8484e11ee1b43030edb88822956a11440f0f6a6ab8473c6900aa65cf0c0cd1848822dd8888885500b8b8ed12, 0x692d11eef36ab8cfd1f347a9b3118f61c3866a481bbb464633aab70c21de9e38591db7b5ef46d95b5bba7799d28b8b47a9476a4bcf032e8430edb759619e6a91fb95e12de20c1212d159cf8b1c1c669974655a2191d5f198baae3377f2c08448f8d68bfc1eb43bc4b8cccfca1d48d3a62dc3956efc65d10c30656ad1bbccf1f2, 0x9c32fccfc0ae77216530b8101a211a2f5616d56ee22e22886677f7aa4632dbc48c226de52375b771e67a8800b677edde67652991aa22e2c89acec7cbc6f2832103e9463dd20323dc99a266dd2dd2edb8889805fd5d4c13e30c8044aa78c3e6d933ce9956fd91a29965993f6e84919a52dc1e7c65bb89cfa566fe512ea9030da4, 0xc02e99b8d10065207ad1690f20bae0852f18b416b4473ca5ff9926a655abb9aa962d2f41689670b0848d55991822cd3164b9f948edb85566a4c326a259f25502ccecd18adc2e69f1ee1121cf026b8a127711445799221da687e996a55d9aada1aaecbb107b515533b60f65f81aa5d03e48d3dddcf0b578a33003ae6610035804, 0xd2de99ffd1ee2f2f5dfff9ff0fa5aaaff0f1b076b0ee6aafffff92d60fa5eeaa9f2f021fdbf6ffaa8f0fdd88ba2268a5df75f64f5bf0ffeebf47f7e2fbf2f0a5d21cd1ffd0ee2bffddfff13f0fe5aabaf0f0007799ee4bad8fefb2d70785faabbbee960ecbf0ffaabf0ffde9baa075a4f757d24b4bf5f7af3f87ff66bb03f8a1, 0x2f0166002e11d0d0a2000600f05055500f0f4f894f11d55000004d09f050555560d0f0f00409005570f0227745dd175f008a00b0040f001140b8081d040d0f5f2f032e002f11d40022000e00f01055450f0fff886611f45070104d08f0705554441160f1040f005540f00217455f0f5e00a820b0040a0050c0f8009944fc075f, 0x100000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok08 : (pairChunk input.layout bank rows08 == planes08) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
