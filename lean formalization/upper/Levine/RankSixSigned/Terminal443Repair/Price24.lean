import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows24 : List (ℕ × ℕ) := [(451, 768), (2330, 769), (2332, 770), (2331, 771), (565, 772), (2461, 773), (2460, 774), (2459, 775), (2529, 776), (2530, 777), (816, 778), (2531, 779), (2660, 780), (2661, 781), (922, 782), (2659, 783), (2337, 784), (455, 785), (456, 786), (2338, 787), (2455, 788), (563, 789), (562, 790), (2454, 791), (819, 792), (2536, 793), (2538, 794), (2537, 795), (917, 796), (2654, 797), (2653, 798), (2652, 799)]

def planes24 : Planes := [0x0, 0x40bfe41b40bfa55aa5a50101e4e40101696940bfe41b40bf010128d70101a5a50808a5a508088d8d8d8d2020a5a5202041be0808a5a508082020699620208d8d41be2020a5a520200808699608088d8d2020a5a520208d8d8d8d0808a5a5080869690101e41b0101404028284040a55a0101e41b0101a55aa55a4040e41b4040, 0xc585765e61ed45d35e92857a2c1fac60646461ded3c8c58560604d9a857a3737e5e53e0d60ac0dc15764c53a4c80a4682465609f9b9be5e568686d04c53a3ec14df309091616a45b29d62cbaacac9b64a45b7fb3c50964573ef2acac0d3e29e54cb349b6766dacac09f624dbadadd376acac1fc885b66d0476e0adad456d09c5, 0x85f6250d12618197ec936c2569856d2d68a4de73a19a49f688bbc896c9b32516e5d64c7ee497e8e4a4484cba2192932409c52884c8fb29d67eb2a005e92c6469e997e1d20536c992de3b68366897a1f66c04ed924c4448a425e5a49781b31229a1217efb0dc8c837418441a9619ec87a6da1854d936d01134c7bad9ee82c8db6, 0x52ac1acdd73a1f0d6408525257c052521fa81b28f7de1aac72411e447341c41a5b7ac43b5a3a777f9a2d1ba13fad573b1ee9523a2929537a9b2856be1a2473ba762c1a088d731a08724176d352c59edb3b1b0c611b1b1ea9734c1ac57644be533f0cf2be1a2d72ba1aac77333aa4403e522df3bb3ead56bbada97aa41e215aac, 0x52fe5e5f527a5f5f4c1b5a5a5fdf5a5a7ae95a7af2db5afe5a5b1ade5b5b001a5b5a6c9b5a1a5f5fde805a057f0052851ac85a1a0c0c5b5a5a8572015a81720572fe5a5a00725a5a5a5b7ada5adf9ada7a5a4c735a5a5eff5f5f1adf5f5f1a5b3b085a1a1a085a1a5a0172057a0145845a08df1b1a085f1b4c847a015e805a01, 0xad01a1a0ad85a0a0b3e4a5a5a020a5a58517a5850d25a501a5a4e521a4a4ffe5a4a5b3e4a5e5a0a021ffa5ff80ffadffe537a5e5f7f7a4a5a5ff8dffa5ff8dff8d01a5a5ff8da5a5a5a48525a520652585a5b38ca5a5a100a0a0e520a0a0e5a4c4f7a5e5e5f7a5e5a5ff8dff85ffbffea5f720e4e5f7a0e4b3ff85ffa1ffa5ff, 0x100000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok24 : (pairChunk input.layout bank rows24 == planes24) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
