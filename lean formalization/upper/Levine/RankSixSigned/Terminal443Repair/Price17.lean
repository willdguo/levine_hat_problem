import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows17 : List (ℕ × ℕ) := [(2277, 544), (2278, 545), (2280, 546), (2279, 547), (2412, 548), (2413, 549), (2411, 550), (2410, 551), (2577, 552), (869, 553), (2579, 554), (2578, 555), (2715, 556), (985, 557), (2714, 558), (2713, 559), (2285, 560), (398, 561), (2287, 562), (2286, 563), (2405, 564), (511, 565), (2404, 566), (2403, 567), (2583, 568), (2584, 569), (2586, 570), (2585, 571), (2707, 572), (2708, 573), (2706, 574), (2705, 575)]

def planes17 : Planes := [0x0, 0x33cc3c03c33cccfcfcccc3c3f3cccccc3003c33c3ffccc3333330c3fc3c3fc3fcc333c03c33cc303fccc3c3cfc33ccccc0fcc33c3ffc33cc3333fcc03c3cfc3ffc3fc33cfcc0cc333333c003c3c33f0333cc3c03c33c3cfcfcccc3c303cccccc0330c33cfcc033cc33333f0c3c3c3f03cc333c03c33cc30cfccc3c3cfc3ccccc, 0xcc3c4b74f3f384788b48fc3f87480f3ce1d2fc3311de00c003f02dd1cc30ddd1ff0022e2f3f3eee21d213f0ce2e200c34848fc337848ccfcf30fb4770ffc4bb8b4483ff0b478c3f33f3c484b00f378b43f3321ee00f321e211ddf33c1d220fcf2ed13ff0ddee003fc033eedecccfeeddfc00487800f3848487b4c0008774f03f, 0x12ee51a911e22551219e3fc02661c0c386686566696b95a622124a5a1e126aa56a9a96a5996a56a544a8ee2d59552ee1ead92122dad9dee10f306eeefcc3255961ea033f61ea33c3e1dde9d5d1e12661e2229b55d2dd9b554b786a99b4a5965648a6211d6a47211d6a6a849b66a97b953f3c52adc3ccd5262a261e11d5561ee1, 0x31d1198530224dd51002b47816938488bff7579536f737ea0c135e71201c5e240b9805d865f8bad81186ee10e5dee1dcad8002304280dcf27444003087840e2601c44b84013b4b473222a078123166a8eee266e2cec0661d7f4c07663b1b63d05e2931d15e69ced162a1b3979623c79db844721f7b84f716744031c3ae103e23, 0x3cf051f53c2245551e10b0f818118088a2e147f422ee07ee00100af8001c0aac0b9825d2f1f8d0d25504ee03b554e0c3ab880330f688d0f077842221f70422212ce143f42c2a43473c30a4f81c3122a8e2e147b4c2cc4759515e03fc111d03dc0aa801d2fae8c0d26220a281f620e283bb0c531df78cd91477843300f7943220, 0xcf0fae0acfddbaaaefef4f07efee7f775d1fb80bdd11f811ffeff507ffe3f553f467fa2f0e072f2faafb11ff0aab1f3f5477fccf0d772f0f88fbdddf08fbdddfdf1fbc0bdfd5bcb8cfcf5f07efcedd571d1fb80b3d33b8a2aea3fc03eee2fc23f557fe2f05173f2f9ddf5d7f09df1d7f44f3ace20c732eeb88fbccff08ebcddf, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok17 : (pairChunk input.layout bank rows17 == planes17) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
