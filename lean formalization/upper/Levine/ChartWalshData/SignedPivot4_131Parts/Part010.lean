import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_131Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 52
      | 8 => 54
      | 12 => 56
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 58
      | 8 => 60
      | 12 => 62
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 4 => 64
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 66
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 68
      | 8 => 70
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 12 => 72
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 74
      | 8 => 76
      | 12 => 78
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 4 => 80
      | 8 => 82
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 84
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 4 => 86
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 36 => 2
      | 232 => 4
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 36 => 6
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0xe000000000000000000000000000000000000000b0000000a0000001200000000000000000000000c00000000000000000000001000000000000000080000000000000009] (j % 18)

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x180000000000000016000000000000001a0000000000000014000000000000001c] (j % 9)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 70 => 30
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 110 => 32
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => readGuide #[0x2800000024000000000000002a0000002600000022] (j % 6)

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 93 => 44
      | 142 => 45
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 142 => 46
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 141 => 48
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 116 => 50
      | _ => 0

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

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [34, 8], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [34, 8], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [34, 16, 33], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [34, 4], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [34, 4], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [34, 26], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [34, 26], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [34, 8], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [34, 22], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [34, 26], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [34, 20], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 34, 35, 36, 37, 38, 7, 39, 40, 41, 42, 11, 12, 13, 43, 44, 45, 46], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [10, 34, 44, 47, 1, 48, 2, 49, 37, 39, 50, 51, 52, 53, 54, 55], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [10, 47, 44, 0, 34, 38, 56, 1, 40, 46], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 34, 44, 38, 14, 57, 58, 50, 15, 59, 60, 61, 62, 63, 64], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [14, 34, 42, 44, 48, 1, 65, 12, 66, 4, 41, 67, 68], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 47, 34, 42, 10, 48, 16, 41, 69, 4, 40, 35, 70, 71, 72, 73, 74], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [47, 0, 34, 37, 48, 10, 35, 75, 1, 41, 17, 3, 70, 74, 42, 18, 76, 77, 78, 79, 80], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [16, 47, 34, 36, 38, 81, 44, 82, 83, 4, 84, 85, 86, 87, 88], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 34, 44, 35, 42, 38, 89, 90, 19, 18, 14, 45, 78, 20, 21, 91, 92, 93, 94], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 47, 34, 44, 81, 36, 37, 95, 92, 22, 12, 85, 96, 97, 98], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 34, 35, 19, 36, 92, 1, 41, 44, 99, 100, 101, 21, 2, 96, 83, 39, 85, 74, 23, 102], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [10, 34, 47, 1, 48, 0, 50, 49, 37, 103, 16, 39, 54, 85, 104, 105], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [19, 34, 44, 37, 22, 95, 58, 106, 103, 91, 107, 108, 109, 110], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [19, 34, 44, 49, 103, 65, 90, 10, 96, 56, 23, 0, 83], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [10, 47, 34, 49, 40, 37, 103, 58, 65, 24, 1, 83, 25, 111], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [19, 47, 34, 44, 26, 81, 27, 25, 112], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 34, 50, 26, 48, 15, 113, 72, 16, 83, 60, 75, 90, 114, 115, 116], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 34, 44, 26, 92, 14, 99, 51, 40, 58, 106, 117], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [19, 34, 42, 16, 65, 38, 58, 28, 118, 14], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1, 47, 34, 42, 0, 74, 29, 67], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 47, 34, 44, 24, 29, 83, 96, 92, 38, 36, 40, 41, 99, 119, 120], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1, 34, 44, 22, 38, 113, 58, 95, 30, 0, 107, 96, 64, 121, 40, 50, 67, 90, 122], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1, 47, 34, 75, 29, 65, 38, 73, 42, 25, 0, 31, 32, 123], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 34, 1, 2, 35], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 34, 2, 36, 3, 37, 38, 39], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 34, 4, 36, 40, 41, 42, 43], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 34, 4, 1, 40, 44, 45, 46, 43, 5, 6, 7], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 34, 4, 1, 2, 47, 41], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 34], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 34, 2, 8, 4, 9, 41, 40], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 34, 4, 9, 48, 36], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 34, 2], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 34, 4, 1, 9], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 34, 4, 1, 39, 10, 9, 49], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x590000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_131

namespace Levine.ChartWalshPrice.SignedPivot4_131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 131 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_131
