import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows18 : List (ℕ × ℕ) := [(2288, 576), (2289, 577), (2291, 578), (2290, 579), (2393, 580), (2394, 581), (2392, 582), (2391, 583), (2595, 584), (2596, 585), (875, 586), (2597, 587), (2703, 588), (2704, 589), (980, 590), (2702, 591), (2296, 592), (2297, 593), (403, 594), (2298, 595), (2386, 596), (2387, 597), (505, 598), (2385, 599), (2602, 600), (2603, 601), (2605, 602), (2604, 603), (2696, 604), (2697, 605), (2695, 606), (2694, 607)]

def planes18 : Planes := [0x0, 0xe11eb48be11e1dd21dd278874b748778cf0c4bb41ddeb44bd22d9aa6d22db78b1ee1b48be11ee22d1dd28778b48b877856954bb41dde4bb4d22d033f2dd2b78b48744bb4dee2b44bd22d1dded22d74b7e11eb48be11e955a1dd27887c3fc8778b78b4bb4dee24bb4d22de2212dd274b71ee1b48be11ef33c1dd28778a59a8778, 0x98b6625a68452ee069a804bc6e667f34474892da33fea21aa485ced9644ac4ffd302a166c2ef9668556bd69180482a61b6c71a52f0c22562b5942ede8554f83c29d1b007b65a084f5b85f0c2a879691a97ba80485879a21412239e2a8474ade5c4ff1aad7566e9510ed048462f0155d9459743747a5bede22ee0d59e8da4e9a1, 0x788111398256b4778100d1aed6d1b84baa9d68ab00fd6d06437e67a6a69273bb021d5fe17874d741667c42b49125fc41af514d8922d33ef307cb6a7a5cc10ccf415a488072f6d25d0a908879307d4ee36d9b3b8fb34319b5203c20305dd1276826eeca5003d1b1954584eadefe11a91d9aea303f3be44544e12237ce27268679, 0x1a615a9d30986d1d31f0bbe6764bb40895b752e13ff376942e11740b29c2473023d20fd004fcfa5012da8ac4e54669d4a2cc2a96e202b4b87f844f60cfcc0f300a244304023d6b153a70e2a2126326aac2a44744ee5247833c00669a5a9542f652655095566986914707f7d3dec33d1dd0cc3003b384df1e3d0c7045c60826a3, 0x3620531d3c1075953d30b7ae5851b008a2a142e033f07714223022aa01d003b803dc659600fcd052575cc2c7c544e8c3a2cc40d4a68ab0b877046261cfccaaa9262143043e3073953630a6aa1c7122aae2a14744f3505615303022ba71c703fc02ec60d602e880924704e2c1cec0a88bd0cc5a55b78cd11c75847844c70ca2a8, 0xcddface2cfef8aeacecf4c51afae4ff75d5fbd1fcc0f88ebddcfdd55fe2ffc47fc23ba2bff032fafa8a33d3b3abb173f5d33bf2b5d754f4788fb9d9f30335557dddfbcfbcdcf8ceacdcf5d55ef8edd551d5fb8bb0cafa8eacfcfdd45ae2afc03fd13bf2bfd177f6fb8fb1d3f313f57772f33afaa4c732ee38afb8fbb38f35d57, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok18 : (pairChunk input.layout bank rows18 == planes18) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
