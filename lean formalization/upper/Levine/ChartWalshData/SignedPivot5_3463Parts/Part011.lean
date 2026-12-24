import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3463Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3463) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3463 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 7 => 1104
      | 11 => 1106
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => readGuide #[0x4800000046000008008000000000000000000000470000004620000000000000481] (j % 9)

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 49160
      | 7 => 1168
      | 11 => 1170
      | 30 => 1184
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 6 => 1200
      | 10 => 1202
      | 19 => 1216
      | 28 => 1232
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 6 => 1248
      | 10 => 1250
      | 28 => 1264
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => readGuide #[0x81000000200000000000000061000000000000000000000000000000900000000000000000000000000000007000000000000000000000000000000060000000510000005000004008000000800000000000000000000000000000004200000000000000000000000000000040000000000000000000000000000000000000000000000093000000000000000000000000000000000000000000004009000000000000000000000000000000a000000000000000300000000000000000] (j % 53)

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 590 => 176
      | 910 => 192
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => readGuide #[0x11000000112000001000000000000000123000000f000000000000000000000000000000000000000000000013000000132000001010000012000000122000000000000000000000000000000f1000000f3000000e3000000000000000000000000000000000000000000000000000000000000000000000000000000d0000000d2000000000000000000000000000000e0000000e20000000000000000000000000000000000000000] (j % 43)

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => match j with
      | 446 => 320
      | 898 => 336
      | _ => 0

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

def addr21 : ℕ → ℕ := fun j => readGuide #[0x1800000000000000172000000000000000000000162000002110000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000001f000000000000001d100000000000000000000000000000000000001700000022000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000024100000000000000000000018100000000000001e00000000000000183000001d00000000000000000000000000000000000000000000001a30000023000000000000000000000000000000000000000000000000000000000000001a000000000000001920000022300000000000001610000000000000000000000000000024000000182000000000000000000000000000000000000000000000000000000000000000000000000000002100000000000000000000000000000000000000000000000000000000000000190000000000000000000000163] (j % 102)

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => readGuide #[0x2c200000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000002a0000002500000026200000282000000000000025100000000000000000000028100000000000002e00000000000000283000002d000000000000000000000000000000000000002c00000000000000000000002b000000000000000000000000000000000000002700000000000000000000002530000000000000000000000000000000000000272000000000000000000000252000000000000000000000000000002d100000000000002910000029000000000] (j % 60)

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => match j with
      | 798 => 752
      | _ => 0

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => readGuide #[0x3400000000000000000000003210000000000000332000003100000000000000000000003000000000000000371000003330000000000000381000003900000000000000370000000000000000000000000000003600000000000000000000003500000000000000000000000000000000000000000000000000000000000000330000000000000000000000312000000000000000000000320000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000331] (j % 61)

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => match j with
      | 785 => 928
      | _ => 0

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => match j with
      | 785 => 944
      | _ => 0

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => readGuide #[0x3e000000400000003c0000000000000000000000000000003f200000000000003f00000000000000000000003d000000000] (j % 14)

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

def addr49 : ℕ → ℕ := fun j => readGuide #[0x410000000000000000000000411000000000000000000000000000004310000000000000000000004320000044000000000000000000000000000000430000000000000042000000000] (j % 19)

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

def addr52 : ℕ → ℕ := fun j => match j with
      | 5711 => 8
      | 10799 => 9
      | _ => 0

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

def addr65 : ℕ → ℕ := fun j => match j with
      | 7562 => 16
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 23], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 23, 4], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 23, 24], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 25], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 25, 24], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 23], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 23], addr9⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 23], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 23], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 3, 23, 24, 1, 25, 26, 27, 28, 2, 19, 29, 30, 31, 32], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 23, 24, 31, 33, 3, 34, 35, 36, 37, 19], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 3, 24, 23, 38, 2, 20, 39, 21, 40, 31, 36, 37, 41, 6, 42, 43, 13, 30, 44, 45, 46, 47], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 23, 24, 31, 28, 3, 37, 35, 44, 48, 49, 50, 33, 34, 51, 36, 52, 53], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 3, 23, 24, 26, 54, 6, 55, 4, 7, 51, 32, 42, 31, 36, 8, 25, 46, 35, 43, 56, 57], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 23], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [23, 8, 26, 19, 0, 7, 54, 4, 3, 42, 2, 31, 18, 25, 32], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 23, 58, 59, 54, 50, 44, 35, 60, 41], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 2, 23, 45, 32, 22, 61, 62, 63, 3, 31, 42, 64, 65, 40, 66, 67, 68], addr27⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 23, 31, 20, 54, 66, 35], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 23, 31, 69, 35, 58, 70], addr30⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 23, 69, 31, 35, 15, 58], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 23, 69, 35, 31, 3, 17, 61, 71], addr34⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 23], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 3, 8, 45, 54, 11, 14, 26, 23, 41, 6, 72, 73], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 58, 48, 65, 35, 11, 41, 51, 69, 31], addr43⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 2, 3, 17, 32, 23, 4, 19, 5, 63, 41, 6, 25, 31, 74], addr49⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 23, 1, 2, 24, 3, 25, 4, 26, 5, 27, 28, 29, 30, 31, 32, 33, 34, 35, 6, 36, 37, 38, 39], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 1, 4, 2, 29, 40, 34, 3, 41, 27, 42, 32, 5, 7, 43, 44, 45], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 24, 6, 34], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 3, 2, 8, 29, 46, 32, 9, 47, 10, 48, 49], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 4, 2, 34, 40, 29, 3, 7, 49, 11, 12, 41, 50, 51, 47, 13, 14, 52, 53, 42, 26, 15], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 34, 29], addr57⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [0, 4, 2, 6, 29, 24, 34, 15, 54, 47, 10, 55, 7, 3, 16, 8, 30, 46, 56], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [6, 0, 3, 34, 2, 29, 52, 25, 23, 10, 47, 57, 4, 17, 16, 18, 58, 59, 60, 61, 27, 31, 35], addr62⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 37, 8, 3, 2, 16, 47, 6, 62, 63], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0], [(7, 8), (7, 5), (7, 4), (7, 2), (6, 8), (6, 5), (6, 4), (6, 2), (5, 4), (4, 5), (5, 4), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3463
