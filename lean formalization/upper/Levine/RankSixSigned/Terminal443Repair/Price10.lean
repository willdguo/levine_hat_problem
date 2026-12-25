import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows10 : List (ℕ × ℕ) := [(73, 320), (2119, 321), (2121, 322), (2120, 323), (2226, 324), (2227, 325), (2225, 326), (2224, 327), (2763, 328), (2764, 329), (2766, 330), (2765, 331), (2872, 332), (2873, 333), (2871, 334), (2870, 335), (2125, 336), (2126, 337), (2128, 338), (2127, 339), (2218, 340), (2219, 341), (2217, 342), (2216, 343), (2771, 344), (2772, 345), (2774, 346), (2773, 347), (1333, 348), (2865, 349), (2864, 350), (2863, 351)]

def planes10 : Planes := [0x0, 0x5a5a55dd9696b89a961e999984a6aaaa6644aaaa3c1e9999696978f0a5a5dd55a5a555dd969687a5961e6666bb99aaaaa98baaaa3c1e66666969b73f5a5add55e26aaaaab43c99996969fcdea5a555775a5a775596965ad2b496999966eeaaaa1199aaaab43c666669690f2d5a5a5577a5a577559696a62eb49666669a12aaaa, 0xc53a21def64d956893ec846aa17c59a6884469d25a7ad296908143c3729c843faf507474ca71c4e439b92dc3cccc5aa5685965de0fd074305342ad5ae8062e6acf83b759ad5a0c1d81c50fd0902b031205fa48484da34e463b39c37866665aa544778769f8f0968742069694368da947ac531de2719f83fc916ca91297e09a65, 0x118102ef061e4cbf530c5e34608780d9f0c363f14d2b01147b7a3874a99e3b331747a965a42e074122eef1660f69424deb430ec1e157ffbbfb5124b2928511d91e96194028beb40f4a4ad1675d2330b98bdbb3d5e215af6b006669ea874b812478f015c6478b4e4f5d48f69246cf320318b40c77ee6083cc4fb81310affc68a7, 0x1ea547471b464b870e22ab740e19ee009abb422d15bf03420b0b62594ad422661a1e750226a6bfce12128accde5090868e400fde7554dd663bc43ae094c41d6e1f2455403de3738719e6a5b41e3d5630e1a0228887921d917b0c53527c0712726da96d875621cecf4015931ba7d1aa8be20422597b84aed247881145cb4407b1, 0x10a0034713460b071f2ebb740f0faa00b5a5262011aa47023b2a16700b8e66224a0e0d1ea2e68fde4a0e88dd8a408591aa400fcef194ddee3b4430e190c412e910a1114031e2330719eeb1f41f2f3230a4a5660083824b033b2e37720f1d462228a80d9ef2e0cede080c9089a2c0a595aa040f4ffbc48fce0f0c11448b4400a0, 0xef5ffcb8ecb9f4f8e0d1448bf0f055ff4f5fdddfee55fcfdc4d5cd8ff471ddddf5f1f2f15d197031f5f1773375bf7f7f55bff0310e2b2211c4bbcf1f6f3bef17ef5feebfce1dccf8e6114e0be0d0cdcf5f5fddff7c7df4fcc4d1cc8df0f0fdddd757f2710d1f3131f7f36f775d3f5f7f55fbf0b0043b7031f0f3eebb74bbff5f, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok10 : (pairChunk input.layout bank rows10 == planes10) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
