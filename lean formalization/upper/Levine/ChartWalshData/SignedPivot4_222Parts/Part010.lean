import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_222Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_222

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xd0000000c000000000000000000000000000000000000000b000000000000000a000000090000000e] (j % 12)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x1200000011000000100000000f00000013] (j % 6)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 20
      | 9 => 21
      | 10 => 22
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 23
      | 2 => 24
      | 9 => 25
      | 10 => 26
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x1e0000001d0000001c000000000000001b0000001f] (j % 6)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x2600000025000000240000000000000000000000000000002300000022000000210000002000000027] (j % 12)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 1 => 40
      | 4 => 41
      | 9 => 42
      | 10 => 43
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x31000000300000002f0000000000000000000000000000002e000000000000002d0000002c00000032] (j % 12)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x37000000000000000000000000000000360000003500000000000000340000003300000038] (j % 10)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x3f000000000000003e0000003d000000000000003c00000000000000000000003b000000000000003a0000003900000040] (j % 14)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x47000000000000004600000045000000000000000000000000000000000000004400000000000000430000004200000041] (j % 13)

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

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 248 => 1
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 7 => 2
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 139 => 3
      | 187 => 4
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 3 => 5
      | 51 => 6
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 119 => 7
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 127 => 8
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [15, 5, 16, 17, 18, 19, 20], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [8, 15, 18, 19, 20, 21, 22], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [13, 15, 23, 24, 25, 26], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [3, 15, 20, 10, 27, 28, 29], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [8, 28, 15, 23, 24, 26, 14], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [28, 7, 15, 23, 24, 26], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [6, 15, 28, 29, 19, 30, 31], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [15, 23, 14, 28, 19, 32], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [8, 28, 25, 33, 34, 35], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [28, 4, 22, 36], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [15, 23, 14, 16, 28, 24], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 15, 5, 16, 17], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [15, 5, 3, 18, 19], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [15, 0, 6, 20, 21, 3], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [15, 6, 21, 5, 7, 8, 22], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [15, 0, 3, 8], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [15, 5], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [15, 0, 21, 5, 6, 20], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [15, 0, 16, 23, 5, 24, 25], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [15, 6, 23, 26, 27], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [15, 5], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [15, 6, 28, 17, 9], addr26⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [15, 0, 4, 28, 10, 29], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [15, 5, 1, 20], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [15, 6, 21, 11, 30], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [15, 6, 12, 30, 13], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [15, 0, 31, 20, 32], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [15, 0, 33], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [15, 12, 33], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [15, 6, 31, 20, 21, 22, 34], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [15, 5, 20, 35, 6, 30], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [15, 12, 20, 36, 4], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [15, 12, 33, 28], addr43⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [15, 12], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 15, 16, 17, 18, 1, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 16, 18, 19, 2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 15, 1, 16, 20, 21], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 15, 16, 22, 23], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 16, 1, 15, 3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 16, 1, 20, 4], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 16, 1, 22], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 16, 19, 1], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 16, 23, 1, 20, 15], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 16, 1, 19], addr60⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 16, 20, 24, 1, 18, 23], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x490000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(7, 3), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_222

namespace Levine.ChartWalshPrice.SignedPivot4_222

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 222 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_222
