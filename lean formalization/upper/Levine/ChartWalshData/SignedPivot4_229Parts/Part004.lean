import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_229Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_229


namespace Levine.ChartWalshPrice.SignedPivot4_229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 229 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_229


namespace Levine.ChartWalshPrice.SignedPivot4_229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 356
      | 8 => 360
      | 12 => 357
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 364
      | 12 => 365
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 368
      | 8 => 372
      | 12 => 369
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 376
      | 12 => 377
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 4 => 380
      | 12 => 381
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 384
      | 8 => 388
      | 12 => 387
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 392
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 4 => 396
      | 8 => 400
      | 12 => 404
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 4 => 408
      | 12 => 411
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 115 => 4
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0xc000000240000001c000000110000002800000018000000000000000000000008000000190000001400000010000000200000002c000000000000000000000000] (j % 20)

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 71 => 48
      | 166 => 52
      | 207 => 49
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 207 => 56
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => readGuide #[0x3e0000000000000040000000420000003f0000003d0000003c] (j % 7)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0x5400000000000000480000004400000050000000000000004c00000000] (j % 8)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => readGuide #[0x64000000000000006800000000000000600000005800000000000000000000005c000000000000000000000000000000000000005a00000000000000000000000000000059000000000000000000000062000000000000006a0000006c000000630000005b00000000] (j % 28)

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0xac00000000000000000000000000000094000000a800000000000000000000000000000000000000a400000000000000000000000000000000000000000000009000000000000000a000000000000000000000008c00000000000000000000009c00000000000000000000008800000000000000000000000000000000000000000000000000000098000000bc00000074000000b800000000000000000000000000000000000000000000007000000000000000b400000000000000840000000000000000000000800000000000000000000000000000000000000000000000000000007c0000000000000000000000b000000000000000780000000000000000] (j % 67)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 52 => 192
      | 59 => 196
      | 179 => 200
      | 220 => 204
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0xe4000000e800000000000000d0000000dc000000d4000000000000000000000000000000d800000000000000e0] (j % 13)

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 77 => 236
      | 164 => 240
      | 197 => 239
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 56 => 244
      | 212 => 248
      | 220 => 252
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => readGuide #[0x1030000000000000100000000000000000000000104000000000000010c000001140000010800000000000000000000011000000000] (j % 14)

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => readGuide #[0x1280000013c0000000000000130000001240000000000000120000000000000011c0000013800000000000000000000000000000000000000000000000000000140000001340000000000000000000001180000012c0000000000000000] (j % 25)

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => readGuide #[0x14c0000015c0000014900000000000001540000015800000000000000000000000000000145000000000000015100000000000000000000000000000000000001550000014800000160000001500000000000000144] (j % 25)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [10, 7], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [10, 9], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [10, 7], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [10, 9], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [10, 5], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 7], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [10, 7], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [10, 7], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [10, 6], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 10, 11, 12, 13, 0, 14, 15, 5, 16, 17, 18, 19, 20, 21, 22, 23, 24], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 10, 13, 11, 25, 18, 14, 26, 4, 16, 27, 28, 19, 29, 30, 31, 32, 33, 34], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 10, 1, 14, 5, 11, 26, 35, 16, 36, 25, 6, 37, 38, 39, 40, 41, 42], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 10, 5, 18, 13, 14, 0, 2, 36, 21, 12], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 10, 13, 14, 39, 18, 16, 37, 43, 44, 0, 45, 46, 47, 19, 48, 49, 50, 51], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 10, 52, 0, 13, 31, 11, 53, 54, 55, 56, 48, 45, 16, 15, 43], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 10, 13, 14, 48, 18, 16, 5, 57], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1, 45, 14, 10, 0, 13, 56, 12, 48, 18, 58, 59, 5, 19, 46, 60], addr26⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 10, 1, 52, 37, 48, 53, 47, 61, 62, 2, 63, 64, 29, 65, 66, 67], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 10, 52, 45, 6, 48, 68, 18, 54, 69, 70, 31, 47, 58, 65, 26, 7, 71], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [10, 45, 1, 52, 72, 5, 58, 68, 73, 26, 8, 74, 75, 76, 77, 78, 79], addr31⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 10, 14, 13, 53, 11, 6, 80, 81, 50, 18, 19, 76, 47], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 10, 82, 81, 25, 5, 83, 52, 80, 61, 37, 13, 24, 84, 85], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 10, 14, 5, 45, 11, 80, 1, 81, 86, 87, 38, 22, 88], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 10, 12, 1, 11, 71, 6, 2, 25, 37, 80, 81, 89, 51, 90, 91], addr37⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 10, 14, 12, 92, 11, 93, 1, 4, 94, 37, 80, 81, 95], addr43⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [10, 18, 1, 12, 68, 52, 9, 5, 73, 44, 90, 37, 58, 71, 60], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [10, 0, 11, 12], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 10, 11, 1, 12], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1, 10, 0, 12, 2, 13, 14], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1, 10, 2, 12, 11, 15, 16], addr54⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 10, 1, 12], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 10, 2], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 10, 0, 17, 18], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1, 10, 0, 18, 12], addr60⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [1, 10, 0, 18, 12, 3, 4, 19], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x19d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 6), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_229


namespace Levine.ChartWalshPrice.SignedPivot4_229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 229 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_229
