import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_353Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_353

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x2000000000000000000000000000000000000000000000001e0000001c0000001a00000022] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 10 => 36
      | 14 => 37
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x2f0000002a00000028000000000000002e000000260000002c] (j % 8)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x36000000000000000000000000000000000000000000000034000000320000003000000038] (j % 12)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 1 => 58
      | 10 => 60
      | 14 => 61
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x420000000000000000000000460000004000000000000000000000003e00000044] (j % 9)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x4e00000000000000000000004d0000000000000000000000000000004c0000004a00000048] (j % 10)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 80
      | 6 => 82
      | 9 => 84
      | 12 => 86
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x5e0000000000000000000000620000005c000000000000005a0000005800000060] (j % 9)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x67000000000000006a00000000000000660000006400000068] (j % 9)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x6d0000000000000072000000000000006c000000700000006e] (j % 8)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 139 => 2
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 137 => 4
      | _ => 0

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

def addr29 : ℕ → ℕ := fun j => match j with
      | 133 => 6
      | 152 => 8
      | 213 => 10
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 14 => 12
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 5 => 14
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 24 => 16
      | 168 => 18
      | 213 => 20
      | 232 => 19
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 135 => 22
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => match j with
      | 25 => 24
      | 137 => 25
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

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [45, 12, 10, 46, 47], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [45, 0, 48, 49, 50, 51], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [45, 48, 25, 52, 53, 54, 55], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [45, 39, 47, 56], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [45, 5, 48, 57, 58, 59], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [48, 60, 25, 52, 53, 61, 62], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [61, 25, 56, 45, 60, 62, 63], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [45, 42, 60, 61, 59, 64], addr10⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [61, 60, 25, 50, 65], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [61, 38, 57, 60, 64, 66], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [45, 60, 25, 50, 46, 63, 55], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [45, 3, 20, 46], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [45, 3, 11, 47, 0, 14, 18, 48], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [45, 3, 47, 20], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [45, 23, 47, 5, 14, 26, 27, 28], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [45, 20, 5, 29, 28, 46], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [45, 10, 47, 1, 49, 21, 8, 30, 50, 51, 52], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [45, 3, 24, 49, 31, 32], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [45, 10, 47, 8, 20, 50, 51, 33, 34], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [45, 3, 47, 20, 53, 24, 0, 35], addr26⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [45, 23, 47, 3, 53, 54, 49, 36], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [45, 20, 52, 3, 10, 21, 47, 51, 53, 37, 55], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [45, 3, 47, 10, 37, 16, 51], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [45, 3, 47, 5, 50, 53, 56, 57], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [45, 3, 47, 24, 38, 20, 49, 0], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [45, 3, 47, 39, 50, 53, 54, 0, 51, 52, 40], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [45, 38, 5, 47], addr35⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [45, 3, 47, 51, 53, 10, 38, 50, 41], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [45, 23, 49, 42, 39, 58, 43, 59, 60, 61], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [45, 23, 58, 39, 8, 47, 15, 12, 50, 51, 60, 62, 63], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [45, 23, 58, 39, 60, 59, 63, 64, 65, 66], addr40⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [45, 3, 60, 28, 52, 67, 6, 61, 44], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [45, 38, 58, 39, 67, 22, 47, 60, 68], addr43⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [45, 3, 47, 68, 60, 67], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 45, 1, 2, 46, 3, 47, 48, 4, 5, 6, 49, 50], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 45, 51, 1, 52, 5, 7, 8, 53, 3, 54, 48, 9, 10], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [3, 53, 47, 55, 46, 45, 56, 11, 0, 12, 57, 48, 13, 58, 14, 59], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [3, 45, 47, 15, 52, 53, 5, 12, 60, 16, 6, 17], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 45, 15, 47, 50, 53, 6, 48, 9, 61, 3, 18, 55, 19, 62], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [3, 53, 8, 63, 47, 46, 62, 20, 59, 60], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [20, 53, 5, 64, 14, 65, 21, 48, 16, 45, 55, 62, 66, 22, 67, 2, 47], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [3, 45, 48, 47, 7, 53, 22, 51, 23, 10, 46, 62], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [23, 45, 15, 16, 48, 53, 47, 12, 68, 21, 20, 66, 69], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [20, 53, 48, 14, 3, 24, 0, 70, 45, 64, 63, 71, 5, 15, 46, 57, 25, 72], addr60⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [3, 53, 73, 70, 62, 68, 12, 48, 20, 63, 7, 24], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x750000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(6, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_353

namespace Levine.ChartWalshPrice.SignedPivot4_353

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 353 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_353
