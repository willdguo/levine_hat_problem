import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows16 : List (ℕ × ℕ) := [(2273, 512), (2274, 513), (2276, 514), (2275, 515), (285, 516), (2204, 517), (2203, 518), (2202, 519), (2786, 520), (2787, 521), (2789, 522), (2788, 523), (2718, 524), (986, 525), (2717, 526), (2716, 527), (2281, 528), (2282, 529), (2284, 530), (2283, 531), (2210, 532), (2211, 533), (2209, 534), (2208, 535), (2778, 536), (2779, 537), (2781, 538), (2780, 539), (2711, 540), (2712, 541), (2710, 542), (2709, 543)]

def planes16 : Planes := [0x0, 0x111e51ae1de2616e43bc030c8c7cf0f0857a48b745b588780000cdcdc0300dfdfc0cd32cf0f01ceca8a8878898687474c43b0000040bc0cf2121e51ae11125d5ecec00002c23c03048b7a45b8878646b030c3838f0f008f82a2a111ee5ea1de2adad21216d9de11100008c8cc0cf4c438788baba7474757ac13efc0cf1fef0f0, 0x38c98adbc4ea6aabc27e3fc341f1f33f67e15027d867239cf03f717d0c0cbd4dc0cfe73430fc1b3bea15c6c13a6575b92fe830f02fdb03cc90a0786e6c4c4b6417e4f3cc2bd83fc03a4249ee79c606f20c0fe31c3cff23ecabab629361a462bc777bfac5f4643616330301fd3000b14d9c9be7e7d3ef52688342f30373b2ff3c, 0x6ca0d71798818bcb8488ab988a4598680c0745dd273029c62aeae313e5d690ef51a24447516e9fbfce14969cd2b7e793ddd6babad13a49b6f5d55b56a5b694a0bf505daea7b7619d575f16e4659f1c28bab6ceed4675fe0d8f4036aa3a8b058a27d3ab51142b607ca8a88777646874f4aaa2d717ea0ab76f2e60262a5eef15e5, 0xe4d6c9f6e7e848417e3ecf3ef9a0f63c1fd0172fdf2aa8c2de1e4c4e80a48e81684c734d634a08020c9f831c01a55cdcdf068a40e0be65f447700c6ab49b4a4cc4c44261c3fa4c72de1edc2cf51de36d1e901f0a9a7fe0f084b70c4780b8df8648029b087609d814477ac13f00710dccdf105094e4efa9ef4b70cc75b08e1f1, 0xaf760cffafad0d0577feafabf50fa65cbf761affbfafbdc7f7fe2febf5efae9f7a48271f8d4f5f5f5177fbddae5f57d6fa1efa4a2aae7fbf535abaea1fde00c8af660febabaf0d07f7feaebbf50fb24dbf761adfbffaf5d5fdf72fe2f5ffff9c7a0eef5a8c0f5f5f5352fbffaf5b07c6fa0c205e2eef7fbf535afaf51fda15d, 0xf500bf2005052f2fa880150500af059f3400be000405042380801d0100a10517085b388a0f0b0a0a0aea00422f0a0a02105f105b5d5518000aca54515e025f537501bf0145450f2f8080151500af05de2400be02040000a2a0a08d0180a00007185f100a5f1f0a0a0aca50400f0a4f03105f38fa1d1108000aca5050ae025e02, 0x1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok16 : (pairChunk input.layout bank rows16 == planes16) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
