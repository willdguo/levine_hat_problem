import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_316Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 316 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xd2000000000000000000000000000000e0000000cd000000cb000000d9] (j % 9)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0xe8000000ef0000010a000000000000010400000103000000fc000000f5000000ee000000e7000000fd] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 273
      | 9 => 280
      | 10 => 287
      | 12 => 294
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x12e00000130000001490000000000000144000001420000013b000001340000012f0000012d0000013e] (j % 12)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x15100000153000000000000000000000167000001650000015e00000157000001520000015000000161] (j % 12)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x18800000181000000000000017a00000000000000000000000000000000000001730000016c0000018f] (j % 12)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x19700000199000001b200000000000001ad000001ab000001a40000019d0000019800000196000001a7] (j % 12)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x1c0000000f0000000000000000000000170000000000000000000000000000000000000000000000110000001e0000001500000000000000000000000000000002000000000000000e000000000000000000000010000000000000000700000000000000000000000000000000] (j % 28)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 127 => 35
      | 247 => 37
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => readGuide #[0x2a000000320000000000000031000000000000000000000000000000330000003400000000] (j % 10)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 88 => 56
      | 104 => 58
      | 133 => 60
      | 134 => 61
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 248 => 63
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 213 => 70
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x5b0000000000000000000000620000005d00000000000000000000004d000000000000005400000000] (j % 11)

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => readGuide #[0x77000000800000000000000069000000720000007e0000000000000000000000700000000000000000] (j % 13)

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => readGuide #[0x850000008c00000095000000930000008e] (j % 5)

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 59 => 154
      | 247 => 161
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => readGuide #[0xb70000000000000000000000be0000000000000000000000ca0000000000000000000000bc00000000000000bd000000000000000000000000000000b500000000000000b60000000000000000000000bb0000000000000000000000af000000c5000000c4000000a8] (j % 28)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [7, 1, 8], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [7, 2], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 0], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [7, 2], addr6⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [7, 2], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [7, 1], addr10⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [7, 2], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [7, 1, 0, 8, 9, 4], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [7, 2, 1, 10, 8, 11, 12], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [7, 0, 13], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [7, 1, 2, 14, 13, 15], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [7, 1], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [7, 1, 10, 5, 13, 6, 16], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [7, 1, 0, 8, 17], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [7, 1, 2, 10, 18, 11, 19], addr27⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [7, 1, 2, 13, 20, 21], addr31⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [7, 1, 3, 22, 23], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [7, 2, 1, 13, 22, 15], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [7, 1, 0, 20, 24, 25, 17], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [7, 1, 10, 26, 27, 28], addr47⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 7, 1, 8, 9, 10], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [1, 9, 8, 11], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1, 9, 0, 8, 12], addr54⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 9, 8, 1, 10, 13], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1, 9, 10, 13, 8], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [1, 9, 13, 8, 2, 14], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1, 9, 13, 3, 8], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1ba0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 316 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_316
