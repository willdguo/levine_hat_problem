import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows26 : List (ℕ × ℕ) := [(2342, 832), (2343, 833), (2345, 834), (2344, 835), (2449, 836), (2450, 837), (2448, 838), (2447, 839), (2541, 840), (2542, 841), (825, 842), (2543, 843), (2646, 844), (2647, 845), (915, 846), (2645, 847), (2349, 848), (2350, 849), (2352, 850), (2351, 851), (2442, 852), (2443, 853), (2441, 854), (2440, 855), (2547, 856), (2548, 857), (2550, 858), (2549, 859), (2641, 860), (2642, 861), (2640, 862), (2639, 863)]

def planes26 : Planes := [0x0, 0x101e02c0101c10da96521de884421de64a801014589010121de2de121de0cc04848c0f3484888bbe9250808a16d08082d1e484865564848080804c808084c804488212165a9212120202c1f20200d3e2121c00c2121e12da89b202089ba202025e940bf6da140bf4848448848480cc040bfc80440bf804ca9654848e12d4848, 0xbf40b7889e61003fba32deff0c84deffeda99e617b3fbf40deff45b6deffd221b7b7be8db7b76053b384df20651a97688c61b7b752bfb7b797680d09df20db970c48de219bdfde21d6d6cc20f7f77bb6de21d2edde21645bb7a4f7f72113d6d6659eb6f6fb48febeb748c581b7481b17febeb27ab6f62cacd6a1b7480837b748, 0xc4b74941e5b7dfe076fe6da1525a4c80337729b7014108b7e916db69c837deffad9eb7b6e5d6b7a4888c04e85a404ce83bb729d6f7b7619ee97eba41a17e289fda21c816df20e937619e32fe40bf20694ca11e336d803a2168688cbfffedad9ed248c8374040803f61d67337299ebfb725a9c1416da15b5bb796e59eb780add6, 0x3b0856a93b0857883f3f3b881f1f3a891e1e33083f3f33083b1e77a81b1f76a81bf67f7f53be7f7fd62d5b7f1ee15b7f1ee95bbe56e95bf65ae837765ae83fa83e1f53a83f1f7388339e768933bf56a9721f5789733f77893f3f73bf1e1e739e16e17a7e56a97a767a6877377a683f375ae1bf3f5ae977775ea172685ea13a68, 0x33005701330057003f3f3b881f1f3a8832013300330033003b1e33a81b1f32a81bde5f5f53de5f5fde0c5a495e405a491ac85bde52c85bde5a4932415a493a893200530033007300339e328833bf32a872005701730077013f3f33bf1f1f339e12c85a5e52c85a5e7a4972017a493a015ac8df5f5ac85f5f5e0072495e003a49, 0xccffa8feccffa8ffc0c0c477e0e0c577cdffccffccffccffc4e1cc57e4e0cd57e421a0a0ac21a0a021f3a5b7a1bfa5b7e537a421ad37a421a5b7cdbfa5b7c577cdffacffccff8cffcc61cd77cc40cd578dffa8fe8cff88fec0c0cc40e0e0cc61ed37a5a1ad37a5a185b78dff85b7c5ffa53720a0a537a0a0a1ff8db7a1ffc5b7, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok26 : (pairChunk input.layout bank rows26 == planes26) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
