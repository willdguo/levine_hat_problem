import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_227Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x8000000070000000000000000000000000000000000000006000000000000000500000004000004018] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 144
      | 9 => 160
      | 10 => 176
      | 12 => 145
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0xc0000000c1000000f0000000e0000000d0] (j % 9)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x141000000000000015000000000000000000000000000000000000000000000014000000130000001200000011000000100] (j % 13)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x1800000000000000000000000000000017000000171000001600000000000000190] (j % 9)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 2 => 416
      | 4 => 432
      | 5 => 448
      | 10 => 464
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x201000002000000021000000000000001f0000001e0] (j % 7)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x2500000024000000000000002700000023000004008000000000000022000000260] (j % 9)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 60 => 88
      | 67 => 89
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 60 => 8
      | 195 => 10
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 52 => 184
      | 116 => 152
      | 195 => 187
      | 207 => 155
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 243 => 24
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 179 => 16
      | 226 => 168
      | 243 => 104
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 63 => 120
      | 243 => 40
      | 244 => 200
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => readGuide #[0x310000000000000039000000000000002000000000000000480000000000000000000000000000000000000088000000000000000000000000000000000000003800000000000000000000000000000000000000000000003000000000000000000000008900000000000000000000000000000021000000000000004900000000] (j % 33)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [13, 0, 14, 15, 16], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [16, 2, 15, 17, 18, 19], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [16, 8, 17, 18, 15], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [16, 12, 20, 21, 22], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [18, 12, 20, 16, 23, 24, 25, 26, 27], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [13, 0, 20, 26, 27, 28, 29], addr9⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [18, 20, 26, 1, 14, 30, 31], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [13, 27, 12, 32, 33], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 13, 14, 4, 15, 5], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 13, 14, 6, 7, 8, 16], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [13, 0, 14, 17, 16], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 13, 16, 17, 8, 2], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 13, 14, 15, 18, 19, 20, 21, 22, 23], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 15, 19, 21], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [19, 0, 14, 18, 16, 24, 20, 25], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 13, 14, 26, 27, 25, 28], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [19, 0, 14, 18, 20, 29, 9, 22, 10, 30, 31, 32, 33], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 19, 14, 8, 21, 13, 29, 6, 16, 11, 34, 35, 36, 37], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 19, 14, 17, 38, 13, 11, 29, 34, 36, 39, 40, 41], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [19, 0, 26, 14, 38, 29, 22, 32, 33, 12, 42, 43], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 19, 14, 18, 44, 45, 8, 20, 46], addr33⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [19, 0, 14, 18, 39, 38, 13, 46, 45, 16, 25], addr36⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 19, 14, 18, 8, 38, 16, 17], addr41⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [19, 0, 14, 16, 3, 29, 47, 48, 49, 50, 51], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 13, 14, 15, 16, 17], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 16, 18, 13, 15, 19], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 13, 20, 21, 22, 23, 16, 1], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 13, 20, 19, 23, 15, 17], addr54⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 22, 13, 24, 23, 25, 16, 15, 26], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 13], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 13, 27, 21, 23, 28, 29, 2], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 13, 30, 19, 23, 28, 3, 16], addr60⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2810000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 6), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 227 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3], [(2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 227 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1], [(7, 6), (2, 3), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 227 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_227
