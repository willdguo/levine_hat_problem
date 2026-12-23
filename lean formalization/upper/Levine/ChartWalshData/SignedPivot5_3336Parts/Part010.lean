import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3336Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_3336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 5 => 3
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

def addr32 : ℕ → ℕ := fun j => match j with
      | 62 => 1
      | 510 => 2
      | _ => 0

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [2, 34, 4, 35, 36], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [2, 4, 34], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 37, 38], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [2, 34, 36, 33], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [2, 34, 4, 37, 36, 39, 40], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [20, 37], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [2, 34, 0, 7, 37], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [2, 34], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [2, 37], addr11⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 34, 2, 36], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [2, 4, 38], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [2, 34, 4, 35, 36, 37, 38, 39, 40, 41, 0, 19, 20, 42, 43, 44, 45], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [2, 4, 3, 34, 46, 1, 40, 21, 22, 41], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [2, 34, 37, 3, 47, 0, 48, 49, 50, 51, 52, 53, 54, 55, 40, 36, 56, 39, 57, 58, 20, 59, 60, 61], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 34, 4, 37, 62, 46, 23, 36, 48, 63, 64, 41, 35, 65, 49, 66, 20, 40, 56, 67, 68, 69, 70], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [2, 34, 4, 46, 49, 64, 3, 71, 39, 24, 41, 72, 54, 25, 43, 57], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [2, 46, 23, 4, 48, 20, 57, 37, 73], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [2, 21, 40, 26, 4], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [2, 34, 57, 48, 74, 69, 35, 46, 75, 11, 54, 23, 7], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [2, 34, 0, 47, 27, 75, 23, 64, 35, 66, 40], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [2, 34, 7, 44, 74, 4, 36, 46, 1, 42, 76, 77, 78], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [2, 77, 4, 20], addr28⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [2, 75, 3, 4, 34, 8, 40, 25, 49], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 34, 23, 0, 64, 41, 46, 71, 4, 20, 49], addr32⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [20, 75, 41, 3, 34, 25, 49, 46, 28, 79], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [2, 75, 3, 34, 72, 23, 80, 46, 81, 62, 82], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [2, 34, 80, 48, 69, 4, 37, 49, 36, 3, 64, 83, 11, 67, 45, 78, 71], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [2, 34, 84, 4, 46, 48, 49, 56, 22, 85], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 34, 23, 36, 2, 75, 66, 29, 40, 81, 74, 86], addr41⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [2, 72, 1, 4, 77, 46, 0, 30, 41, 75], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [2, 75, 36, 66, 31, 34, 56, 22, 32, 80, 21, 37], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [2, 34, 46, 4, 87, 23, 75, 49, 5, 66, 18, 88], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [2, 4, 41, 77], addr47⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [2, 34, 0, 41, 46, 4, 86, 39], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 34, 1, 35, 36, 37, 38, 39, 40, 41, 42], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 1, 34, 36, 37, 38, 2], addr52⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [2, 0, 36, 3, 4, 37, 43, 1, 34], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [2, 3, 4, 37, 1, 36], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 34, 1, 37, 40, 36, 4, 38, 41, 0, 44], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 34, 3, 35, 1, 40, 45, 2], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [2, 37, 45, 3, 34, 5, 38, 6, 46, 7, 40, 47, 48, 49, 8, 50, 4, 51, 52], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [4, 0, 34, 1, 36, 38, 53, 3, 37, 49, 9, 54, 10, 11, 12, 55, 40, 13, 6, 56, 47, 14], addr60⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [2, 34, 4, 45, 1, 7, 37], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [2, 36, 4, 3, 37, 38, 15, 40, 6, 16, 49, 41, 11, 17, 1, 54], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [2, 34, 1, 36, 4, 45, 5, 37, 18], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(7, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3336

namespace Levine.ChartWalshPrice.SignedPivot5_3336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3336 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3336
