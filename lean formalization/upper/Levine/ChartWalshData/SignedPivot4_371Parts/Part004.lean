import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_371Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_371

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_371


namespace Levine.ChartWalshPrice.SignedPivot4_371

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 371 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_371


namespace Levine.ChartWalshPrice.SignedPivot4_371

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x500000004c0000004e0000004a0000000000000052] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 84
      | 4 => 86
      | 10 => 85
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 88
      | 14 => 90
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 2 => 92
      | 10 => 93
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 94
      | 4 => 96
      | 10 => 98
      | 14 => 100
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 8 => 102
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 104
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 10 => 106
      | 12 => 108
      | 14 => 110
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 112
      | 4 => 114
      | 10 => 113
      | 12 => 116
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 118
      | 4 => 120
      | 10 => 119
      | 12 => 122
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 172 => 2
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 177 => 4
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 28 => 6
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 29 => 8
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x160000000000000000000000000000001400000000000000120000000c00000000000000000000000a00000018000000100000000e00000000000000000000000000000000] (j % 20)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 27 => 26
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 27 => 28
      | 35 => 30
      | 241 => 32
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 27 => 34
      | 171 => 36
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 81 => 38
      | 84 => 40
      | 186 => 42
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 21 => 44
      | 26 => 46
      | 161 => 48
      | 171 => 50
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 29 => 52
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 145 => 54
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => readGuide #[0x40000000000000003a000000380000003e000000000000003c00000000] (j % 8)

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => readGuide #[0x470000004400000000000000480000004600000000000000450000004200000043] (j % 9)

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
  | 1 => ⟨4, some ⟨scheme1, [16, 1, 17], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [16, 0, 17, 18, 19], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [16, 5, 17, 20, 21], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [16, 0, 17], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [16, 1, 17, 20, 21], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [16, 1, 14, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [16, 1, 17, 21], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [16, 5, 17, 20, 21], addr10⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [16, 0, 17], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [16, 5, 17, 18], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [16, 5, 17, 18], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 16, 17, 18, 19, 20, 21, 22], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 16, 23, 24, 25, 20, 26, 27, 28, 29, 30], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 16, 21, 17, 31], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 16, 23, 32, 29, 33, 3, 25], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 16, 1, 23, 34, 35, 36, 19, 37], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 16, 27, 38, 20, 23, 39, 5, 35, 40, 41, 42, 43, 44], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 16, 27, 23, 38, 30, 45, 46, 37, 19, 47], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 16, 27, 23, 1, 29, 26], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 16, 27, 23, 38, 48, 49, 50, 51], addr26⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 16, 38, 34, 20, 1, 27, 25, 5, 29, 46, 39, 49, 52, 53], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 16, 38, 39, 23, 1, 27, 30, 46, 47, 52, 49, 11, 54, 55], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 16, 17, 49, 39, 38, 56, 19, 27, 53, 57, 58, 59, 60], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 16, 39, 38, 1, 27, 21, 17, 61, 49, 12, 62, 63, 64], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 16, 23, 38, 65, 49, 35, 37, 48, 13, 66], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 16, 39, 32, 57, 37, 62, 67, 68, 59, 69], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 16, 66, 37, 70, 1, 23, 24, 32], addr35⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 16, 52, 38, 57, 20, 1, 62, 71, 72, 5, 26, 63, 17, 66, 73, 74], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 16, 27, 17, 14, 37, 49, 28, 40, 48], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 16, 1, 68, 41, 49, 15, 26, 27], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 16, 70, 75, 47, 25, 49, 15, 30, 34, 76, 77, 78], addr40⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 16, 46, 68, 38, 17, 19, 20, 79, 1, 72, 62, 57, 27, 80, 81], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 16, 17, 27, 67, 28], addr43⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 16, 52, 17, 18, 19, 81, 82, 80, 63, 20, 22, 83, 84], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 16, 17], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [1, 18, 2, 19, 0, 3, 20], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1, 18, 0, 21], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1, 18, 4, 16, 5, 22, 23, 6], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [1, 18, 23, 0, 7, 24, 25, 8], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 18, 1, 26], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [23, 18, 26, 0, 24, 25], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1, 18, 0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 18, 5, 26, 0, 23, 27, 28, 29, 30], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1, 0, 18, 3, 31, 9, 32], addr60⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [1, 18, 4, 5, 10, 6, 22], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x7d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(7, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_371


namespace Levine.ChartWalshPrice.SignedPivot4_371

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 371 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_371
