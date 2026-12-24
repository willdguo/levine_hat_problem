import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3681Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3681) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3681 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => readGuide #[0x1001000000000000000000000076000000780000007420000074000000000] (j % 8)

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 15 => 1952
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 1984
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 2016
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 20 => 2048
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => readGuide #[0x60000000e1000000000000000000000000000000e400000000000000000000012000000062000001000000000000000000000000e00000000000000000000000c0000000000000000000000000000000a000000160000000000000014300000141000000000000000000000147000001440000008200000080000001460000014500000000000000000000014200000140] (j % 41)

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => readGuide #[0x2000000022000000280000001e000000000000002c000000000000002c5000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000001c0000000000000000000000182000001c200000000000080100000000000008012000000000000000000000202000001e200000260000000000000026200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000240000000000000000000000000000002a0000000000000000000000000] (j % 65)

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

def addr21 : ℕ → ℕ := fun j => readGuide #[0x4400000000000000000000000000000000000000000000003620000040100000000000003e0000000000000000000000000000003a2000000000000000000000000000004040000000000000000000000000000000000000425000003c00000000000000000000003600000040500000000000003400000000000000000000004200000000000000000000002e2000000000000040000000000000000000000000000000342000000000000000000000000000003c2000000000000000000000000000000000000000000000000000000000000000000000000000003a00000032000000000000000000000048100000000000004610000000000000000000000000000000000000000000000000000000000000484000000000000046400000407000000000000000000000000000000000000032200000380000004850000000000000465000000000000000000000000000000000000000000000000000000000000048000000000000004600000040200000000000004630000000000000000000000000000000000000300000002e00000000000000000000000000000000000000000000000000000000000000445000000000000000000000000] (j % 118)

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => readGuide #[0x5e6000000000000000000000000000000000000050000000000000005c000000560000004a20000000000000000000080350000000000000000000005420000000000000000000005e200000520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005c500000000000004e2000000000000000000000000000004a000000000000000000000803000000602000005e5000005400000000000000000000005e000000000000000000000000000000565000004c00000000000000000000000000000058200000580000005a000000000000000000000000000000522000000000000000000000000000004e0000000000000000000000000000000000000000000000000000005a600000600] (j % 78)

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => readGuide #[0x685000006e0000000000000000000000000000006a000000702000006200000066500000725000000000000000000000626000007200000000000000000000000000000000000000000000006c000000000000000000000000000000000000007000000000000000622000006800000000000000000000006600000062500000722000000000000000000000000000000000000064000000682000000000000000000000000000006a20000000000000666000000000000000000000000000000000000066200000000] (j % 55)

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

def addr51 : ℕ → ℕ := fun j => readGuide #[0x3200000000000000110000000000000000000000300000001000000013] (j % 9)

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

def addr52 : ℕ → ℕ := fun j => match j with
      | 3544 => 112
      | 21968 => 116
      | _ => 0

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

def addr56 : ℕ → ℕ := fun j => readGuide #[0x9600000000000000000000009000000095000000000000000000000056000000000000000000000050000000920000000000000000000000000000000000000055] (j % 17)

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

def addr65 : ℕ → ℕ := fun j => match j with
      | 451 => 32
      | 5571 => 36
      | 11725 => 64
      | 15811 => 33
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 14], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 14, 11], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 14], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 14], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 14], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 14], addr8⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 14], addr12⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 6, 14, 15, 16, 17, 18, 5, 19, 20, 21, 22, 23, 24, 1, 25, 26, 27], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 15], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 6, 15, 24, 1, 21, 18, 28, 29, 30, 23, 22, 31, 32, 5, 33, 34], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 15], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 6, 17, 15, 21, 18, 12, 1, 35, 22, 5, 23, 31, 27, 36, 33, 37], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 15], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 6, 17, 18, 38, 15, 24, 26, 22, 23, 39, 40, 3, 41, 42], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 15], addr25⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 15], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 15], addr30⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 15], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 6, 17, 38, 24, 26, 43, 15, 23, 5, 11, 10, 40, 22, 44, 27, 45], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 15], addr43⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1, 14, 15, 16, 17, 18, 2, 19, 20, 21, 22, 23, 3, 24, 4, 25, 26, 27, 28, 29, 30], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 1, 14, 15, 17, 24, 31, 5, 25, 32, 33, 23, 34, 35, 6, 3, 7, 36, 8, 37, 38], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [6, 0, 14, 1, 19, 33, 9, 22, 5, 2, 24, 39, 40, 10, 41, 3, 27, 11, 12, 42, 34], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [1, 0, 14, 15, 16, 17, 41, 43, 18, 30, 44, 33, 13, 45, 6, 34, 46, 47, 10, 11, 25, 48], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0], addr57⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 6, 14, 15, 9, 17, 21, 41, 5, 40, 33, 49, 50, 39, 3, 51, 44, 52, 53, 54, 22, 4, 34, 29, 55, 56, 57], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 8), (6, 3), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3681
