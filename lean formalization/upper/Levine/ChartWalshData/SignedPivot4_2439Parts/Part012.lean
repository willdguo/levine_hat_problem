import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2439Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2439) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2439 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 8212
      | 10 => 8213
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 8
      | 6 => 16388
      | 10 => 9
      | 13 => 16389
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 16
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x30000000280000203c00000020000020040000600c0000001800000000] (j % 8)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 6 => 8236
      | 12 => 56
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x48000020340000200c000000400000000000000050] (j % 7)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 1 => 88
      | 6 => 96
      | 7 => 8228
      | 10 => 89
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x6014000000700000400c000020440000006800000078000060040000201c00000000] (j % 9)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 22 => 4
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [6, 0, 7, 8, 9, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [6, 0, 7, 8], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 6, 9, 10, 11], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [6, 0], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 6, 9, 12], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [6, 3, 0, 9, 11], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [6, 0, 8, 10], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [6, 0], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 6, 1, 7, 8, 9], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 8, 1, 3, 10, 11], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 6, 1, 8, 12, 13], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 8, 1, 12, 3, 14, 10, 6], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 6, 1, 3, 8], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 6, 15, 3], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 6, 15, 3, 1], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 1, 8, 15, 7], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 8, 15, 16, 1, 3], addr26⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 8, 1, 13, 4], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 6, 3, 1, 17, 18], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 6, 3, 10, 17, 1, 8, 19], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 8, 17, 4, 18], addr32⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 6, 20, 21, 1], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 6, 22, 20, 5, 23], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 8, 20, 1, 6, 3, 24], addr43⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 6, 7, 8], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 7, 2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [3], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 7, 9], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 1, 6], addr58⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2, 1, 0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x80050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(7, 5), (7, 4), (7, 2), (5, 4), (4, 5), (5, 4), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2439
