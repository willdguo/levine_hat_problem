import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows25 : List (ℕ × ℕ) := [(2333, 800), (2334, 801), (2336, 802), (2335, 803), (2464, 804), (2465, 805), (2463, 806), (2462, 807), (2525, 808), (2526, 809), (2528, 810), (2527, 811), (2657, 812), (2658, 813), (2656, 814), (2655, 815), (2339, 816), (459, 817), (2341, 818), (2340, 819), (2458, 820), (564, 821), (2457, 822), (2456, 823), (2532, 824), (2533, 825), (2535, 826), (2534, 827), (2650, 828), (2651, 829), (2649, 830), (2648, 831)]

def planes25 : Planes := [0x0, 0x40bf68a440bf685b407301fe408c01fea46840bfa49740bf01fe8cbf01fe8c400808498508084985083b2020083b202085b6080885b608082020c4082020c408c40820dfc4f720df08088549080885b620df08c420df083b49850808497a08088cbf01018cbf01014040a4684040a4680101408c0101408c685b4040685b4040, 0xf6b6baf2f64945a93f0c9f61c0809f61641ff6499b77f6b69f6125169f61daa99f9ff2459f9f0d45569af6f6a99af6f62ce19f9fd3e19f9ff6f6043ff6f6fb3f04c0f629fb37f6299f602ca89f9fd31ef62956a1f629a965f2ba9f9f0d3f9f6025169f60da169f60f6f6641ff6f69b1f9f603f809f60c080baa9f6f645a9f6f6, 0xa52908ffa59fb2f6df206c3f1fa06cc013f7699f88ff6929c956da37c9a9ff21a596bfbaa596b2ba00446ca056446ca0131f69963f1f6996c936fac1c93601c1fa01c9c0fe36c93f69f613e86969c0016ca9ffa16c5656214000a569b27fa5f6dac8c9a900c8c9a9699613f7699677f76c3f205f6c3f1f5ff7f6a596b2f6a596, 0x3afe5ea93ade56563f1f1ad63f9f1ae93fc072deb73f72fe3b7e569e3bd7568853be3f3f53be3f3f56a9733f56a9733f56a91bbe56a91bbe52a83f3e52a83e3e3fc1529e3ff7525e1bde56411bd796a973c956f7739f56777f3f53d73f4053de56a93b2856a93b2872283f3f72283f3f1a291f3f1a293f3f56a93a2856a93a28, 0x32fe5eff32de56561f1f1ade1f9f1ac832c172deb2fe72fe1b5e129e1bdf1288139e1f1f139e1f1f560072015600720112881b9e12881b9e520132015201320132c052de32f6525e1bde12c81bdf928872c856f772de56775f1f13df1f5f13de12881b0812881b0872013201720132011a081f1f1a081f1f5600320156003201, 0xcd01a100cd21a9a9e0e0e521e060e537cd3f8d214d018d01e4a1ed61e420ed77ec61e0e0ec61e0e0a9ff8dffa9ff8dffed77e461ed77e461adffcdffadffcdffcd3fad21cd09ada1e421ed37e4206d778d37a9088d21a988a0e0ec20e0a0ec21ed77e4f7ed77e4f78dffcdff8dffcdffe5f7e0e0e5f7e0e0a9ffcdffa9ffcdff, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok25 : (pairChunk input.layout bank rows25 == planes25) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
