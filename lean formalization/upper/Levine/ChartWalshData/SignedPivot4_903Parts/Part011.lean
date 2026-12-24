import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_903Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 903) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 903 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x40000000000001032000000000000201a0000000000000008000000000000101600000000] (j % 11)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x10360000200a00000010000000000000100e000000000000200e0000000c] (j % 9)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 4114
      | 5 => 4122
      | 10 => 20
      | 12 => 24
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x100a0000001c00000020000000000000103e000000000000201200000000] (j % 9)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 8198
      | 5 => 4162
      | 10 => 36
      | 12 => 40
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x102e000000000000202200000030000010260000002c0000102200000000] (j % 8)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x202600000034000000380000003c0000101e00000000] (j % 6)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x480000000000000000000000000000004400000000000000400000004c00002002] (j % 9)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 1 => 4102
      | 5 => 8214
      | 6 => 80
      | 14 => 84
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x580000005c000000000000102a000010020000202a00000060] (j % 7)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x6c0000000000000000000000000000000000000000000000680000103a000000640000201e00000070] (j % 12)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 99 => 2
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 37 => 6
      | 82 => 22
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 86 => 18
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 86 => 26
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 53 => 14
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 150 => 10
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [4, 10, 2], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [2, 11, 12, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [6, 4, 14], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [2, 11, 12, 10, 15], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [14, 5, 10], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [11, 3, 5, 16], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [2, 10, 17], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 4, 11, 18], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [5, 11, 12, 13, 14, 19], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [10, 7, 20], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [11, 5, 10, 16, 21], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 10, 4, 3, 11, 2, 12], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [4, 10, 13, 3, 1, 12], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 10, 3, 14, 0, 12, 15], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 10, 3, 14, 16, 12], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 10, 4, 12, 13, 3], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 10, 2, 17, 11], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 10, 3, 14, 5, 12, 6], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 10, 4, 11, 13, 16, 18, 19], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 10, 16, 5, 11, 20, 0, 15], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [4, 10, 17, 16, 1, 6, 19], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1, 15, 13, 20, 3, 10, 16], addr26⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 10, 4, 21, 7, 12], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 10, 7, 21, 19, 2], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 10, 3, 7, 14, 20], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 10, 7, 21, 22, 3, 2, 14], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [1, 10, 16, 6, 20, 21, 5, 14, 4], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 10, 21, 15, 19, 8, 0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [1, 10, 16, 18, 23, 2, 21], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 21, 15, 16, 24, 25, 18, 26], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1, 21, 10, 7, 27, 14, 3], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [1, 10, 0, 21, 28, 2, 9, 12, 29], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 15, 13, 20, 3, 30, 18], addr43⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [10, 3, 2, 4, 18, 11], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 10, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1, 2], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 1, 2], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [3], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [2], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [2], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [3], addr60⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x30030000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(7, 3), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_903
