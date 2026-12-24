import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_5019Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 5019 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 2
      | 11 => 4098
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 3 => 8194
      | 8 => 4
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 8
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 5 => 12
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 10 => 16
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 13 => 20
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 1 => 24
      | 10 => 28
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 15 => 32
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

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [6, 0, 7, 8], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2, 6, 8, 9, 10], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [6, 0, 10, 5, 11], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 6, 7, 3, 12], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0, 6, 5, 7, 13], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0, 7, 6, 3, 14], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 6, 5, 7, 13], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [6, 5, 15, 7], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [6, 3, 15, 9, 16], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 6, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 6, 3, 4], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 6, 7], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 6, 7], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 6, 8], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 6, 3, 7], addr23⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 6, 8], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 6, 4, 9], addr27⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 6, 1], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 6, 4, 8, 9], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 6, 1], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 6, 5], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 6, 8], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 6, 7, 4], addr39⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 6, 8], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 6, 7, 3], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 6, 1], addr43⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 1], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 1], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 1], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 1], addr58⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 1], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x250000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 5), (6, 7), (6, 4), (6, 2), (5, 7), (5, 4), (5, 2), (7, 5), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 5019 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(7, 5), (7, 2), (7, 1), (7, 0), (5, 7), (5, 4), (5, 1), (5, 0), (7, 5), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5019
