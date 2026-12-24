import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2786Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2786) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2786 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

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
      | 3 => 8
      | 4 => 4098
      | 12 => 12
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 16
      | 4 => 8194
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 8 => 20
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 4102
      | 7 => 24
      | 8 => 28
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 0 => 8198
      | 6 => 32
      | 7 => 36
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 40
      | 8 => 44
      | 12 => 48
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 0 => 52
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 6 => 56
      | 8 => 60
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 64
      | 12 => 68
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 74 => 2
      | 77 => 6
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 73 => 10
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 164 => 14
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 73 => 4
      | _ => 0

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
      | 251 => 18
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1, 9, 10, 11], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [9, 12, 3, 8, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [9, 0, 12], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [9, 0, 12, 14, 15], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [9, 4, 1], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [9, 3, 11, 15, 16, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [9, 2, 15, 18, 19], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [9, 15, 3, 17, 18], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [9, 2, 12, 20], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [9, 3, 15, 14], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [9, 2, 7, 12, 21], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 1, 10, 11, 12, 2, 13], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 9, 14, 1, 10, 3, 13, 2, 15, 16, 17], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 9, 14, 13, 1, 18], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 14, 9, 4, 1, 19, 16, 12, 20], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 9, 1, 14, 21], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 14, 0, 9, 22, 23, 13, 5, 6, 24, 25], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [14, 10, 2, 22, 3, 4, 23, 1, 13, 9, 7, 26, 27], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 14, 1, 22, 9, 23, 10, 6, 2, 13, 28, 29], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 14, 2, 13, 10, 1, 5, 30, 31, 27], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 14, 22, 10, 2, 13, 23, 1, 27, 3, 17], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 14, 1, 23, 13, 10, 32, 33, 34], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 14, 22, 1, 10, 3, 13, 16, 35, 36], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 14, 22, 1, 23, 28, 13], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 14, 22, 9, 23, 3, 37, 1, 31], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 14, 13, 22, 31, 9, 4], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 14, 1, 22, 23, 7, 10, 31], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 23, 7, 14, 1, 10, 22, 37, 3, 4, 2, 19], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 23, 9, 1, 13, 33, 37, 22, 7], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 14, 22, 10, 2, 27, 38, 1, 30], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 14, 1, 22, 23, 31, 39, 2, 32], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 23, 22, 37, 4, 40, 9], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 22, 1, 9, 23, 2, 28, 41, 31], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 14, 22, 23, 1, 9, 42, 43, 39, 40], addr45⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x490000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2786
