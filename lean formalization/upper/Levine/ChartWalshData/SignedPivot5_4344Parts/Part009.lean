import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_4344Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4344) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4344


namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_4344


namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 4344 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_4344


namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 14 => 544
      | 19 => 576
      | 22 => 545
      | 25 => 577
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => readGuide #[0x28000008033000002c00000801000000000000000000000000000000000000000000000026000000000000080300000801300000000000002a0] (j % 17)

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x34400000340000003450000000000000320000003250000036000000300000002e0000000000000030400000000000000000000000000000000] (j % 17)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => readGuide #[0x3a0000003c0000003a10000000000000380000000000000038600000000] (j % 8)

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => readGuide #[0x4000000000000000402000003e0000004200000000000000000000003e5] (j % 10)

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => readGuide #[0x4a0000000000000000000000465000004600000000000000000000000000000044500000440000004800000000000000000000004a700000000] (j % 15)

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => readGuide #[0x4e0000000000000000000000520000000000000050000000000000004e1000000000000000000000000000004c7000004c5000004c000000000] (j % 15)

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => readGuide #[0x80000000400000000000000000000000000000000000000000000000000000000000000000000000900000005000000000000000000000006000000000000000000000000000000000000000a0000000700000000000000020] (j % 23)

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 459 => 192
      | 723 => 224
      | 894 => 256
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => match j with
      | 69 => 288
      | 87 => 289
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => match j with
      | 395 => 16
      | 659 => 320
      | _ => 0

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => match j with
      | 762 => 352
      | 951 => 384
      | _ => 0

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => match j with
      | 318 => 416
      | 614 => 448
      | 819 => 48
      | _ => 0

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

def addr38 : ℕ → ℕ := fun j => match j with
      | 69 => 480
      | 87 => 481
      | _ => 0

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => match j with
      | 475 => 512
      | 628 => 514
      | _ => 0

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 12, 13, 14], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 10, 12, 14, 15, 16], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 12, 2, 17], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 10, 12, 15], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [10, 12, 0], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 12, 15, 18], addr11⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 12, 10, 17], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 12, 2, 13, 6, 14, 4, 15, 16, 17, 18, 7, 19, 20, 21, 22, 23, 24, 25], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 20, 6, 4, 13, 8, 26, 27, 14, 28, 29], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 12, 2, 30, 20, 15, 19, 25, 31], addr19⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 12, 2, 29, 1, 7, 19, 20, 32, 9], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 12, 20, 33, 15, 2, 34, 6, 13, 30, 35], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 12, 6, 36, 4, 2, 30, 26, 37], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 20, 12, 38, 19, 18, 25, 10, 39], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 12, 6, 20, 4, 23, 17, 18, 40, 41, 1, 19, 22, 42, 43], addr27⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [10, 12, 0, 2, 44, 1, 11, 20, 45, 19], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 12, 1, 2, 29, 36, 30, 46, 33], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 12, 13, 2, 15, 40, 47, 39], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 30, 12, 29, 23, 4, 10, 2, 48], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 30, 2, 29, 10, 49, 39], addr41⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1, 12, 2, 13, 3, 14], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 13, 1, 12, 3, 15, 16, 4], addr52⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 2, 13, 15, 1, 12, 16, 17, 18, 4], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 1, 2, 13, 19], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 1, 12, 4, 18, 20, 21, 19, 22], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 2, 15, 13, 20, 1, 12, 23, 3], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 1, 13, 19, 2, 24, 5, 4], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x541000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(8, 6), (7, 6), (7, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4344
