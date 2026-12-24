import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3480Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3480

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_3480


namespace Levine.ChartWalshPrice.SignedPivot4_3480

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3480 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3480


namespace Levine.ChartWalshPrice.SignedPivot4_3480

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x3d0000003c000000000000003f0000003a0000003900000000] (j % 7)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x4b000000000000000000000000000000480000004500000000000000420000004e] (j % 9)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 81
      | 14 => 84
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 87
      | 5 => 90
      | 9 => 88
      | 13 => 91
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 13 => 93
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 96
      | 5 => 99
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x6f00000000000000000000006a0000000000000000000000000000000000000000000000000000006c0000006900000066] (j % 13)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 1 => 114
      | 9 => 116
      | 11 => 117
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x810000007e000000000000007d0000007b00000078] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 65 => 3
      | 71 => 6
      | 73 => 9
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0xc0000000f0000000d00000000000000000000001300000018000000100000001200000015] (j % 11)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 118 => 27
      | 195 => 30
      | 205 => 33
      | 246 => 36
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 29 => 39
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 20 => 42
      | 195 => 45
      | 243 => 48
      | 249 => 51
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 28 => 54
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 11, 12, 13, 14], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [11, 1, 3, 13, 15, 16, 17, 18, 19], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 14, 18, 20, 21, 22, 23], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [2, 22, 11, 18, 14, 24], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0, 11, 12, 13, 20, 18, 14], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [4, 11, 12, 13, 15, 20, 18, 14, 25], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [11, 16, 1, 13, 15, 25, 18, 14], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [11, 0, 3, 13, 15, 24, 17, 18, 14, 26], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [11, 20, 1, 13, 16, 18, 14, 27], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 11, 12, 13, 14, 15, 1, 16, 17, 18], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 3, 12, 11, 13, 4, 19, 20, 21, 22, 23], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 14, 11, 12, 13, 4, 24, 25, 26], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 14, 3, 15, 11, 13, 27], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 14, 18, 12, 11, 15], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 19, 13, 28, 3], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 11, 19, 28, 4, 29, 14, 13, 5, 30], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 14, 28, 29, 15, 11, 6, 31], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 11, 28, 32, 33, 4, 13, 19, 31, 34], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 14, 35, 4, 32, 15, 36, 11, 23, 37, 38, 39], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 11, 36, 19, 28, 18], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 14, 15, 3, 11, 40], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 28, 19, 5, 13, 29, 36], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 14, 36, 11, 7, 13, 38, 33, 41], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 14, 15, 4, 11, 42, 8], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 14, 28, 32, 19, 43, 15, 9, 3, 10], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 14, 11, 32, 43, 44, 45, 1, 40, 36], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 11, 1, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 1], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 11, 1], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 3, 11], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [3, 11, 12], addr59⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 3, 1], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [3, 0], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x850000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3480


namespace Levine.ChartWalshPrice.SignedPivot4_3480

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3480 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3480
