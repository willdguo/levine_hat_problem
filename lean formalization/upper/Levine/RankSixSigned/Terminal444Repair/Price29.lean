import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows29 : List (ℕ × ℕ) := [(2359, 928), (2360, 929), (482, 930), (2361, 931), (2237, 932), (2238, 933), (2236, 934), (2235, 935), (2753, 936), (2754, 937), (2755, 938), (1111, 939), (2630, 940), (2631, 941), (2629, 942), (2628, 943), (2366, 944), (2367, 945), (2369, 946), (2368, 947), (2245, 948), (2246, 949), (2244, 950), (2243, 951), (2745, 952), (2746, 953), (2748, 954), (2747, 955), (2622, 956), (2623, 957), (898, 958), (2621, 959)]

def planes29 : Planes := [0x0, 0x3c69162b963c24e30c9e963cc1a9c39624c7693c68d43c96c3698395693c3079c396162b963cdb1c0c9e69c33e56c396db38693c68d4c369c3697c6a96c330796579693c29c03c96c369c22b693c716d3c699403963ca69e8eb6963c43d4c396cf2c693c29c0c369c369687e96c3716dc3969403963cf3348eb669c3167ec396, 0xe5587ff8ad232d2898d94d6d5cca972b77d7b5c43ddca71ae9d4f990b2b6da588c64e96e52233508f1b08e04a1a097d4902c4ac4ab4a3126e92bb9397120b331f6314de34746d5bd9b8cd634b53bb069abbdde5eb2c753b031aaaddc5710d931bfa3e7e3d1d0162b9bd93df62307d90068d448c8e7c73e0658c3c4e07facd99b, 0x3bb3234d7dd8acc50b18b4925ceffeddb5a38e2b06b1ecfd73b738b42145d19b24d58bc9ba1816d98186e246c371fd5f78b76227f99b1b944306fbb6bb9eb151f504f69ebc8ffdc7c4b67a047d49580980dc1dd15046832c1684426e760cdf912b9631aec7f4cfc9c814ac93267d938bc3a3a3efbc45d66b891268b276491f24, 0x1a906e460782c71eca80fa04ce624f161388ef6e46907736029c7e0aafd45c0e22fd8f857cd443c5fcb0867cae3bdbd422771303295950a46bdf42e32952001211436d0746d3d75fc1f17fd7aea588c1dbd6b21b96d65432169c39c5f9c4531326a805d4461f73d5f9364438673b3780f1b492c8af1496e7e30c12206f136f94, 0x1b104f4e0302cf0edb10d001ca62ca011300cf6e0210ff3e53145001ab54d80900fc8bff50545355ddbe827ecf7fdb5405210622065814344b0e0622095e449011804d0e0202df0ed1305001aa208d17db54df5f9256df3e47145144fb54db1000a901fe68545355d93e003a477f1300c4a186ea80549277cb0e06224f5f0b14, 0xe4efb0b1fcfd30f124ef2fff359d35ffecff3091fdef00c1acebafff54ab27f7ff037400afabacaa22417d81308024abffdffdddffa7efcbb4f1fdddf6a1ffefeeffb2f1fdfd20f12ecfafff55df77ff24ab20a06da920c1a8ebaebb04ab24efff57fe01bfabacaa26c1ffc5b880ecff3f5f7d157fab6d8834f1fdddb0a0f4eb, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok29 : (pairChunk input.layout bank rows29 == planes29) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
