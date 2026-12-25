import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows01 : List (ℕ × ℕ) := [(2050, 32), (2051, 33), (2052, 34), (2, 35), (2185, 36), (2186, 37), (2184, 38), (270, 39), (2805, 40), (2806, 41), (2808, 42), (2807, 43), (2939, 44), (2940, 45), (2938, 46), (2937, 47), (2056, 48), (2057, 49), (2059, 50), (2058, 51), (2180, 52), (2181, 53), (2179, 54), (2178, 55), (2812, 56), (2813, 57), (2815, 58), (2814, 59), (2932, 60), (2933, 61), (2931, 62), (2930, 63)]

def planes01 : Planes := [0x0, 0x8a7770008a7d27df713be7d5213be12444a0812e14a0803befb5203befbf70a08fdd70a08a7d71e6120884461208812e41a0848e41a08302d9861302dc261f95a3220f9ff3220480023da4800237f22207fff22207f5a96e90200964c0200c06901169a690116420023df420079df11b3466911b31c69ccec520096ec5200, 0x7a6482a57a6427df30645aa5959e5a00e0cd14c1459614c12e0118ac2ea4bdf32ac48a8070c47dda28402a049d1a2a04ba6d04c407375ec427b36b1b27b3dc4170c056c0d53a56651732ab1717320e6d4bf2313b4b579464a0c8580105935801784407d2cd1e07d21592f1124f920648637750896377e7d3e26952045f330804, 0xca09599ecaa9d91eed3340ac68ac40a9459a7c2d408d7c28c60d9dbfc6ac9d139a29c7d7c029b88d486d539f382d039f3c8c2c29d6c47c29ff9e87bbf59e09fbc53a8ca9e5ff8c2c4e2d3c084e8d38c00aa8fccd0a0d78294845d9bee808d9bb95bfee8d40a5be8d44ad559b5eadae89399e68a5339e62ad9e0cd1bfd11e89bf, 0x25127a0025127aa023da7f5223537f5644042112440121124ac165524a60655e65b722092fb710012337164163774641571271b73f1a21b712407df3124075b32f177b162f127b9221d21ff621521f164e2421124e8121924881255248c425566fb702012fb712012bf71c4521f74757160031b71e0039b733d22df732c075f7, 0xf5fefffef5fefffef5fefffef5fefffec4cdaffec4ccaffececcaffeceedaffefffecec9fffedcc9ff7edec9ff7ecec9ed5efffeed5efffeed5efffaed5efffaf5fefffef5fefffef5febffef5febffeceedaffececcaffeccccaffecccdaffefffecec9fffedec9fffedcc9fffecec9ed5efffeed5efffeed5efffeed5efffe, 0xa0100010a0100010a0100010a0100013b3350013b33500131335001311350010001313700012337008121370081313700a1000100a1000100a1000500a100050a0100010a0100010a0140010a014001311350013133500133335001333350010001313700012137000123370001313700a1000100a1000100a1000100a10001, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok01 : (pairChunk input.layout bank rows01 == planes01) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
