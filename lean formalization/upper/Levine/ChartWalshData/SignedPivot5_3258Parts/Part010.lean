import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3258Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_3258

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3258) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3258


namespace Levine.ChartWalshPrice.SignedPivot5_3258

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3258


namespace Levine.ChartWalshPrice.SignedPivot5_3258

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3258 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3258


namespace Levine.ChartWalshPrice.SignedPivot5_3258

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

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

def addr15 : ℕ → ℕ := fun j => match j with
      | 0 => 200
      | 2 => 16388
      | 4 => 208
      | _ => 0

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

def addr44 : ℕ → ℕ := fun j => readGuide #[0x1900000000000000000000000c00000020000000040000000000000000000000100000000000000018] (j % 13)

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => readGuide #[0x30000000000000005400000038000000550000003d0000000000000000000000000000003c000000280000000000000000] (j % 14)

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

def addr46 : ℕ → ℕ := fun j => readGuide #[0x7000000000000000680000000000000050000000000000007800000000000000340000000000000064000000480000000000000000000000000000000000000000000000000000004c0000000000000058000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200c00000000000000000000000000000000000000000000002400000000000000000000000000000000000000140000000000000000000000000000000000000000000000400000006000000044000000000000001c000000000000200400000000000000000000000000000000000000000000000000000000] (j % 70)

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

def addr47 : ℕ → ℕ := fun j => readGuide #[0xa8000000b0000000a0000000000000009800000000000000000000005c0000002c000000800000000000000000000000000000009000000000000000880000000000000000] (j % 24)

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => match j with
      | 297 => 184
      | 363 => 185
      | 994 => 192
      | _ => 0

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

def addr59 : ℕ → ℕ := fun j => match j with
      | 17150 => 1
      | _ => 0

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

def addr63 : ℕ → ℕ := fun j => match j with
      | 22886 => 8
      | _ => 0

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 7], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 7], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 8], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 9], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 9], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 8], addr11⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 9, 5, 7, 10], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 7, 8], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 7], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 7, 9], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 9, 7], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 7, 9], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 10], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 10], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 10], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 9, 7], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 7, 8], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 10], addr28⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 10], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 10], addr32⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 7], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 10], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 7, 9], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 10], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 10], addr41⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 7, 11, 12, 13, 4, 14, 15, 16, 17, 18, 19, 20, 21, 5, 22, 23], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 12, 4, 7, 20, 24, 25, 26, 14, 17, 27, 15, 13], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 20, 4, 12, 14, 13, 15, 28, 7, 16, 17, 29, 24], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 12, 4, 24, 14, 7, 21, 17, 20, 13, 30, 6, 31], addr47⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 4, 12, 20, 13, 2, 15, 19, 32, 11, 33], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 7, 8, 9, 10, 11, 12, 13, 14, 1], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 1, 11, 9, 8, 12, 15, 10, 16, 17, 18, 19, 7], addr60⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 1, 20, 9, 21, 22], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 20, 9, 8, 10, 2, 21, 3], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0, 2, 10, 20, 9, 11, 23, 24, 13], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(8, 7), (8, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3258
