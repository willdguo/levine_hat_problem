import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_514Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 514 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x140280000000000000100000000f0000140080000000000000000000000000000000000000000000000e00001000800000110] (j % 14)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x18008000001400000000000000130000001200001805800000000] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 336
      | 6 => 352
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x180180001c01900000000000000000000000000020008000000000000000000000000000001700001809800000000000180280001c018] (j % 14)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x1a0000001810000000000000000000001900000018000000000000100190001001800024008] (j % 11)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x18088000001b100000000000001d0000001c0000001b0000001e0000000000000000000018048] (j % 11)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x2000000000000000000000180780001c00800000000000000000000000000000000000180a800000000000180680001401800010028000001f0] (j % 15)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x211000000000001c02800000000000000000000000000000240000002300000022000018038000000000002800800000210] (j % 13)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 218 => 16
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 137 => 32
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 17 => 264
      | 28 => 104
      | 220 => 265
      | 221 => 105
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0xf800000000000000a8000000000000000000000158000000e8000001280000003000000000000040080000000000000000] (j % 13)

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 137 => 64
      | 153 => 66
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => readGuide #[0x580000000000000000000000d8000000000000000000000138000000000000013b00000078000000000000000000000050000000db00000000] (j % 18)

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x80000000000000088000001180000000000000000000001190000008900000038] (j % 9)

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 48 => 40
      | 51 => 96
      | 125 => 24
      | 176 => 152
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 46 => 112
      | 85 => 128
      | 142 => 144
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => readGuide #[0xc8000000000000c0180000014800000000000000a000000000000000000000000000000000000000000000000000000000000000000000c008000000b80000000000008008] (j % 18)

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 177 => 49192
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => readGuide #[0xd000000000000000c0000000000000004a000000b20000000000000000000000480000000000000000000000b00000000000000000] (j % 14)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1, 15, 16, 17, 18], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [19, 3, 11, 15], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [19, 3, 20, 11], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [19, 21, 1], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [4, 21, 19], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [3, 15, 21], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [20, 4, 17, 22], addr9⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [20, 21, 1], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [3, 15, 11, 16, 1, 17, 18, 19, 0, 20, 21, 22, 5, 23, 24, 25, 26], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [3, 15, 11, 18, 27, 26, 0, 28, 29, 30, 31, 32, 9, 19, 12, 33, 34, 35, 36], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [3, 15, 11, 18, 37, 0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [3, 15, 31, 12, 20, 29, 17, 23, 38, 39, 40, 41], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [3, 15, 11, 18, 42, 0, 27, 43, 8, 31, 44, 19, 38, 37, 34, 45], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [3, 15, 42, 0, 20, 11, 27, 19, 31, 46, 29, 44, 47, 48, 49], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [3, 15, 11, 16, 18, 37, 42, 44, 13], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [3, 15, 42, 23, 20, 39, 50, 51, 9, 52], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [3, 15, 20, 5, 40, 53, 51], addr26⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [3, 15, 42, 20, 0, 39, 19, 37, 11, 9, 50, 44, 54], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [3, 15, 11, 42, 23, 55, 0, 20, 39], addr31⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [3, 15, 29, 20, 39, 44, 56, 11, 27, 57, 58, 0, 14, 59, 60], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [3, 15, 16, 36, 0, 39, 61, 42, 62, 23, 63], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [3, 15, 16, 31, 9, 20, 39, 51, 64, 62, 1, 21, 65, 66], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [3, 15, 64, 20, 67, 8, 62, 49, 50, 39, 34], addr36⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [3, 15, 42, 68, 69, 22, 70, 0, 39, 64, 71, 72], addr43⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 15, 1, 16, 17, 2, 3, 18, 4], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 15, 3, 16, 5, 6], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 16, 15, 3, 5, 7], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 15, 8, 3, 6, 16, 9, 19], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [3, 15, 16, 0, 8, 9], addr55⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 15, 16, 10, 20, 11], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 15, 3, 20, 21], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [3, 15, 0, 8, 18], addr59⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2c0090000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 3, 0], [(7, 6), (6, 7), (6, 4), (6, 0), (7, 6), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 514 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(7, 3), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_514
