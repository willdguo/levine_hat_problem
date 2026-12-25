import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows23 : List (ℕ × ℕ) := [(2320, 736), (423, 737), (424, 738), (2321, 739), (2425, 740), (536, 741), (535, 742), (2424, 743), (850, 744), (2563, 745), (2565, 746), (2564, 747), (2671, 748), (2672, 749), (2670, 750), (2669, 751), (2326, 752), (2327, 753), (2329, 754), (2328, 755), (531, 756), (2420, 757), (2419, 758), (2418, 759), (2570, 760), (2571, 761), (853, 762), (2572, 763), (2663, 764), (2664, 765), (950, 766), (2662, 767)]

def planes23 : Planes := [0x0, 0x4411cc990303a9030c0c8484aa5500556ac0c095cc9922dd0000aa55218bcfcfee110f0faa006996a50f4411c3960000699600000f0f2288aa00c3968888a50f6996aa000f0f88880000c3962288a50f44110f0f00006996a50fee11c396aa00a9030303cc9922880055aa55e21d0c0c4444cc99c0956ac0cfcf4712aa550000, 0x65cf747487960d5ade30e50ba60c84c0250f4bd61d7b0c0c8b56cfcf0d0fb469659ab4a547038e18bef00c59a64d2ec04d8e489577aa0c0c8b56cfdbedcfd7ff8e18038bf02d479a6a48a64d0c59fa780c0c55bb6a844d8ef5eecfcfcfdba9470d5ac31e30fc65cfc048a60ca59a9ab80c1d3f6a69c7250f96780f0ecfcfa947, 0x20000f877fe7019fec110a55cb0f290f4a0cf47188400c0c4b0e039a0d0fe9c64a85e6d4aacc6a1c8f4703520b9affa6411b088c6a840f0f7431aadc0d0f8347038ac35aedd3658ad6b0620c0c5d84400000479a430b288d8e480000c34a3db7680956f144002f0f0019a299054aa7960303874fbdf7239ac6d900016a0c0288, 0x97f39ae533b37a2ca61d1ea5bb3f5b2e916a332274ad1e3c917a782c75aa02005d266e195a2dfbef19a677637b2ff373392f52388343b76a3021d17a1c3cbf6af3f212a02c9513abbafc12b430e95229957b844937aa173b91733c2d96e81f371bb37a3cd16ad37b12a192305028ae143f2e51b31c34b668060855bb16b8b76a, 0xd6f0dcf533a23b2ec712dcf5bb2e3b2ed261f07830a87a3cd271f87431aa66005d374411faecf8ed1d375573fbeef0e139b75030a6c0b0e930b9d172b8fcb0e9d2f1d0f0208033aad3f3d0f430e83228d670c45133aa7b3fd670fc7593ea7b3719335030f0e9f0e910319030f0e9a1823fb75533b8f4b0e906915533bafcb0e9, 0x2b0f230acc5dc4d13bef230a44d1c4d12f9f0f8fcf57c5c32f8f078bce55ddffa2c8bbee05130713e2c8aa8c04110f1fc6c8afcf5d3f4f17cfce2e8d47034f172f0f2f0fdf7fcc552f0f2f0bcf17cdd72b8f3baecc55c4c02b8f038a6c15c4c8e6ccafcf0f170f17efce6fcf0f175f7ec0c8aacc470b4f17f9eeaacc45034f17, 0x100000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok23 : (pairChunk input.layout bank rows23 == planes23) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
