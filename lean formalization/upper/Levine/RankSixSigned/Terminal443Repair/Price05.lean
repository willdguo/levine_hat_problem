import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows05 : List (ℕ × ℕ) := [(2078, 160), (2079, 161), (2081, 162), (2080, 163), (2214, 164), (2215, 165), (2213, 166), (2212, 167), (1116, 168), (2775, 169), (2777, 170), (2776, 171), (2912, 172), (2913, 173), (2911, 174), (2910, 175), (41, 176), (2085, 177), (2087, 178), (2086, 179), (286, 180), (2207, 181), (2206, 182), (2205, 183), (2782, 184), (2783, 185), (2785, 186), (2784, 187), (2904, 188), (2905, 189), (2903, 190), (2902, 191)]

def planes05 : Planes := [0x0, 0x4e4eddddbebe04041414272732322828858582821e1e8d8debebb9b91b1bddddb1b1ddddbebe9b9b1414d8d8adad28287c7c82821e1e7272ebeb4040e4e4dddd9d9d828214148d8debeba1a11b1bd7d74e4e7d7dbebeececb4b42727dada2828f2f2828214147272ebebcecee4e4d7d7b1b17d7dbebe1a1ab4b4d8d82c2c2828, 0x2c2cf6f673734040f2f2e5e5d6d6b2b2dd22494931cebcbca6a6807fbcbcc03fcecea35c6f6fa75858a76e6e27d8313164647171646404046767010192926a6acccce2e24c4cbfbf7676e5e529292c2ce3e33dc2a9a92dd2708f4646ad52b3b3827dcece19e691913535877891918679686868689d9df4f4dadaa4a442427171, 0x1f2c04fb251668974db2529ece3121ed9ebcf5c665ab25167340b3cc0734320d47747ad9013266c10058ead9c4e3e2d1b24dd1e28a75b6858e42d7287db110ef45ba834fe916579b586b28d798ab5aa5f7c4caf72615eec30a7adeed4ce10b383944487b47a14073dbe811696251522bd21e22dd2ee28d727b84122129d60a39, 0xf4e708f359782cbbe5a8800cc30d4488b3936e931f958f620101a615447402f016ea200244ba765059a622009d6630122496d6f45ed4d9d85cd03c14165a3fd0f84242c25d4b7733d3f0e4ccb695560ce3d057a02604f6253a3adb363f333ac662d9201356096251ea357b13ab45220b4c404f6d5292e36e048035270ed82725, 0xf4e4ccf371706c33c6b0808cc03120a8b281ee823380af220000e28c003066a812fa051640fa415458322705cc62250532ded2f25a9cd8d85e5232015e5a3ac9f0c1c2c271407733d0f0a04cb0b132ace2c1cea22200ee23093a8aae08376eaa36d8051652c84554fa303605ea40271d5a5a4a7b5adac87a5e123222465a2a28, 0xb1b330c8e8f93cc3b4f7f733fcedf574d7f117dcc7f50ddffff5d73ffcfdd57ed05ffedbf05bfafa7cdddff339ddfffcd212d0da5232727a1adcdffa1a5c5370f3f3d3d8ebf88cc2f0f5f334f4ecd531d3f315dddff11dcf7c57551f7ccd555cd27ffedad37bfaf05cfcdff15bfddf7a5a5b584a5253785a1edcdddb1a5d5d7, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok05 : (pairChunk input.layout bank rows05 == planes05) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
