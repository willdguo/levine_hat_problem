import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1588Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1588) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1588 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 24604
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 6 => 24588
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 12 => 40
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 24580
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 32772
      | 2 => 24596
      | 6 => 32780
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 48
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 56
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 64
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 72
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x5c000000000000000000000014000020040000000400000000000000000000000000000000000020140000001c00000000] (j % 13)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 67 => 8204
      | 71 => 8236
      | 119 => 36
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => readGuide #[0x3c0000203c000000000000203400000034000000080000000000000000] (j % 11)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 116 => 8220
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 18 => 12
      | 48 => 84
      | 176 => 85
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 244 => 8228
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 178 => 44
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => readGuide #[0x18000000000000000000004004000000200000000000000000000000640000001000000065] (j % 10)

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 80 => 68
      | 114 => 76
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

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [7, 0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [7, 0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [7, 0], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [7, 0], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [7, 0], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [7, 0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [7, 0], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [7, 0], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [7, 0], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [7, 0], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 7, 8, 9, 10], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 7, 11, 4, 12], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 7, 13, 9, 4, 14, 15, 16], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 7, 4, 13, 14, 17, 9, 18, 16, 19], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 7, 11, 12, 14], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 7, 12, 20, 9], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 7, 12, 13, 1, 14, 19, 21, 22], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 7, 20, 12, 23], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 7, 8, 24, 25], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 23, 26, 17, 27], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 23, 13, 7, 28], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 23, 8, 27, 7], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 23, 28, 8, 10], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 7, 4, 11, 13], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 7, 14, 8, 29, 30, 4, 13], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 7, 4, 14, 31, 16, 9, 17, 32, 33], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 7, 14, 4, 8, 34, 21], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 23, 30, 14, 35, 36, 9], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 7, 9, 19, 14], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 23, 1, 37, 9, 38, 35, 5, 39, 7, 40], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 37, 12, 4, 9, 7, 41, 16, 14], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 7, 14, 37, 33, 42, 28], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 37, 14, 4, 9, 43, 44, 40, 18, 16, 6, 45], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 7, 8, 1, 9], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 2, 1], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [3], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 1, 8, 10, 3], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 8, 4], addr59⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 2, 4], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x7]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0], [(7, 3), (2, 3), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1588
