import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_5280Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x100040000c005000000000000000000000000000000000001001c0000000000000010000000000000e0040000c0040001200c] (j % 14)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x10024000140140001a0040001800400000018000000000001601c] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 90132
      | 9 => 114692
      | 12 => 122908
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x1e0040001c00c0001001400000000000200040001c00d000000200000000000022004] (j % 10)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 10 => 73732
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 49172
      | 5 => 57356
      | 14 => 90116
      | 15 => 57357
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 3 => 73748
      | 9 => 73749
      | 12 => 81932
      | 14 => 65548
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0xc00c00026004000000000001e01400024004000000000000c024000000280001201c] (j % 9)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x300001600c0001e02c000000000000c01c000000000001e024] (j % 7)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 5 => 122932
      | 6 => 163844
      | 10 => 122892
      | 15 => 122933
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 3 => 81924
      | 6 => 81948
      | 9 => 81925
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 246 => 4
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x400c000000000000000c00000000000000000000200400000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000002005000000000000400d000000000000000d00000000000000000000000000000000] (j % 27)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => readGuide #[0x6004000040050000600500000000000000000000000000008004000000000000000000004004] (j % 11)

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 111 => 8
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 122 => 40964
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [80, 12, 81, 82], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [80, 12, 82, 83, 84], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [80, 37, 85, 35, 86], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [80, 17, 81, 82], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [74, 80, 82, 81], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [80, 82, 12, 81, 85, 87], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [80, 29, 81, 82, 88], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [80, 12, 82, 84], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [80, 35, 85, 89], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [80, 3, 19, 81, 82], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [80, 41, 82, 81, 87, 85], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [19, 80, 81, 0, 82, 23, 83, 84, 24, 25, 85, 26, 27, 86, 1, 28, 29, 30, 87], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [26, 84, 19, 88, 31, 81, 32, 33, 34, 18, 89, 90, 12, 0, 85, 91, 92, 93, 11, 35, 94, 95], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [34, 80, 96, 81, 27, 83, 5, 88, 82, 97, 18, 19, 93, 36, 98], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [35, 80, 88, 31, 97, 99, 86, 37, 33, 89, 38], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [34, 80, 100, 19, 88, 10, 89, 82, 96, 101, 102, 103, 11, 39, 104, 105, 106], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [34, 80, 81, 29, 88, 85, 107, 31, 89, 108, 17, 6, 109, 0, 104, 95], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [34, 107, 85, 26, 88, 32, 40, 104, 82, 41, 42, 87, 97, 43, 89, 95, 44, 45, 46, 47, 48, 110], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [19, 96, 97, 15, 80, 88, 3, 7, 101, 42, 25, 27, 94, 109, 111], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [34, 80, 88, 3, 81, 107, 49, 112, 85, 89, 113, 44, 35, 102, 50, 51], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [34, 88, 80, 29, 84, 35, 81, 0, 89, 40, 113, 23, 85, 109, 52, 53, 114], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [34, 88, 107, 42, 80, 89, 7, 19, 85, 113, 102, 15, 114, 51, 26, 54, 55, 115], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [34, 96, 14, 42, 88, 18, 115, 93, 41, 8, 56, 57, 58, 116, 7, 1, 92, 59, 60, 61, 62, 63, 64, 65], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [34, 80, 88, 56, 107, 115, 60, 14, 93, 113, 117, 1, 118, 119, 120], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [34, 116, 81, 97, 19, 107, 113, 18, 35, 80, 88, 121, 85, 89, 50, 28, 66, 67, 68, 122], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [34, 81, 116, 100, 44, 97, 85, 31, 123, 124, 104, 69, 70, 125, 84, 121, 71, 72, 73, 126], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [34, 80, 88, 26, 116, 81, 107, 87, 97, 86], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [34, 97, 96, 42, 90, 104, 99, 3, 92, 102, 127, 89, 123, 117, 10, 122, 98, 88, 128, 129], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [34, 81, 80, 88, 116, 113, 68, 35, 86, 104, 31, 13, 119], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [35, 80, 107, 85, 26, 115, 11, 74, 86, 73], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [19, 96, 116, 80, 3, 88, 18, 104, 130, 10, 67, 68, 70, 94, 82, 75], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [69, 96, 116, 107, 14, 61, 131, 41, 42, 88, 76, 72, 34, 118, 111, 77], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [35, 88, 80, 107, 68, 97, 11, 113, 78, 17, 73, 67, 118, 90, 79, 132, 133], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [34, 131, 81, 26, 116, 123, 102, 134, 104, 80, 108], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 80, 1, 2, 81, 3, 82, 4, 83], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [3, 5, 81, 6, 2, 7], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [5, 8, 3, 9, 4, 10], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 8, 7, 11, 12, 9], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 84, 12, 1, 81, 80, 85, 13, 14, 9], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 5, 12, 1, 81, 85, 15, 86, 10], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [4, 6, 8, 81, 1, 7, 16, 9], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [4, 8, 84, 3, 81, 17, 87, 85], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [3, 84, 7, 6, 18], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [5, 6, 81, 4, 17, 19, 85, 20, 21], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [19, 81, 22, 15, 17, 88, 89], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2a0050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 5280 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5280
