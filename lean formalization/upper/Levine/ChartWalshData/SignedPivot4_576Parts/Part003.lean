import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_576Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 576) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_576


namespace Levine.ChartWalshPrice.SignedPivot4_576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_576


namespace Levine.ChartWalshPrice.SignedPivot4_576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 576 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_576


namespace Levine.ChartWalshPrice.SignedPivot4_576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 24
      | 4 => 26
      | 10 => 28
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 30
      | 4 => 32
      | 6 => 34
      | 8 => 36
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 38
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 40
      | 4 => 42
      | 6 => 44
      | 8 => 46
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 10 => 48
      | 12 => 49
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 6 => 50
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 12 => 52
      | 14 => 54
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 56
      | 4 => 57
      | 6 => 58
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x3f0000003d0000003e0000003c0000000000000040] (j % 7)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 4 => 66
      | 6 => 68
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 70
      | 4 => 71
      | 6 => 72
      | 8 => 74
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 133 => 2
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 56 => 4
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

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 216 => 6
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 120 => 8
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 133 => 10
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 115 => 12
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 133 => 14
      | 143 => 16
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 88 => 18
      | 93 => 20
      | 131 => 19
      | 179 => 21
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 133 => 22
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

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [15, 11, 16, 8], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [15, 0, 16, 17, 18], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [15, 1, 16, 19, 20], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [15, 0, 16, 17, 21], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [15, 3, 16, 22, 23], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [15, 1, 16, 18], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [15, 1, 16], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [15, 11, 16, 17, 21], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [15, 11], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [15, 1, 16, 24, 25], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [15, 0, 2, 18, 21], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 15, 16, 8, 17, 18, 19, 20], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 21, 8, 22, 16, 23, 24], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 22, 25, 21, 18, 9, 26, 27, 23, 2], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 15, 21, 28, 22, 29], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 17, 16, 22, 23, 25, 9, 10], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 15, 16, 22, 17, 30, 31, 25], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 15, 21, 11, 32, 33, 25], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 32, 16, 8, 28, 11, 17, 34, 12], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 21, 35, 23, 18, 36, 37, 9, 11, 27, 38, 39], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [11, 15, 21, 35, 1, 40, 9], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1, 37, 36, 11, 26, 31, 0, 6], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [21, 1, 16, 33, 22, 0, 13], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [1, 21, 8, 35, 41, 37], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 15, 16, 17, 11, 23, 4, 9, 25], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 37, 25, 8, 35, 9], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1, 37, 16, 8, 35, 17, 42, 43, 44], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 37, 21, 35, 8, 45, 36, 41, 32], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 37, 36, 21, 31, 35, 46], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 21, 22, 45, 41, 36, 23, 47], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1, 37, 36, 21, 11, 31, 35, 48], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [37, 36, 21, 49, 9, 50, 42, 14, 51, 52], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 15, 35, 21, 49, 0, 14, 41, 51], addr43⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [11, 22, 16, 1, 21, 33, 53, 0], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [15, 0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 15], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 15], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 15], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 1, 15, 2], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [1, 15, 0, 2, 16, 3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1, 0, 17, 4, 16], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1, 15, 5, 0], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [17, 16, 0, 3, 6], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [1, 7, 16, 18], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [1, 17, 0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x4d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_576
