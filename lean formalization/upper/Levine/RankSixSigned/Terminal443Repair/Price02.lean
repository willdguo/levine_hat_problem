import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows02 : List (ℕ × ℕ) := [(2060, 64), (2061, 65), (2063, 66), (2062, 67), (2170, 68), (2171, 69), (2169, 70), (2168, 71), (2822, 72), (2823, 73), (2825, 74), (2824, 75), (2928, 76), (2929, 77), (2927, 78), (2926, 79), (2067, 80), (2068, 81), (2070, 82), (2069, 83), (2163, 84), (2164, 85), (2162, 86), (2161, 87), (1138, 88), (2828, 89), (2830, 90), (2829, 91), (1398, 92), (2922, 93), (2921, 94), (2920, 95)]

def planes02 : Planes := [0x0, 0x7088a7777280ffda2df7333e755a31364a4c0b1612e1091e48a0a95a4aa8f1f72a88fd77288096e91e6100a875ff02a0104c51167bd2531e4805a9ff4a0dc261f152793ea9ff7b36531e7bd25116237f02a075ff00a82d5296e92880ce442a88f1f74aa89a6948a0091e12e10b16797f02054669000d2df7ffda728094447088, 0x1b32f08563f27c850bf282658f72828081978d5745b6d6013d172a4077f2ae651b3291b661f264a42a408264bc44b3b2c197be645d97e7323d1719d344c1ac4162ac46c0e62c0e25e732915bbe641d5bb3b243bbb157c79ea86852c16c492801519a77f2c79e0e24e532897abe647c688081419fb157f40db04963f22c491b32, 0x21378332582123b634ada916d396e221ddb68d13ab339ea0271347970792248d7b375e6900212b33a3d3a9b3b993d1b7ee20e5336f7ad4a127b63f170736b2453e04073715f72596d4a1ef32e533e268e28405d7ab93aa81a37b122030206805751734a1a31b25338ca1efb7bf335e21e220931bab36f3936f32582143b62137, 0xc6e4782096acc868d2e44c20228d5d7e7f5a208c4c2102e4c8c99e8cf800cdd6a5d7e8a1af9fc8e921b74c2123bf4c695d7e319fcc2421d7c868e5bff82074a5c7d7f820deacc86812e44c2402ac5d365d5aa88c4c0112c448a18eacfb9285d6aff7c8212db7c8e923d74c21219fcdff5d7e11b74c2021f7c8eca59ff820f5d7, 0xf7deff7ee7deff7ee7deff7ef7feff7efffbaffeffdabddefffabdfefffbaffeaffecce9affecce9affecce9affecce9ff7ef5feff7ef5feff7ef5feff7ef4ecf7feff7ee7deff7ee7deff7ef7deff7efffbaffefffabdfeffdabddefffbaffeaffecce9affecce9affecce9affecce9ff7ed5feff7ef5feff7ef5feff7ef5fe, 0x8010081080100810801008108010081000550010005400100054001000550015001331750013317500133175001331700810a0100810a0100810a0100810b1308010081080100810801008108010081000550010005400100054001000550015001331750013317500133175001331700812a0100810a0100810a0100810a01, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok02 : (pairChunk input.layout bank rows02 == planes02) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
