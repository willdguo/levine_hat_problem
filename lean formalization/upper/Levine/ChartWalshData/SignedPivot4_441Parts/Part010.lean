import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_441Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 4
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 14 => 5
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 8 => 6
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 4 => 7
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 114 => 1
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 50 => 2
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 93 => 3
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [19, 2, 20, 21], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [19, 20, 10, 21, 22], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [19, 10, 20, 23], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [19, 2, 20, 21, 24], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [19, 9, 23, 20], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [19, 0, 20], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [19, 10, 20, 21, 25], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [19, 2, 20, 24, 26, 27], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [19, 0, 20, 28], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [19, 2, 20, 24, 29], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [19, 2, 20, 27, 30], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2, 19, 20, 9, 21, 6, 22, 23, 24, 25, 26], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 19, 20, 21, 27, 9, 28, 29, 10, 30], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 19, 20, 29, 27, 6, 22, 31, 11, 32, 1, 12, 33], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 19, 21, 6, 34, 5, 30, 22], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [2, 19, 20, 34, 29, 33, 6, 30, 28, 21, 35, 36], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [2, 19, 20, 21, 29, 9, 37, 10, 28, 38, 39, 40, 41], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [2, 19, 20, 27, 42, 37, 4, 23, 30], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 34, 21, 19, 43, 29, 44, 9, 10, 45], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 19, 46, 21, 6, 47, 48, 44, 13, 14, 49, 50, 22, 29, 15, 51], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 19, 48, 44, 6, 35, 43, 52, 53, 54, 8, 28, 55], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [2, 21, 47, 19, 44, 14, 49, 22, 48, 10, 43, 56], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [2, 19, 21, 46, 43, 9, 29, 57, 6, 0, 38, 58, 3, 59, 60], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [2, 19, 48, 46, 0, 47, 61, 52, 29, 5, 4, 56, 62, 63], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 47, 19, 34, 49, 29, 33, 64, 44, 65, 50, 66, 67], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [2, 19, 48, 21, 43, 27], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2, 19, 48, 64, 68, 47, 53, 9, 43, 32], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [2, 19, 48, 43, 46, 69, 64, 35], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [2, 21, 19, 48, 43, 47, 70, 5, 13, 14, 27, 50, 71], addr33⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [2, 19, 48, 46, 43, 69, 47, 52, 13, 28, 21, 54], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [2, 19, 48, 46, 63, 69, 28, 47, 72, 13, 34], addr36⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [2, 19, 48, 47, 33, 29, 37, 73, 74, 8, 54, 10, 15, 64, 16], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [2, 19, 48, 33, 61, 47, 75, 16, 28, 76, 63, 77, 78], addr41⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [2, 19, 48, 68, 46, 64, 79, 28, 37, 61, 17, 18], addr46⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 19, 1, 20, 21, 2, 22, 23, 24], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2, 3, 25], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2, 19, 23, 26, 21], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [2, 21, 26, 4, 5], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2, 23, 26, 6, 19, 4, 27, 28, 7, 29, 30], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 4, 23, 26, 6, 27, 0, 21], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [2, 23, 0, 27, 31], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [2, 21, 8, 23, 32, 5], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [2, 26, 6, 21, 27, 33], addr59⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 23, 2, 26, 21, 8, 7], addr61⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 2, 5, 23, 26, 1, 8], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x13]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1], [(7, 6), (6, 7), (7, 6), (2, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_441

namespace Levine.ChartWalshPrice.SignedPivot4_441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 441 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_441
