import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1027Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x60000000000000005a0000000000000058000000540000005c] (j % 9)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x7200000074000000700000006c000000000000000000000000000000000000006a00000000000000680000006400000076] (j % 13)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 120
      | 9 => 124
      | 10 => 128
      | 12 => 130
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0xa00000009c00000098000000000000000000000094000000900000008c0000008800000084000000a4] (j % 12)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0xb4000000000000000000000000000000b000000000000000ac000000a8000000b8] (j % 9)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0xd000000000000000cc00000000000000c8000000c6000000c2000000c4000000c0000000bc000000d2] (j % 12)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0xe4000000e0000000dc000000000000000000000000000000da000000e8000000d8000000d4000000e6] (j % 12)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x10400000102000000fe00000100000000fc000000f800000000000000000000000000000000000000f600000000000000f4000000f0000000ec] (j % 15)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 7 => 264
      | 9 => 268
      | 10 => 272
      | 12 => 274
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 131 => 1
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 131 => 4
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0xc0000001000000000000000000000000000000008000000120000000e00000000] (j % 10)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 159 => 20
      | 249 => 22
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 95 => 24
      | 120 => 28
      | 135 => 32
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 27 => 36
      | 29 => 38
      | 97 => 40
      | 103 => 44
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 80 => 48
      | 139 => 51
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 31 => 52
      | 103 => 56
      | 107 => 60
      | 109 => 62
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 167 => 64
      | 199 => 66
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 80 => 68
      | 112 => 72
      | 143 => 76
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 7 => 80
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [26, 7, 0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [26, 0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [26, 3], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [26, 2, 27], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [26, 0, 28], addr5⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [26, 2, 0], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [26, 2], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [26, 2], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [26, 0], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 26, 27, 3, 28, 7, 8, 29, 30], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 27, 28, 3, 7, 26, 9, 31, 10, 11, 32, 33, 34, 35, 36, 37, 38, 39], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 27, 38, 3, 26, 31, 40, 35, 37, 41, 42, 33, 43, 44], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 27, 28, 45, 2, 26, 4, 32, 46, 47, 33, 35, 41, 12, 48, 49, 50], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 27, 31, 28, 26, 50, 51, 45, 52, 53, 54, 55], addr21⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 27, 9, 31, 38, 26, 37, 56, 57, 35, 58, 59, 60, 13, 61, 62], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 27, 4, 31, 50, 36, 63, 52, 26, 64, 28, 49, 14, 15, 16, 17], addr30⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 27, 6, 36, 31, 56, 50, 65, 32, 28, 57, 3, 58, 26, 59, 18, 19, 66, 67], addr33⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 26, 5, 27, 28, 7, 4, 3, 20, 21], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [27, 0, 28, 38, 9, 26, 45, 56, 31, 58, 35, 41, 57, 22, 33, 42, 40, 68, 69, 70, 71], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 27, 28, 53, 50, 72, 22, 26, 57, 73], addr39⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [26, 4, 0, 45, 28, 22, 74, 20, 23, 24], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 26, 27, 28, 6, 45, 25, 2, 74, 75], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 27, 31, 45, 74, 26, 66, 9, 32, 76, 33, 57, 77, 78, 79], addr44⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [9, 26, 3, 45, 28, 2, 7, 80, 4, 13], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 26, 6, 27, 28, 45, 81, 74], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 26, 28, 27, 7, 22, 45, 20, 74, 82], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 26, 27, 28, 1, 2], addr51⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 26, 28, 3, 1, 29], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 26, 2, 30], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 30, 4, 31, 1], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 30, 1], addr57⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 30, 4, 1, 5], addr59⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 30, 1, 6], addr61⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 30, 1], addr63⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 26, 4, 31, 28, 1, 30], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1150000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2], [(6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1027

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1027 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1027

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 1, 0], [(7, 3), (7, 2), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1027

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1027 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1027

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 3), (7, 2), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1027

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 1027 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1027
