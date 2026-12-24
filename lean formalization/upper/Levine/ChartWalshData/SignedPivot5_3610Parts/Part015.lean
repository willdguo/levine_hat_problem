import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3610Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3610) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3610


namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3610


namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3610 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3610


namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => readGuide #[0x20900000000000002000000000000000218000002110000021000000208] (j % 10)

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => readGuide #[0x2310000023000000000000000000000022800000000000000000000800c00000000000002200000023800000000000002290000800d00000221] (j % 15)

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x2490000000000000000000000000000000000000250000000000000024800008005000002410000800400000000000002400000000000000000000000000000026000000258] (j % 22)

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 5 => 40972
      | 10 => 616
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x2900000000000000288000002980000a01c0000028000000270000000000000027800000000] (j % 10)

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => readGuide #[0x2b0000002a000000000000002a800000000000002c0000002b8] (j % 7)

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => readGuide #[0x2d0000002c8000002f80000801c00000000000002f0000002e80000000000000000000002e00000a0040000030800000300000002d8] (j % 14)

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => readGuide #[0x318000000000000a014000080240000801400000330000003280000000000000000000003100000032000000000000000000000033800000000] (j % 15)

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => readGuide #[0x3600000000000000000000000000000035800000000000003400000000000000350000003480000c00400000000] (j % 12)

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 510 => 8
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

def addr21 : ℕ → ℕ := fun j => match j with
      | 182 => 8300
      | 414 => 16
      | _ => 0

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => readGuide #[0x1800000000000000000000000000000000000000300000000000000048000000380000000000000028000000000000004000000000000000000000002000002024] (j % 20)

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => readGuide #[0x4004000000000000000000000060000000500000000000000000000000000000000000000000000000000000006800000070000000580000000000000000000000000000400c000000000000007800000000] (j % 21)

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => readGuide #[0x89000000a00000000000000098000000000000008800000000000000000000009000000080] (j % 10)

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => match j with
      | 345 => 168
      | 620 => 176
      | 961 => 184
      | _ => 0

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 797 => 192
      | 980 => 200
      | _ => 0

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

def addr31 : ℕ → ℕ := fun j => readGuide #[0xe800000000000000e000002074000000000000205c000000f800000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000002054000000d8000000f000000000] (j % 23)

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 347 => 256
      | _ => 0

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

def addr38 : ℕ → ℕ := fun j => match j with
      | 497 => 264
      | 683 => 272
      | 702 => 8204
      | _ => 0

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => readGuide #[0x160000001280000013000000000000000000000202c0000011800002064000001380000000000000000000000000000000000000158000001200000203c0000000000000000000000000000000000000140000000000000000000000000000000000000014800000150000000000000600400000000] (j % 34)

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => readGuide #[0x1680000000000002044000000000000000000000000000000000000000000006014000000000000000000000000000020340000000000000188000001780000018000000000000000000000000000002004000000000000201c0000000000000000000000000000600c000000000000000000000000000001700000000000000000000000000000000000000000000020140000000000000000] (j % 41)

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => match j with
      | 453 => 8268
      | 570 => 400
      | 981 => 408
      | _ => 0

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => readGuide #[0x601c00000000000000000000000000002084000001a0000001b8000001b000000000000001a8] (j % 10)

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => readGuide #[0x1c000000000000001c80000207c000001d8000001d0] (j % 7)

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => match j with
      | 373 => 480
      | 621 => 488
      | 977 => 496
      | 981 => 504
      | _ => 0

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

def addr52 : ℕ → ℕ := fun j => match j with
      | 14200 => 4
      | _ => 0

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

def addr63 : ℕ → ℕ := fun j => match j with
      | 21720 => 20
      | 21782 => 12
      | _ => 0

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 20], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 21], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 20, 22], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 21, 0, 20], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1, 21, 20], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1, 21, 23], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [1, 23, 21], addr9⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [1, 21, 24], addr12⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [1, 21], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 20, 21, 13, 22], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 20, 0, 23, 21, 24, 25, 2, 9, 26], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [1, 27, 21, 3, 23, 0], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 23, 0, 21, 9, 20, 28], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 1, 29, 30, 3, 31, 2, 32, 20, 14, 33, 27, 34, 35, 36], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 33, 3, 23, 34, 37, 0, 38, 39, 40, 41, 14, 31, 25, 42, 43, 44, 45, 46, 47], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 37, 20, 48, 49, 50, 2, 3, 10, 14, 47, 33, 34, 51, 0, 36, 21, 52, 53, 54, 55], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 23, 1, 33, 56, 37, 57, 58, 21, 59, 60, 3, 29, 47, 39, 50, 61, 62, 63, 64, 65], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [1, 23, 66, 0, 3, 20, 48], addr26⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [1, 23, 33, 56, 14, 34, 20, 64, 6], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 23, 33, 3, 37, 9, 40, 44, 67, 1, 27, 57, 34, 15, 5, 56, 29, 30], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [1, 23, 3, 0, 68, 33, 69, 2, 47, 70, 71, 27, 72, 73, 74, 75, 20, 40, 16, 76, 77], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 23, 1, 69, 78, 20, 3, 79, 33, 27, 14, 49, 17, 80], addr32⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [1, 33, 0, 59, 23, 56, 20, 69, 81, 13, 45, 82, 2, 83, 84], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [1, 20, 69, 3, 21, 54, 27, 30, 66], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 23, 6, 2, 69, 1, 21, 85, 36, 44, 37, 30, 27, 86, 14, 35, 40, 61, 87, 88], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [1, 23, 2, 69, 89, 90, 7, 68, 48, 54, 18, 82, 27, 0, 20, 30, 34, 19, 13, 86, 47, 91], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [1, 20, 0, 92, 86, 21, 27, 69, 23, 93], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [1, 20, 34, 59, 86, 0, 78, 92, 10, 56, 52, 94], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [1, 87, 0, 86, 6, 31, 28, 95, 59, 89, 96], addr43⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [1, 20, 5, 86, 13, 27], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 20, 1, 21, 2, 22, 3], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 21, 20, 1, 23, 24, 3, 22, 25, 26, 4, 5], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [1, 24, 23, 0, 22, 6, 25, 27, 7, 28], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1, 29, 3, 24, 2, 22, 25, 30, 31, 8], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [3, 27, 0, 24, 6, 25, 32, 30, 9, 22, 10], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 1, 6, 24, 22, 2, 30, 33, 23, 34, 5, 3, 32, 11, 35, 36], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [1, 24, 2, 6], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [1, 24, 6, 27, 3, 34, 2, 37, 5, 11, 26, 12], addr63⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [1, 26, 24, 0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xe005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 7), (7, 8), (7, 6), (8, 7), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3610
