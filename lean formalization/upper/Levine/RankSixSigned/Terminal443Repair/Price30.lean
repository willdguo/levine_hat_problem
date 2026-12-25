import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows30 : List (ℕ × ℕ) := [(2370, 960), (487, 961), (2372, 962), (2371, 963), (2476, 964), (589, 965), (2475, 966), (2474, 967), (2515, 968), (2516, 969), (2518, 970), (2517, 971), (2619, 972), (2620, 973), (2618, 974), (2617, 975), (2377, 976), (2378, 977), (2380, 978), (2379, 979), (2468, 980), (2469, 981), (2467, 982), (2466, 983), (2522, 984), (798, 985), (2524, 986), (2523, 987), (2611, 988), (2612, 989), (2610, 990), (2609, 991)]

def planes30 : Planes := [0x0, 0x369cb68b6336e9845cce6c39fc3ec66c9281c99c9dde63c99339c523c6933583c963b68b633646db5cce93c65361c66ccd2ec99c9dde9c3693399a8c396c3583d3cfc99cdcca63c99339846dc6937497369c34a3633631acdee66c392416c66c293ac99cdcca9c3693397e98396c7497c96334a36336c456dee693c6d1ecc66c, 0x2dac09fe937be50044babbad44dac3b6ad703f4155d442aaa934edf7e7e67d77b490cac239712ac2787978348e02c6e3866835eb96e881ccfc31914d81da41b49244973c9b44e5777b36cc61c5e113ac9dbd88d883658cdebd99551838d628f323e73d9c5878834b2b632f6206872f6f5e244be423cf24ea815acc2485587da3, 0xdca0523f50d64d9fe9babe92ecef266140a66a904a7dd29a83cc0f003faeca0503a65ac3727670c922ce8807f53944432145ca303b6f1ac14b5460641a6f0f798276299120d616d7ad39c55736fd0c692a0c5fb333cbff1d25b6652d5ae5356a8c40c77700ed4fbba82883e5a603d3b5f95210078a78bef24a081f611f5a306f, 0xdb7152b7722645373c64bbc09d810600bf1f9b5b1f47b6f40b0ddb8b2faa7e2e277c07d407f677865e744f488bb009564a52eb2e0002f14e12022bc208122e86a690009021150c777ce68100d583440880028e682c448b6172baaeb677ff4b5474cb5d1774c907438ca3175fda814d1512407b291012d57c120834f10d021ea1, 0xd12053375c264137fd2ebb00ddaf022080018b50204482f48b0c8b000fae0a24037e6f9e53761fce5a7e6849db30684106d2cb7e1682db4e169204411e920a01880101100e040077fd2e8180d5af002880018f7000448b75ffbeaf345ffb0b74004a6d5e50486f4a882a2049da00680316d25b7f1692df7e169a10701b921a20, 0x2edfacc8afd9bec802d144ff2250fddf7fff74afffbb7d0b74f374fff051f5dbfc81b021ac89a031a581b7b724cfb7bffdad3481edfd24b1ededffbfe5edf5ff7ffffeeffffbff8802d17eff2a50ffd77fff708fffbb748a004150cba000f48bffb5b2a1afb7b0b577d5ffb725ffb7ffedada480eded2081ede5ef8fe4ede5df, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok30 : (pairChunk input.layout bank rows30 == planes30) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
