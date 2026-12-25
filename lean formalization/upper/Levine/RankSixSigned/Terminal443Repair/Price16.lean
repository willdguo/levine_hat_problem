import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows16 : List (ℕ × ℕ) := [(2273, 512), (2274, 513), (2276, 514), (2275, 515), (2408, 516), (2409, 517), (2407, 518), (2406, 519), (2580, 520), (870, 521), (2582, 522), (2581, 523), (2718, 524), (986, 525), (2717, 526), (2716, 527), (2281, 528), (2282, 529), (2284, 530), (2283, 531), (2401, 532), (2402, 533), (2400, 534), (2399, 535), (2587, 536), (2588, 537), (2590, 538), (2589, 539), (2711, 540), (2712, 541), (2710, 542), (2709, 543)]

def planes16 : Planes := [0x0, 0x212eaaaaf0f0fc0c887803fcb8b8b4442d2d0000ed1dd1218887a5aac03ffc030c0ce11eddd2d1deaa5a4748fcfcf0f055aae1110c0330300000b4bb48b8748b44bb8887848bc03f0000cc3cd121959503fcc33cb444959ae1ee212ed12ef0f03c3c0000659548b8e111dd2d30301d1d47488888f0f0b848c3cc0c0c956addd2, 0x10e1c33cb478aa954b3b1eedbb8ba12ddfdc88481fff7798b870f900111e9a66788732239958e2d39636778f9959eeddff59f1d199954788d1e1f80f611e740fb70f22e5f40022d27b4b99552dc2708f2d219aa9f78bb386323c4abbe20c8b48969a22e27aea3b446b44f0dc7444fff02dd54bb4d1edbbc4a6a54b4be94ccffe, 0x2d3e6599bcf84ba116e6e302222d4ef11d12c3bcccfc44003cbb32300032a800087c1e216527f3e37d32cf44ff7ff0de65612cc3c3f4b400f3dc22d19032dd699e651eebe9dd1d0e8c7c3f47101e9926c2ce3e234388737dcf0cc7741eddb8079f94e11e83c38c8b63873f30888be1dec21eae25dec1a6ed4f72c734a7d9212c, 0x86b486e2c7806d281c0f2d1d44b6f00d3002ed12e21d12a9b887fc3c7bb9cc74d6e1100d5b5a212eff0178474b34bb671c279484996243b8d111d1300c3e789c05a4cd10d3f02d23b407651d44b5b45e7847799bbb3c03fcd12199692fde99211424a4860ccf7877c9911d221ee1ef323c13b442cd2343fd6599b4b4095d7988, 0xa29ec7fff8f03575103fabb75ae5f0fdaaabdffee2fc57fdb8bfaa9651ed88fcdffd7557fbfaf1f0aa95bf44bf745ae1ff2fd5d53faaf3b8a695f330ff3edaa9a28ecffffcf07577b03fabb75ae5b0feeaee4ffff3fc56a9d13d8bd7558999fd9fbcc5d4aa6af8f0be15ff21fee04aa4ff1fd5557babf3fd3295f734fe5ddba9, 0x5d4138000f0f8a8aefc05440af0a0f02555530011d03a80247405541ae0277032002aaaa04050e0f00ea00bb008b051f00d02a2a44550c4708ea0ccf00c105575d5130000f0f8a884fc05440af0a4f011511b0000c03a8022ec27400aa22660260433a2b5515070f00ea00df011f155e00e02aaa04540c0288ea08cb00a20457, 0x100000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok16 : (pairChunk input.layout bank rows16 == planes16) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
