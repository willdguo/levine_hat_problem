import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_762Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_762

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
      | 21 => 1
      | 25 => 2
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 23 => 3
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 9 => 4
      | 10 => 5
      | 26 => 6
      | 28 => 7
      | _ => 0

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

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨5, some ⟨scheme1, [2, 12, 8, 13, 14, 15, 16, 17], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [8, 12, 16, 9, 18, 19, 20, 21, 22, 23, 24], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [2, 12, 4, 8, 17, 25, 26, 27, 28, 29, 30, 31], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [2, 12, 5, 19, 10, 32], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [2, 4, 19, 16, 29, 33, 34, 35, 36, 37], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [2, 12, 38, 39], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [8, 12, 25, 26, 16, 40, 41], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [2, 12, 25, 15, 29, 42, 43, 44, 45, 46], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [2, 12, 46, 16, 29, 11, 47, 48, 49], addr11⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [8, 12, 7, 19, 50, 51, 52, 53, 54], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [2, 12, 0, 16, 52, 55, 56], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [2, 12], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [2, 12], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [2, 12, 4], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [2, 12], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [2, 12, 1], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [2, 12, 1], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [2, 12, 13, 0], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [2, 12, 4, 14], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [2, 12, 14], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [2, 12, 4], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [2, 14, 12], addr28⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [2, 14, 12], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 14, 12], addr32⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [2, 12, 0, 5], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [2, 12, 4, 6, 5], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [2, 12, 4], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [2, 12, 14, 7, 15, 16], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [2, 12, 4], addr41⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [2, 14], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [2, 14, 12, 1], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [2, 14, 1, 12], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [2, 14, 12], addr47⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [2, 12, 4, 17, 18], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 12, 13, 1, 14], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 12, 14, 2, 15, 1], addr52⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [2, 12, 0, 13, 16, 1, 15, 17], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [2, 14, 15, 12, 3, 13, 18, 1, 17, 4], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 14, 4, 15, 12, 5, 17], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [4, 12, 15, 6, 19, 20, 3], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [2, 16, 12, 15, 1, 4], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [2, 12, 15, 1], addr60⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [2, 12, 15, 1], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [4, 12, 2, 14, 1, 3, 13, 17], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [2, 15, 5, 12, 4], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x9000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_762

namespace Levine.ChartWalshPrice.SignedPivot5_762

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 762 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_762
