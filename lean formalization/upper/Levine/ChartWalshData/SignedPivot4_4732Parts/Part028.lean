import Levine.ChartWalshData.SignedPivot4_4732Parts.Cache
import Levine.ChartWalshData.SignedPivot4_4732Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [4], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [45], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [46], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [3], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [37], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [42], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [5], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [28, 0], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [47], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [15], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [2, 48], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [28], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [28], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [36], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [28], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 1, 3, 4], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 5, 3], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [5, 6], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [6, 0, 3, 2], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [5, 0], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 7, 5, 8], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [7, 9, 10, 6, 11, 12, 13], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [7, 5, 14, 15, 16], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 2, 15], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [16, 17, 2, 18], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [6, 2], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 4, 19], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [16, 2, 0, 20, 17, 21, 22], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 23], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 24], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [12, 2, 25], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [6, 26, 13], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [6, 27], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [19, 4, 15], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [19, 28, 29], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [19, 0, 30], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [5, 17, 31, 32, 33, 34], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [12, 11], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [7, 35, 36], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 37], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 38, 39], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 6, 2, 40], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [5, 17, 2, 20, 41], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 12, 42], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 19], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [18, 7], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 6, 43], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [12, 28, 5], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 1, 37, 12, 44], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage53 : Star.test grid4.rotate plan pool guard hints bank ⟨53, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage54 : Star.test grid4.rotate plan pool guard hints bank ⟨54, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage55 : Star.test grid4.rotate plan pool guard hints bank ⟨55, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage56 : Star.test grid4.rotate plan pool guard hints bank ⟨56, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage57 : Star.test grid4.rotate plan pool guard hints bank ⟨57, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage58 : Star.test grid4.rotate plan pool guard hints bank ⟨58, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4732
