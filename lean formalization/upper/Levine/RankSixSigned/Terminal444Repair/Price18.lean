import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows18 : List (ℕ × ℕ) := [(2288, 576), (2289, 577), (2291, 578), (2290, 579), (2188, 580), (2189, 581), (2187, 582), (281, 583), (2801, 584), (2802, 585), (2804, 586), (2803, 587), (2703, 588), (2704, 589), (980, 590), (2702, 591), (2296, 592), (2297, 593), (403, 594), (2298, 595), (2196, 596), (2197, 597), (2195, 598), (2194, 599), (2793, 600), (2794, 601), (2796, 602), (2795, 603), (2696, 604), (2697, 605), (2695, 606), (2694, 607)]

def planes18 : Planes := [0x0, 0xc3c33c033c3cf3c30c3cc33c3c03c33ccff3c33cc0fcc33cc3c3033f3c3cf3cf3c3c3c033c3c0c3c0c3c3cc3c3fcc33ccf0cc33cc0fc3cc3c3c303c0c3c3f3cff3cfc33c03c0c33cc3c33f033c3c30f3c3c33c033c3cf33c0c3cc33c3cfcc33c0c30c33c03c03cc3c3c3c0fcc3c330f33c3c3c033c3c0c3c0c3c3cc3c3fcc33c, 0x3cc814ecf03be82b14d0ff37d42f3037e7dcff0717e3c0cf0fc7e8ec03c714ec0f017d83003db28d824cc30d728f3fc1718cff0e7e8ff30f0031727fc001827182703c3e8d8f03fc330d814f30fd8eb0c3febd433f3d424db280cfce824fc0f7d81fcc37e4ecc03c3cf717e3033b182cffc7d42ccf34eb2b241cfc0bdb2fc0f, 0xe32fc2731cec3ff3c28e0b04bd73f4f7c203f80bcf0dc7f7231f0ebe2cd3f00da857fccb9ba4c8e7341029da3fe7d5d5d71f1519340fd516a7981b34579413c71338ab94f313585be916d318dae9d00326d6e8cf1ada3c10c818ab58eb1057a7fcbc2c100efe2fe3fb34300dc8f77381f80b4273f7fb8cc3c08e1c2c3dc31f10, 0x5ba4125244a81e1e4b881a1245c8ed1e8688eed28784d9167b942fa04754de12d37712193cd415f1b484fad47ba7d1de5057c7038f47f73a4357fde92c6c022602e17893e2cd1bd7e3c5ab57c213a84b00dc6c8717d44b8415162c7306d27b27d2a247542f1f77772216b784ee25b7081a1607c8ee16477b2112bba82f2d47b4, 0x7ac2c5000a81010430c06014540e0018288c0d0838cd114731422a14754f201f374575d30f45575e516fbdc51f5d1dcf201c700a2eef73ef310bba800fc46ae46a80490a6881410e304a601c200a51500dc42d513dc51165594207047547324f2a1475422fe7777f314b38cc0f5b388fa014740e2fe477ff110bba801fd03bc, 0xfc53ffafff57efefbcf3fdffbabf1fff7d773f2f7c732eeb8cebdd5fb8ab0dff0c8ba8a2cf0baa8a0aeb0423ae0a2e230dff38ff5d1108c10cef4457ff03fd51fd57ff6f5d77efef1cfb5dff3dff5fffff23bf2aec23aeebaaebdf8fb8ab8cdb0d5fb8abdd0188880ceb4c733f0a4c7705ffb8bf1d01b8800eef4457fe02fc43, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok18 : (pairChunk input.layout bank rows18 == planes18) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
