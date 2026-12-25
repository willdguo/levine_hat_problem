import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows21 : List (ℕ × ℕ) := [(2305, 672), (2306, 673), (2308, 674), (2307, 675), (2438, 676), (2439, 677), (2437, 678), (2436, 679), (2551, 680), (2552, 681), (2554, 682), (2553, 683), (2684, 684), (2685, 685), (2683, 686), (2682, 687), (2313, 688), (2314, 689), (2316, 690), (2315, 691), (2431, 692), (2432, 693), (2430, 694), (2429, 695), (2558, 696), (2559, 697), (843, 698), (2560, 699), (2678, 700), (2679, 701), (957, 702), (2677, 703)]

def planes21 : Planes := [0x0, 0xc0c048950303aadd48c0c095aa880356aa11c095ed030356c0c0aa440303ed56aa00e2956ac003de4b960303691e00006a840303ed560000aa00c3876ac0879648596ac0cf8baa0000002299030366880000a9de03034895c31e6ac0e196aa00e15a0303658bc0c00356e10fc09565de0356a98bc0958800a9de03038855c0c0, 0x957bb0e9d2690c1d1aa9fcada61db8fdcf121e7cb53ffc75b76a650395e21f3effeed27cfb3fcf8a702856b88ddfd16a268074a91c3d5522defca5d6bfb75e28ea9dbfb796e1ddff95e2e24874a91db71ea5312359b74f1633b6f430ec41f3e2200996e1dc74b76afc758a0cdebc7620b7f298213362a6953220de650c959a74, 0x4008c34a6481d2e135b6c31b73e26600de20680c6cdd0c95cb4f94f04c95f3e3039a3e21e6c0d2e0804802881020a6409573480d3021cf566b0f17270f160e1dd5f3c0d93a3d650380591d2644018440a7ca1c3c0783b36322142d0f10210c95dce5429887c30480009955e2a783593f6d0e69c20f9691a2defc6489f36285c3, 0xffe656b05a3d10a83fae56f05a3c30a9d33ff86513aa5937d270b06933a2552255323e2c30a9b9ff56b03ea5d269d97f73aa513296e0f0e03ba6193b99f631aaff6656301c3d31aabfe696e15a3d70a9d6f0dd6630a15ab45624fd663323593756203ea570a9d9ff56303cb470e95d3f3ea45c3099f6b0a11fa655329977b0e1, 0xd2e1d0f05020102012a1d0f050213020d021f86411aa1937d061b06011a2112211321020f0e0d2e1103010a0d060d2613322512290e0d2e13b26112299f612a9d2e1d0f01020312292e190e050203020d4e1dd6611a31b375425fd6611231937102010a0f0e0d2e1103012a1f0e052213f265d2299f692a01f265522997792e0, 0x2f1f2f0fafdfefdfef5f2f0fafdfcfdf2fdf079bee55e6c82f9f4f9fee5deeddeecdefdf0f1f2f1fefcfef5f2f9f2f9fccddaedd6f1f2f1fc4d9eedd6609ef572f1f2f0fefdfcedd6f1f6f1fafdfcfdf2b1f2299ee5ce4c8abdb0299eedce6c8efdfef5f0f1f2f1fefcfef5f0f1fafdfc0d9a2dd66096f5fe0d9aadd66886f1f, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok21 : (pairChunk input.layout bank rows21 == planes21) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
