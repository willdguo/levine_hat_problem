import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows04 : List (ℕ × ℕ) := [(2074, 128), (2075, 129), (2077, 130), (2076, 131), (2210, 132), (2211, 133), (2209, 134), (2208, 135), (2778, 136), (2779, 137), (2781, 138), (2780, 139), (2916, 140), (2917, 141), (2915, 142), (2914, 143), (40, 144), (2082, 145), (2084, 146), (2083, 147), (285, 148), (2204, 149), (2203, 150), (2202, 151), (2786, 152), (2787, 153), (2789, 154), (2788, 155), (2908, 156), (2909, 157), (2907, 158), (2906, 159)]

def planes04 : Planes := [0x0, 0x55aa738c00002c2c08082e2ea8a88484946bf0f0c43b00ffd1d1b54a2121e5e5b8b8f10eed1251aee31caaaabcbc0000d52ab84785854848f0f09d9d0000cdcdfdfdd1d1adad2121f0f0dcdc00ff8c732e2e1a1a848445ba619e55aac13e0000bcbcf0f0ec130000b847f40b4848a45baaaa9898000038388a8ab8b8d52aed12, 0xc595ed25c5cf20dd3d32ad5d3d300ffca5ec0c07fbb6a6ad0d094de05fadb245d5db3bd485ab31d5bb85353b84706f9c217e0a7c8370a0a906f9d9d659a2d2ddbdb8a7524245fa0f3f3a45b59a6a12d708fde21ffff9bde3aa43f95ba84cacafb04a35cbba85656ba02ec18505016b2609f5a5a906fdadab24d0707b892b75a, 0xfd06d467a8a8de1fe7d4db0e12215ea1f142dada840ca0a00505f670858018f00000eed14557bb7b850a0e0e3347a55c20d345bd2226e0e09a0a4675a5c08cbfc6f52ba1182b015ef8f88fe7a5fc2192af20c7d57a7a36fbaee68a0a7e49e5e57eb6fd5e7bb7090947ff1e36adad596e3fa0deedfa952e1da7261a1a0a3b401a, 0x2ae47754da162816b9a944730928e08d61d091a29a6d1e2d7db12c64d21b70941e2decfdab8a5d2286437db116ae87136d4d98146d9632fe84276062b1589898242610d61606e5d78d410cb328e58dac7db1a56bd21e3a3e649314279b9aa4972ca8ddb0dd59dd11b4874db216251302612db190b1873e2f90ef68a498abd80e, 0xdfe4bb77f0f4ec377db1ffff8291a02dd3c17fa2b2ecae8ffdb19fec80bb642c1af7c9ebfbdad836ce797afafe22a2057b97d8ef7bdefafade7d72beff5aba89d7e4fff738e4e5f77df1bf7fa255e12cdfa06b23f2feae9decb3bfaf88bbf02f3a76d8eaebd8d814fefd7afbfe2036147bf7d8ebebdff63bde7d7afed639fa0b, 0x1b00880f0b13c8024e00007f4e5f520c3f005d4d135150024e40137f44df53e5003704042527cd3184850501dd5dff842027008421050521808d0100a54577081b0008cf1b1a08020e40005f0a5e53005f10dc0d015140134c405077445f50c5012705042727ef0100850501dfcdfe84002704042001c42180850121c405f5, 0x100000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok04 : (pairChunk input.layout bank rows04 == planes04) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
