import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2019Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2019) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2019 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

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
      | 3 => 4102
      | 7 => 8198
      | 12 => 16
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 5 => 8202
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 5 => 20
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 8206
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 5 => 8194
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 12 => 24
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 3 => 4098
      | 7 => 8210
      | 8 => 28
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 23 => 18
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 39 => 2
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 39 => 26
      | 71 => 34
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 231 => 30
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 23 => 22
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 52 => 4
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 86 => 14
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 82 => 10
      | 167 => 8
      | 173 => 6
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 127 => 12
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [18, 15, 19, 20], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [18, 0, 21, 22], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 18, 21], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [20, 0, 23], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [20, 0], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [18, 15, 24], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [20, 15], addr8⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [18, 0, 20], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [18, 15, 25], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 18, 19, 20, 21, 22, 8, 3, 14, 23, 24, 25, 26], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 18, 27, 3, 21, 28], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 27, 29, 19, 20], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 18, 25, 30, 31], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 21, 32, 33], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 32, 27, 23, 34], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 18, 25, 9], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 25, 30, 28, 15, 3, 35], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 5, 19, 20, 30], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 32, 25, 14, 19, 36], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 32, 30, 19, 10], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 18, 25, 2, 3, 37], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 18, 27, 20, 16], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 18, 27, 20, 38, 23], addr34⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 19, 39, 7, 6, 29, 40, 41], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 32, 11, 19, 16, 21], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 32, 15, 17, 27, 25, 37], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 27, 17, 20, 15, 42, 43], addr40⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 41, 17, 16, 15, 13, 44], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 32, 18, 44, 17, 31, 45, 46, 47], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 19, 41, 15, 34, 16, 38], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 18, 2, 19, 20, 21], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 22, 3, 4, 21], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 18, 19, 5, 6, 7], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [3, 5, 4, 7], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 18, 5, 7, 8, 21], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [3, 0, 8, 18, 7, 20, 22, 9], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [22, 10, 8, 11], addr58⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 5, 12], addr61⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [9, 11, 13], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x210000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3], [(7, 5), (7, 4), (7, 3), (7, 2), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2019
