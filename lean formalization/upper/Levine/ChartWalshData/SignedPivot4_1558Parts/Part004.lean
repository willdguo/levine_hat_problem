import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1558Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1558


namespace Levine.ChartWalshPrice.SignedPivot4_1558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1558 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1558


namespace Levine.ChartWalshPrice.SignedPivot4_1558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 56
      | 10 => 58
      | 12 => 57
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 60
      | 8 => 62
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 8 => 64
      | 10 => 66
      | 12 => 68
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 70
      | 4 => 72
      | 8 => 74
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 76
      | 8 => 78
      | 10 => 80
      | 12 => 77
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 82
      | 4 => 84
      | 8 => 86
      | 12 => 85
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 0 => 88
      | 4 => 90
      | 10 => 92
      | 12 => 91
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 94
      | 4 => 96
      | 10 => 98
      | 12 => 100
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 102
      | 12 => 104
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 8 => 106
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 108
      | 12 => 110
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 25 => 2
      | 110 => 4
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 67 => 6
      | 71 => 8
      | 115 => 10
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 35 => 12
      | 134 => 14
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 35 => 16
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 120 => 18
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 35 => 20
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 88 => 22
      | 216 => 24
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 18 => 26
      | 50 => 27
      | 120 => 28
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 35 => 30
      | 69 => 32
      | 116 => 34
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 50 => 36
      | 56 => 38
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => readGuide #[0x2f0000000000000000000000000000000000000000000000000000000000000032000000000000002a000000000000002c0000000000000000000000000000000000000000000000280000003000000000000000000000002b000000000000002e000000000000002900000000] (j % 28)

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 29 => 52
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 88 => 54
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
  | 1 => ⟨4, some ⟨scheme1, [15, 7], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [15, 16, 8, 2, 17, 18], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [15, 0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [15, 16, 19, 8], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [15, 10], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [15, 16, 8, 6], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [15, 10], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [15, 8, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [15, 11, 16, 20], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [15, 0, 21], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [15, 0, 16, 20, 17], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 15, 7, 16, 17, 18, 19, 20, 21, 8, 9], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 15, 22, 10, 17, 23, 7, 24, 25, 26, 27], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [24, 0, 1, 19, 28, 29, 7, 25, 17, 30], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 22, 10, 29, 25, 31, 6, 3, 7, 17, 18, 32, 33, 34], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 15, 19, 18, 3, 35, 23, 1, 22, 25, 16], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 22, 15, 10, 19, 35, 24, 20, 36, 37, 11, 38, 39], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 15, 19, 18, 25, 7, 28, 29, 20, 36, 33, 12, 40, 41], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [7, 18, 19, 25, 0, 15, 42, 43, 11, 44, 17, 35, 33, 45, 46], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 38, 17, 25, 7, 19, 18, 47, 28, 13, 14, 36, 43, 39, 48, 49], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 15, 11, 19, 18, 35, 50, 7, 25], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 15, 19, 18, 38, 51, 28, 9, 25, 3, 6, 43, 24], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [24, 0, 38, 15, 11, 17, 52], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 15, 19, 11, 38, 36, 53, 18, 51, 8], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 22, 19, 24, 1, 28, 54, 13, 3, 55, 56, 23, 57, 58], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 22, 24, 11, 10, 35, 28, 42, 59], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 22, 17, 24, 13, 28, 36, 6, 7, 19, 55, 60, 61, 62, 63], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 22, 19, 10, 17, 24, 64, 3, 65, 7, 61, 35], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 22, 25, 24, 10, 19, 55, 64, 6, 18, 28, 34, 66, 14, 43, 47, 67, 68, 69, 70], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [24, 0, 11, 19, 23, 25, 71, 2, 4], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [24, 0, 19, 60, 7, 6, 61, 28, 11, 25, 20], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 18, 19, 6, 25, 24, 64, 7, 28, 3, 40, 9, 14, 59, 72, 73, 74], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 19, 24, 7, 25, 35, 55, 68, 75, 76, 9, 6, 10, 45, 51, 54, 37, 77, 78], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [24, 7, 79, 60, 0, 29, 77, 80], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 15, 1, 16, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 17, 1, 16, 3, 18], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 16, 1, 17, 2, 4, 5], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 19, 4, 6, 16, 17, 7], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [16, 1, 2, 6], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 17, 6, 20, 16, 2, 3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [7, 19, 1, 17, 0, 16, 6], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [3, 4, 17, 16, 2], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [7, 19, 2, 16, 0, 20], addr59⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [17, 0, 1, 4, 20], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 2, 20, 16, 6, 17], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x710000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0], [(7, 6), (2, 3), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1558


namespace Levine.ChartWalshPrice.SignedPivot4_1558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1558 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1558
