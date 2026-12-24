import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4071Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4071) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4071 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 18
      | 12 => 19
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 48
      | 12 => 49
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 4 => 60
      | 12 => 61
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 0 => 72
      | 4 => 30
      | 8 => 84
      | 12 => 31
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 6
      | 8 => 96
      | 12 => 8
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 108
      | 8 => 12294
      | 12 => 110
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 120
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 84 => 12
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 119 => 24
      | 255 => 25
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
      | 65 => 36
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [14, 13], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [14, 4], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [14, 5, 1], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [14, 0], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [14], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [14, 8], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [14, 8], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [14, 4, 1], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [14, 1, 15], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1, 14, 2, 15, 3, 4, 16, 17], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 18, 19, 20, 21, 22, 23, 24], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 14, 1, 25, 2, 5, 26, 27, 28, 6], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 14, 29, 25, 2, 5, 18, 30, 19], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 1, 14, 4, 3, 2, 22], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 4, 14, 22, 7, 8, 24, 31, 32], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 14, 22, 21, 33, 1, 25, 15, 23], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 14, 34, 5, 26, 4, 27, 28], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 14, 34, 18, 30, 4, 35, 36, 9, 37], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 34, 18, 7, 19, 29, 4, 21, 22, 23], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 4, 14, 22, 8, 15, 2, 34, 26], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 34, 14, 38, 17, 3, 1, 2, 6, 39, 4], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 14, 34, 29, 15, 3, 22, 10, 1, 40, 41], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 14, 29, 19, 42, 2, 1], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 34, 14, 16, 22, 25, 43, 38, 11], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 34, 14, 11, 29, 44, 1, 7], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 34, 14, 25, 22, 45, 2, 33, 17, 12], addr45⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x850000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 6), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4071
