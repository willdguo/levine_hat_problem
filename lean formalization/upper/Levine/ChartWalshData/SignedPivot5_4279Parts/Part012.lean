import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_4279Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4279) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 4279 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 28 => 752
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 21 => 768
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => readGuide #[0x3200000c008000000000000034000000000000003100000033000000000] (j % 8)

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 21 => 848
      | 28 => 864
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 28 => 65544
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => readGuide #[0x610000003100000040000000000000007100000050000000000000000000000021000040080000004100000000000000300000000000000000000000900000000000000020000000800000007000000000000000000000006000000000] (j % 26)

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => readGuide #[0x801800000000000000d1000000000000000000000000000000000000000000000000000001100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000f00000000000000000000001000000000000000000000000000000000000000000000000a00000000000000000000000d000000000000000000000000000000000000000e0000000000000000000000000000001400000000000000000000000b000000000000000000000000000008028000000000000000000000130000000000000000000000000000000b100000120000000c000000000000000000000000000000000000000000000801900008008] (j % 76)

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

def addr22 : ℕ → ℕ := fun j => readGuide #[0x1900000000000000000000000000000000000000000000000000000018000000000000001700000000000000000000000000000000000000160000001d3000000000000000000000000000001d2000000000000000000000000000001f00000000000000000000001d10000407b0000000000000000000001e0000000000000402b0000000000000000000000000000402a00000000000001d00000407a00000200000000000000000000004029000000000000000000000000000000000000407900000000000001c00000000000004078000001a1000000000000402800000000000001a0000001b000000000] (j % 61)

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

def addr38 : ℕ → ℕ := fun j => readGuide #[0x2220000404800000000000000000000000000000000000000000000027000000000000000000000025000000000000040590000000000000000000000000000000000000000000000000000023000000000000002210000000000000232000000000000000000000000000000000000000000000000000040190000000000000000000000000000401b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040580000405b00000000000000000000000000000000000000000000401800000000000002200000022300000233000000000000000000000210000002130000000000000000000000000000000000000000000000000000401a0000000000000000000000000000000000000000000000000000405a000002400000000000000000000000000000026000000000] (j % 89)

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => readGuide #[0x40680000403b000002a000000000000000000000029000004039000000000000403a00000280000000000000000000000000000002d000000000000002e0000000000000000000004038000000000000000000000283000002c000000000000000000000000000000000000002b000000282] (j % 29)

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

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

def addr55 : ℕ → ℕ := fun j => match j with
      | 17276 => 16
      | 17307 => 17
      | 28183 => 8
      | 28400 => 9
      | _ => 0

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

def addr63 : ℕ → ℕ := fun j => readGuide #[0x2a00000029000000180000001b0000002b00000028000000190000001a] (j % 8)

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 10], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 11, 12], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 13], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 11, 8], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 13], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 12, 14], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 11], addr9⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 13], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 11], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 10, 11, 12], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 1, 10, 6, 13, 14, 7, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 1, 10, 13, 6, 16, 30, 31, 32, 33, 19, 34, 35, 36, 27, 18, 20, 7, 37, 38, 39, 40, 41, 42, 43], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 10, 27, 44], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 10, 1, 6, 16, 26, 45, 46, 47, 20, 15, 37, 23, 30, 40, 17, 8, 48, 49, 50, 51, 52, 53, 54, 55], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 10, 27, 56], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 10, 27, 21], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 10, 56], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 10, 56], addr27⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 1, 16, 10, 31, 47, 26, 57, 6, 20, 58, 23, 22, 40, 59, 60, 5, 30, 24, 39, 52, 55, 61, 62], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 10, 63, 56, 57], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 10, 27, 17, 20], addr40⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 10, 64], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 16, 18, 1, 9, 37, 50, 26, 19, 10, 22, 15, 24, 61, 17, 28, 65, 66], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 17, 67], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 10, 44, 26, 21, 64, 67, 62], addr47⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 10, 17, 67, 26], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1, 10, 11, 12, 13, 14, 15, 16, 2, 3, 17, 18, 19], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 10, 1, 11, 12, 20, 21, 13, 22, 4, 5, 3, 23], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0], addr56⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 1, 24, 11, 10, 25, 20, 26, 27, 17, 28, 14], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0], addr60⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 13, 1, 10, 11, 12, 25, 3, 29, 27, 30, 18, 24, 31, 32], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 25, 1, 10, 11, 18, 20, 17, 27, 33, 34, 35, 4, 21, 36, 37], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [0], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(7, 6), (6, 7), (6, 4), (7, 6), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4279
