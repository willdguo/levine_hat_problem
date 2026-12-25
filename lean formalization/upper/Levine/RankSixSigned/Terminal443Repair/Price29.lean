import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows29 : List (ℕ × ℕ) := [(2359, 928), (2360, 929), (482, 930), (2361, 931), (2494, 932), (2495, 933), (2493, 934), (2492, 935), (2496, 936), (2497, 937), (2499, 938), (2498, 939), (2630, 940), (2631, 941), (2629, 942), (2628, 943), (2366, 944), (2367, 945), (2369, 946), (2368, 947), (2487, 948), (2488, 949), (2486, 950), (2485, 951), (2504, 952), (2505, 953), (792, 954), (2506, 955), (2622, 956), (2623, 957), (898, 958), (2621, 959)]

def planes29 : Planes := [0x0, 0xff0bc2bc33c711c3ff83cc30d300ff08e38c33c3dd4f00ff00fb00c3cc3fc1ff00fbc2bc33c8ee33ff8c33cf2cf0ff071c7c33c3dd40ff0f00f4ff3c33cfc1fcf2cc33c7cc0f00ff00ff1183cc3bd0b0ff03e03c33cf334bdd03cc38f180ff0fc1fc33c7cc00ff0f00fc22bc33cbd0bf00f3e03c33c3ff8bdd0c33c43d40ff0, 0xd526e1ce8a452cceae526504cc023196c47c51a2777cab648c69c34fa6208545161a88588a45f888383b950b6468ce6910e151a21eea6858739629e6a9d0132ceff39ae319e68c69549bdee26d6163163196686859c707c03667b6868b482ad985459ae37070839967a88664ae5df57fc19901fe59c7ae52a00e75ba6ed6e615, 0x18e37bb94b4855ed2a365ed0f5811cc9c54182e7016b48326796c074250e7b938f07581b11487a134b080182beff1ec9ab7782bde167fb4f823381407ae1246f0750a40e91403d692fc021679dcf4469e393b6ff7a75bfff4d64e9065b1ba4f648a0010e437b5735c0764f841f890bbd100c39817ad0e6fa2a12f23e065e09c1, 0xfaed33a35ba267b7d730da5e9e2d1e80d3557aa51d5fbf826f0fb6c50e744f906b94455627c4370e1fa00e04ca3449544208e32e4802d9861a5a229c00d02d9ae24a481201af2733dd0684cede6d0600a8c206f84742a857326acb4275654b647c83194736c14f0d84b11f17ba43171512405a2d1292df34325a50e306c62603, 0xd8ecfbff57227337df3eda5edf2f1a00e043cae4117abb324f0e82440f7e0b100b146d5e03445f0e1b302001ca7468430680c32e0482d90e16920c0104500209c049c85e1d2233b3dd0e804edf6f0280c8c1cebc5372bb675f6ecb465e7f0b740800294e02406f0c803020018a40200316805b2f1612df3e36925c2202560000, 0x27130400acdd8cc820c125a120d0e5ff3fbf351bee8544cdb0f17dbbf081f4eff4ebb2a1fcbba0f1e4cfffff358bb7bffdff3cd1fffd26f1ededffffffaffff73fb737a1eeddcccc22f17fb12090fdff373f3103ac8d4488a09134b9a080f48bf7fff6b1fdbfb0f37fcfffff75bfffffedffa4d0eded20c1cdedafddfda9ffff, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok29 : (pairChunk input.layout bank rows29 == planes29) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
