import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows17 : List (ℕ × ℕ) := [(2277, 544), (2278, 545), (2280, 546), (2279, 547), (286, 548), (2207, 549), (2206, 550), (2205, 551), (2782, 552), (2783, 553), (2785, 554), (2784, 555), (2715, 556), (985, 557), (2714, 558), (2713, 559), (2285, 560), (398, 561), (2287, 562), (2286, 563), (2214, 564), (2215, 565), (2213, 566), (2212, 567), (1116, 568), (2775, 569), (2777, 570), (2776, 571), (2707, 572), (2708, 573), (2706, 574), (2705, 575)]

def planes17 : Planes := [0x0, 0xd827142bd728526d4d82b14ef43b41be498aeb142be81be4827decd08d72714d27d8142bd728cdf24d824eb16ba441beb073eb142be8e41b827d1529728d714d0e32eb14e8d41be4827dab688d72b271d827142bd728734c4d82b14ed51a41be615deb14e8d4e41b827dc407728db27127d8142bd72885ba4d824eb123ec41be, 0x6e7a927ac6ddd638b0c1077ad62e38b599145047b97645a2ef6154771392b38ce50ec7d0dac1b8b61a94e5673eb6bb3611a2687fecdc948c2ea07d99542a19d9778b26ce08d0190174051aaad9a71aab647cd0c8988f2d129b1a68169b92dd53557a0ae25d7a5eb937461d110889b0fe86618562acbb9462314fe36284b41f91, 0x9b94c25975709e47a99a368f1cc77703d71d4186cf4527453e80132c4c7199994a6cad59594479834c34c7c8ef97b5bf528c45927599bd764382f6be7fe4333f793258bb928578a34a88d909fa139a4b4a4aba5db2a2ac72da24c3e518e67f7d093cbb8f2d10265f880bc407094b1a952f9642d7be4576e3ab9a8f8fe4e7fe7e, 0x52aa01444cb84f1261803f0414c4651695966fd6cf84619e65943c201fdcbe82e8e700977d6a347d7c08454e7b2f919cafc3d7858fd7a6240847e2653d6203c072ff2995834963c762d3b353ba81aa0b55567f0dd7c4630e14007d750ed87b77aca243440d2f6f759a16000c3f33d61cba96ffc0af124e650b1ad32007376794, 0x16ba2c5040f860507110320154446001939e43d6cbcc41dc771432215f5cba89e0e4c5d5716075755616c5cc7135b1bca291c784a380a7240004a2ac312067a836ba049086c844c07210b605fa00af1d535e535dd3cc415c479473745f5c7b7ca0a1c3c4212067759014808c3131b2bca285c7c4a3004765011c83ac093523bc, 0xed45ffafbf07bfaf8eefcdffabbb9fff6c61bc293433be2388ebcddfa0a345771f1b3a2a8e9f8a8aabeb3a338eca4e435d7f387b5c7f58dbfffb5d53cedfdc57cd45ff6f7d37bf3f8def4dff05ff55f7aca1aca22c33bea3a8eb8c8ba0a384835f5f3c3bdedf988a6feb7f73cece4d435d7b383b5cffb89afee37c53fecadc43, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok17 : (pairChunk input.layout bank rows17 == planes17) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
