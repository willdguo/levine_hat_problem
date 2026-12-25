import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows30 : List (ℕ × ℕ) := [(2370, 960), (487, 961), (2372, 962), (2371, 963), (2218, 964), (2219, 965), (2217, 966), (2216, 967), (2771, 968), (2772, 969), (2774, 970), (2773, 971), (2619, 972), (2620, 973), (2618, 974), (2617, 975), (2377, 976), (2378, 977), (2380, 978), (2379, 979), (2226, 980), (2227, 981), (2225, 982), (2224, 983), (2763, 984), (2764, 985), (2766, 986), (2765, 987), (2611, 988), (2612, 989), (2610, 990), (2609, 991)]

def planes30 : Planes := [0x0, 0xcc33bc2bff004cdbcf080ff0c007c33cc128c33c01e80ff000ff0fec33cc30d333ccbc2bff0073e4cf08f00fff38c33c0ee7c33c01e8f00f00ffc023cc3330d3b00cc33c40fc0ff000ff7ec833cc71c7cc333e03ff00cdf04d200ff0412cc33c43ffc33c40fcf00f00ff8d3bcc3371c733cc3e03ff00310c4d20f00fbdd0c33c, 0x26e664e426d51404d84b61c624b05e35d53ca85bd5fc97a87663d4fd8aac1812251a314e1ae94eb6721ea1f9721e5d367da2a45780565898b5a0b2a779a0b247f881a3da874e9c29ae917f829d917289c554ed42399b108e30ae45b63cae7a45d2e493ead2e46f256d52972752a1d8dc056bb8e805a7b5e89afb464a1514ba85, 0x4e142945bec63559620e64318579b5034a95fa3046592e53aa808d92e2cfba8f29f0924f30d22c0bb3bceb62b0bf7797f9929b04ba0d337c2baa7196935ab23539a465a7fd197689c928bfa3d7277061a9e24c5751aa53e40f986fd1cf58565ff7b64911c786e6d71ea970b30fcbf89f5a9ca35555db9669e006349916d17fdc, 0x3a8a75524686ad86c2827b1a4470e7162694eb7eee10efbe1a940202d65437025f71d7977d424bd7be02fff08e315b941b69c2b96ad741b22b5b72f938c800484cdd7d174449acd180e52b4f542168018bd6a219d752beba17886d57dbc470d7762065d0451343d74d1614b07e251c9c1934e2e82f04c5f3eb0c76a03c1d4d94, 0xa0e4d4ec2c6cdceca0e4809c070c0010214cb7ec250cffe1a142001d25410015170d35751424b57ef3efb70df3f5b1414258630060207323b3a36301b0a4680080c4d0ec048ccc8882c0819d02047178b56cf5fd352dffe1f1c4d54db54505458214150690243575d3e10305f2f181c1431a67003028373fb3e32301f1f0b14, 0xf5f1b2b13d39323135f1b7f73f8f3ffffdeb34813daf3001e5ebffff2dabefffae8f2ca8aebdb4a800c1048f20c0a4ebefdf7dcffdfdfccdc4c5cdcfe4f5fdfff7f3b2f13fb7333777d3f7f72fdfbfff74a930a02cad2001e0e3b2ab24abafabafdfbeafbefdbca8a2c1efcfa0d0e7e3efcf5d8ffcfd7c8c04c1cdcfe0e0f4eb, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok30 : (pairChunk input.layout bank rows30 == planes30) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
