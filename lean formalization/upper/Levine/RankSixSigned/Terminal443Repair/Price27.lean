import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows27 : List (ℕ × ℕ) := [(2346, 864), (2347, 865), (2348, 866), (461, 867), (2452, 868), (2453, 869), (2451, 870), (559, 871), (2539, 872), (822, 873), (823, 874), (2540, 875), (2644, 876), (912, 877), (911, 878), (2643, 879), (2353, 880), (466, 881), (2355, 882), (2354, 883), (2446, 884), (556, 885), (2445, 886), (2444, 887), (2544, 888), (2545, 889), (2546, 890), (826, 891), (2637, 892), (2638, 893), (2636, 894), (907, 895)]

def planes27 : Planes := [0x0, 0x1018d8d01012dd28c7300ff2c2c00ff887701018d8d010100ff898900ff8c730000ec1300004cb3e41b080844bb0808e9160000ec1300000808e11e0808e41bc13e0000c43b00002020e11e2020e41b0000c43b0000649be41b202044bb2020887740bf8d8d40bf0000c8c80000cd3240bf8d8d40bf2dd2cd3200006d6d0000, 0xc43b1fe0649b65b7bfcced12656548482ca4c13e7676c43b48482dd2ed1273ff847b362524246cdf9e7acd326420686804ed81815fb3847b68680c12cd325249655b48b73b00eded897665848c8c3edaededf73348b72d49574c8c8c0db62cd345cd49f61ae5ecac817e0505847b5f92ecacd6d649f60cde3604847b4cb324db, 0xa59e647b7ae1a133aded6c8168976c9328209765857a699ec90589a4c91721deed962524cdcdc8a4cc486da009b2b2b248b720eceda121961724e805c8364049c1dbc9b221dec9fa972d610069a5855e6c6ce5de6c24684c2cdba5a581337aa9e817176d0812e965209248b72196eda04cf3cc33b2fb41932525ed96c884cd16, 0x52843a0dd79a3e1f24a8530c1eba530c5e9a721ed39a1a847289162c729bc12c1332a569132037b3da6d7afb5edf37fb5e251320047b1332927e37ec5a6c3ffa16c03a8c899b3ac43aa95f0d52299b0d1bd7240d1b9f5645729a1a2956a89f2d1632b3a0566d5ba032ec7ffb32ec25a45a25fbfb16257f2184b732ec166d32ec, 0x3b8437053b80371765ad338c3fbf338c32813b04bb813384338d73ac339f6dac13de054d13cc5fdfde4c7ac95ede32c95acc13cc00c813de124d32cd5a4d32c93bc033846d8033c473ad338c33adf38c33c42d0533847745379f73ad17bf73ad12de13cc12cc5bcc32cd7ac932cd20925accdfdf12cc5fdf040432cd5e4c32cd, 0xcc7bc8facc7fc8e8da52cc73c040cc73cd7fccfb4c7fcc7bcc72cc53cc60de53ec21fab2ec33a02021b38537a121cd37a533ec33ff37ec21edb3cd33a5b3cd37cc3fcc7bde7fcc3bcc52cc73cc524c73cc3bdafacc7b88bac860cc52e840cc52ed21ec33ed33a433cd338537cd33df7ea5332020ed33a020fbfbcd33a1b3cd33, 0x100000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok27 : (pairChunk input.layout bank rows27 == planes27) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
