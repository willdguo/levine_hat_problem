import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_437Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 437) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 437 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xc00000000000000000000000000000000000000000000000b4000000a80000009c00000090000000cc] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 216
      | 4 => 228
      | 10 => 218
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0xf2000000fc000000f00000011400000108] (j % 6)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x150000001440000012c00000000000001200000013800000000] (j % 8)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x17400000180000001680000015c0000016a] (j % 5)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 1 => 396
      | 5 => 408
      | 10 => 420
      | 14 => 432
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x1ca000001d4000000000000000000000000000000000000000000000000000001c8000001e0000001bc] (j % 11)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x1fa00000204000000000000000000000000000000000000000000000000000001f800000210000001ec] (j % 11)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 205 => 12
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 216 => 24
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 45 => 36
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 119 => 48
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 166 => 60
      | 216 => 6
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 5 => 18
      | 141 => 72
      | 216 => 19
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 156 => 84
      | 173 => 96
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 114 => 108
      | 175 => 109
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 9 => 120
      | 238 => 132
      | _ => 0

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

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [6, 0, 7, 8], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [6, 5, 8, 9], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [6, 0, 8, 7, 10], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [6, 0, 11, 12], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [6, 0, 8], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [6, 1, 9, 8, 13], addr8⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [6, 0, 12, 9], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [6, 14, 3, 0, 15], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 6, 7, 8, 9, 10], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 6, 7, 5, 11, 9, 8, 12, 13, 14, 15], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 6, 7, 5, 11], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 6, 7, 9, 5, 8, 16, 17], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 6, 7, 18, 19, 20, 21, 22, 23, 12, 11, 24, 25], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 6, 18, 26, 27, 14, 8, 28, 29, 30], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 6, 9, 26, 14, 31, 12, 8, 5], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [6, 22, 31, 23, 0, 11], addr26⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [1, 6, 22, 12, 5, 31, 11, 9], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 6, 31, 5, 9, 16, 30, 17], addr34⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 9, 6, 7, 14, 23, 19], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 6, 5, 31, 11, 9, 18, 32, 22], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 6, 3, 7, 9, 29, 1, 26, 33, 34, 35, 36, 37], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 6, 5, 9, 38, 39, 14, 26, 40], addr40⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 9, 6, 3, 22, 31, 21, 19, 41], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 6, 5, 7, 26, 22, 12, 18, 39], addr43⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [6, 1, 7, 2, 8, 3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 3, 7, 9, 2, 1, 4, 6], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [3, 1, 10], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 5, 10, 7, 8, 9, 11], addr58⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [1, 3, 12], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x21d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(7, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_437
