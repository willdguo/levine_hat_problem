import Levine.ChartWalshData.SignedPivot6_383TinyBatched.Batch008

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 383 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(9, 8), (9, 7), (9, 6), (9, 2), (9, 1), (9, 0), (8, 9), (8, 7), (8, 6), (8, 5), (8, 1), (8, 0), (9, 8), (7, 9), (7, 8), (7, 6), (7, 5), (7, 1), (7, 0), (8, 7), (6, 9), (6, 8), (6, 7), (6, 5), (6, 1), (6, 0), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_383

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 383 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidBulk51_0 : ℕ := ((1 <<< 262144) - 1) ^^^ (Payments.sparse 18 554 0xfbddbef4afbbdbeeb7fbaa7ee93fba37edfdfb72bed76fabdbe976fa3dbe64af95f7e576f9563e553f9467e507f932be476f8fdbe2f6f8b63e2cdf8657e193f6bd7d5c9f4327bc8fec53fa3f2e7ddf9f6ee7d4f9f4ae6eeb9b94e6b5394dee5337929ee4a5391d4e474f91cde472b8f95e2ef78ad5e1e5784fde137b84d5e0d7b834be0b578195e062f7f83dc90f6f7edbd576afed95fb657dd83fb5dbdd72f75bbdd6bf75ad8d63f757bdd5edb5798d5e4f55bdd53f753fdd4d4f534bd4bf752f6d4b6352c6d46634fa7d3e674f7ad3ddf4f6ed3d8f4f5ed3d4f4f4ad3d1f4af2d2b6748fad23674799d1e4f478dd1e1f42bdd0adf42add0a9f4299d0a4f428dd0a1f41ded07673ebdcfabb3e94cfa1f3dfdcf7eb3deecf7a73ddecf7673dcdcf72b3dbbcee53397bcde2b3787cd97b3654cd91f3636cd87b3615cd5ef355ecd42b3359ccd53334accd1f32f6ccb7b32d5ccb3731bbcc6631db9c67e717b9c5b1713f9c4f16ff67bf99efda7bf29ef99bbde9ef6a7bd59ef467bc56edfd4b7e9edf99b7b96deaeb7a8ede99b7a52dda5b7266db99b6e52daf2b6b52da99b69eada77b697ada53b6666d799b5e52d78ab5e1ed636b58ced627b587ad60bb581ad57eb55dad572b55bad56ab559ad55eb554ed54bb551ad4d9b5352d4cab531ed299b4a52d1deb4766d1d4afdbabf63af68eb7b6ade8eb798ade36b606ad5dab563ad562b546ad3bab4d5ad336b4c6abd7aabbdaaedeab99aae4ea8fdaa37aa65ea991ea519a944ea50da941ea1de9eef67bba9ee527b939d95276539d936764a9d47a750a9cd7a73539ca7a72939bdba679599e2e66159982e654b993ba3d6b8ea5e35ab8c95dfcab7ebc9f9f27e1adf84a7d9c9f6547d855f5727d561f5197d435f3547bda9ecea7b39deafd7abcdead87ab59e9b37a655e66a79951e615797a9e5c379561e52779465ded5777a5dd9e77661dd9577255dbba76b55d8f7763a5d8d575e55d677759b9d65375929d595754e9d52e75479d50a74f55d2d574a79d1956fd4dbbbd6ee4db9766e3d9b7936cd4daf6e6b7b9a7b769ea5a79369e35a66e693f5a4ee673b599ed64f457f6e5fd8d7eae5fa8d7a7d5e9e97a635def577a35de51778a5d4b974fd5d3e974ee5d3a574de5d36574cd5d32972945bd796f555bd4d6d5e5aef56bbb5ae556b935ab7968fd5a379655e59379645e58f79635e58b7962d557f855d9d56bd95ae156b755aca55e7550dd4fe9d3b674ebf92feb4bf992f694bd992f5a4bd552aff4aafd2a954a9f529da49b9926cf49999264d495f5255a48f6d23da48d64ef7a3bbf4eec63b6f4eda33b654ed8b3a3e8e67a3998ce54638af4e2b738a64e293387f4e1fa2fef4bf832fd0cbd832f5d8bd432f398b9bf2e1fcb7832dd0cb6542d854b5832d560b5432d464afe72bf60afa72bdf8af692b39caca72b254aa7d2a7f8a9f3299f8a66729950a64d2989ca6152970ca56729560a5332949ca51929434a35928d50a0fe2835c9fbd27af49eae277f49dfa2778c9dca272f49bbd26af499bd263f497bd25e28952e25428937a24ddc935e24d4c92bd23dec8f7623dc88f6e23d9c8f63236ec8db92369c8da5236548d8b2152c7fea1f23c7b731eacc744f1beac6f951bdc86aff1abc8667218fc863db17dd85f6e17bd8578d153344eb713aa44bbd0fddc3f690fd2c3f4a0fbb83dbd0f6783d980f62c3bba0eedc3a770de2c354b0d4e8352e0caf432b70ca783294)

end Levine.ChartWalshPrice.SignedPivot6_383
