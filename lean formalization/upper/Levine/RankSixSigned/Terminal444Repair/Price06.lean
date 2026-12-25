import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows06 : List (ℕ × ℕ) := [(2088, 192), (2089, 193), (2091, 194), (2090, 195), (2386, 196), (2387, 197), (505, 198), (2385, 199), (2602, 200), (2603, 201), (2605, 202), (2604, 203), (2900, 204), (2901, 205), (2899, 206), (1374, 207), (2096, 208), (2097, 209), (2099, 210), (2098, 211), (2393, 212), (2394, 213), (2392, 214), (2391, 215), (2595, 216), (2596, 217), (875, 218), (2597, 219), (2894, 220), (2895, 221), (2893, 222), (2892, 223)]

def planes06 : Planes := [0x0, 0x77777d7d88881b1b4444eeeeddddeeee3333222228282222bbbbffff44441b1b88887d7d8888e4e4444411112222eeeeaaaa22222828ddddbbbb6666bbbb1b1b1b1b222222222222bbbbd7d7444411117777dddd8888aaaae4e4eeee6c6ceeeee4e422222222ddddbbbb2828bbbb11118888dddd8888cccce4e411110a0aeeee, 0x969619e6ebeb7788e41b333311eec3c34eb1d2d219e6e4e4b4b4d728e4e4a55ab4b4dada41413636d8d8888896969696bebe5a5adada0a0aa5a5afaf6c6c999999991b1b5050e1e1c6c6949487878d8da5a5d2d2ffff141436369c9c3434a5a5d827b1b1936c6969939319e66969b14e1e1e11eedddd1be40af5bebe7d82e1e1, 0x536f57412c10ff87779cfac63927a995eb55d5e92ac3af93370b7f582d11cc9929e59999fe321515a0a0c9fab7b7ac9f1f1f784bc9c9556672be82829e52afaffafafa36c3c38945d5e67e7e46752d2daf9c19192714a4a4404062ae0606d71b50787844b3d0a39fdae68069211dd293f1cd938daf93b1a5999c7c407507320e, 0x2ac60f1008d8eb94821abb80c4223d1626cc9bb07a422d3e76820a02e60a0f144377d2dd6c9c545ba050bab49f6fe5ca45b56b6767975f722797646b38440f004e4169510609bfc7cee37383dfe1fd0da08cb141be920efe050a3945c7c82fd71b347a82135f7393b39472e23a257a8a87b4ce22ebc4d7338d863afa7a074e82, 0xace6c5008d8c890ce1afac1cc22a88122ccd0f03ecaa8ba76027241ee0aaa892622da1b70105493a536beba9033a08a22a16a6273d05f7222b222ea18504b880ac8485002c888c0cee272c1cee0a89ba08cd251ba9a89ba44827044ce0aaa8a36217a022f507313b6b236ea3431368aa2a1ce22fbd0df3388b23afa58130a8a, 0xf531b3aff727376f31e5053f33dd577fdd332f0fc535574589fd8dbf11f55577dddd25e48fefabec5fcd45456fcc5f75dd5f959d8c2fa08ddd4ddd15e7aff477f537b7affd37773f311d8d3f311f57775f732fae45657745bbfd8fbb31f55575cddf85fdccaf8cec4d4dcd15cfcecd755d5f31dd042f20cc774dc505a7ecf575, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok06 : (pairChunk input.layout bank rows06 == planes06) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
