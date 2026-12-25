import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows10 : List (ℕ × ℕ) := [(73, 320), (2119, 321), (2121, 322), (2120, 323), (2468, 324), (2469, 325), (2467, 326), (2466, 327), (2522, 328), (798, 329), (2524, 330), (2523, 331), (2872, 332), (2873, 333), (2871, 334), (2870, 335), (2125, 336), (2126, 337), (2128, 338), (2127, 339), (2476, 340), (589, 341), (2475, 342), (2474, 343), (2515, 344), (2516, 345), (2518, 346), (2517, 347), (1333, 348), (2865, 349), (2864, 350), (2863, 351)]

def planes10 : Planes := [0x0, 0xa0f55f7d0aa08da505d8fa5028ffaffaa58da00aa028f5a0faaf225f50fad8055f0a5f7d0aa022fa05d805af87a0affafa22a00aa0280a5ffaaf7df0af05d80588afa00a280af5a0faaf0f7d50fa5027a0f57df50aa0af882750fa500ad2affa725aa00a280a0a5ffaaff588af0550275f0a7df50aa05a72275005afff28affa, 0x3c36d2f2ddc3f022888d3c277578c363330ff0ee50f263d2d89678aaebf072cccc9c11ce77c9b4beb44e962894bec63650b4fa4493cec9228d931c93e45a4e0f1e0511afb3c68863c672c634a51bf0b13633b34463ddbe1eb11e2896be169c930f33bb0f70fa87c9962755d20febcc729c3c7078c37777f08dddd83cd2a2c9c3, 0xdbd3dac36c2e5011d21e1d50d519b29d99d7bb41d241c8ad1b0308e46887b10fe4f1d20fee8cae9d29aa03c42e97d5bf99151be1614bea72d79e17a20fee44335466bb14e1497d5bb9d88ad4b4ffcc114014f0873db476baaa68e330d6b80ea7eb667dd2024e461ffcd87dc1ee150f0ffbdb7f138405ff39f59639487a394ab2, 0x4ef807846b66771e6e043a881b808f96d252bb0ef240d39672803ba03a02b19caaf552d73cb42667ec44f2144ff9e6c2279deb5b8c1fdce42f9fd3e97d72550045eb69c7c701575bccc3a70bba41cc9963921b492f041554220838735cc24ff7aeb4700233f56e273d9680c0afbbc68228966e88a2d24b25229ada6427b35e02, 0xafa2fce7b665f0e0a0e18c91b008a81b652bb4ee640db8e360234e13e02b489a0a0130730a46227ad1eb3040fafa2a2a083ab4082cc88e4af8eb3e00dee00a000ea09cef3405f4a88ca80c9ba40c98726121b4f3b041f0e668a34721a020aa2a0a131023ce42227bd8eb1c0afafa2a2a8812f0080c40b25af8ebb640faf0aa2, 0xf505f0318499a0f1f5f1e737e4ff757f4dad44b10dbf2471cdfdcf1fc5fd4f775f5fecf8cf5bddd852f14cfbf0505d5d5f7f54bf7f33771b50714c1ff211ff5fff15f6310cbfa0b577357f3745bf377fddede4b0c4fbe0f1ddf5cf8de5fdf55d5f5fcefdcf1bddd842714e3f50505d5d577fd0ff7f3bf4da5071449bf050f55d, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok10 : (pairChunk input.layout bank rows10 == planes10) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
