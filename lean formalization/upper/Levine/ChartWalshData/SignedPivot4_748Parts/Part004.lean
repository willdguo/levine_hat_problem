import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_748Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_748

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_748


namespace Levine.ChartWalshPrice.SignedPivot4_748

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 748 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_748


namespace Levine.ChartWalshPrice.SignedPivot4_748

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 14
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 16
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 10 => 18
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 20
      | 4 => 22
      | 6 => 24
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 6 => 26
      | 10 => 27
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 10 => 28
      | 14 => 30
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 32
      | 10 => 33
      | 14 => 34
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 1 => 36
      | 10 => 38
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 6 => 40
      | 8 => 42
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 6 => 44
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
      | 39 => 2
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 35 => 4
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 43 => 6
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 19 => 8
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 91 => 10
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 19 => 12
      | 35 => 13
      | _ => 0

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

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1, 7, 8, 9], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [1, 10, 7, 11], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1, 12, 7, 9, 13], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [1, 12, 14], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [1, 7, 14, 8], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1, 7, 10], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [1, 10, 15], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [1, 12, 14, 8], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1, 7, 14, 16], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1, 12, 8, 7, 17], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [1, 12, 7, 18, 19], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 7, 8, 9, 10, 2, 11, 12], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 8, 9, 10, 7], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 8, 13, 0, 9, 2, 14, 15], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 7, 13, 10], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 13, 16, 12, 9, 2, 17], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 13, 12, 9, 18, 19], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 7, 13, 8, 0, 9], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 8, 7, 0, 16], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 4, 5], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 8, 19, 9, 20, 12, 21], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1, 8, 7, 19, 22, 20, 9, 13], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1, 8, 15, 19, 23, 0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 4], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 8, 9, 20, 24], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 8, 19, 18, 24], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 8, 20, 13, 25, 2, 0, 19], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 7, 8, 0, 26, 20, 27, 28], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [1, 8, 29, 30, 31, 19, 6], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 8, 7, 0, 32], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [1, 8, 20, 9, 33, 22, 29], addr35⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 8, 13, 7], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 7, 9, 16], addr39⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1, 8, 7, 34, 35, 25, 36], addr44⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 2, 3], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [3, 0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [1, 2], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1, 2, 7], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1], addr58⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 1], addr61⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2f0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3], [(7, 6), (6, 7), (7, 6), (2, 3), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_748


namespace Levine.ChartWalshPrice.SignedPivot4_748

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 748 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_748
