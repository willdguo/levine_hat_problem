import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_53Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_53

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_53


namespace Levine.ChartWalshPrice.SignedPivot4_53

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 53 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_53


namespace Levine.ChartWalshPrice.SignedPivot4_53

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x220000002100000020000000000000001f000000240000001e0000001d00000023] (j % 10)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x2a0000000000000029000000000000002800000000000000270000000000000026000000250000002b] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 44
      | 4 => 45
      | 6 => 46
      | 10 => 47
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x320000000000000033000000310000003000000034] (j % 6)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 1 => 53
      | 5 => 54
      | 9 => 55
      | 12 => 56
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x3e000000000000003d0000003c00000000000000000000000000000000000000000000003b0000003a000000390000003f] (j % 14)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x46000000000000004500000044000000000000000000000000000000430000000000000042000000410000004000000047] (j % 14)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x4b0000004a00000049000000480000004c] (j % 6)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 2 => 77
      | 9 => 78
      | 10 => 79
      | 12 => 80
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x570000000000000056000000000000000000000055000000000000000000000000000000000000005400000000000000530000005200000051] (j % 15)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x5f000000000000005e00000000000000000000005d000000000000000000000000000000000000005c0000005b0000005a0000005900000058] (j % 15)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 104 => 1
      | 129 => 2
      | _ => 0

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

def addr22 : ℕ → ℕ := fun j => match j with
      | 56 => 3
      | 104 => 4
      | 184 => 5
      | 232 => 6
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0x90000000a00000000000000080000000000000000000000000000000b00000007] (j % 11)

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 102 => 12
      | 119 => 13
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => readGuide #[0x11000000100000000e000000130000000f0000001200000000000000000000000000000000] (j % 10)

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 3 => 20
      | 5 => 21
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 3 => 22
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 3 => 23
      | 5 => 24
      | 6 => 25
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 247 => 26
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 247 => 27
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 3 => 28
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

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [15, 2, 4, 14, 16, 17], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [17, 2, 16, 15, 18, 19], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [15, 2, 17, 20, 21], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [15, 6, 16, 22], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [15, 8, 23, 20], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [17, 12, 15, 21], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [17, 4, 15], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [13, 21, 23, 24, 25], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [9, 26, 15, 23, 25], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [15, 21, 2, 23, 27], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [15, 21, 2, 28], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [15, 2, 0, 16, 17, 18], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [15, 6, 8, 19, 2, 16], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [15, 4, 1, 20, 16], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [15, 1, 0, 2], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [15, 4, 0], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [15, 4, 0, 20, 16, 1], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [15, 1, 0, 21], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [15, 0, 9, 22, 18, 23], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [15, 4, 3, 24, 10, 25, 26, 27], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [15, 4, 2, 28, 25], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [15, 3, 2, 16, 29, 28], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [15, 20, 0, 26, 24, 3, 9, 25, 16, 28], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [15, 3, 9, 4, 16, 17, 30, 27, 11, 31, 32], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [15, 4], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [15, 28, 8, 9], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [15, 4, 1, 28, 16], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [15, 4, 19, 20, 9, 32], addr32⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [15, 9, 16, 19, 12, 33], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [15, 4, 9, 19, 17], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [15, 19, 4, 9, 34, 28, 13], addr36⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [15, 4, 26, 6], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [15, 0, 4, 26, 34, 35, 36], addr41⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [15, 4, 6, 34, 26, 35, 37, 38, 39], addr47⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 15, 1, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 15, 16, 3, 4, 5], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 16, 4, 15, 3, 2], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 16, 4, 15, 2, 3], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [4, 16], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [4, 16], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [4, 16], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [2, 15, 4, 1], addr58⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [4, 16], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [4, 16], addr62⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 15, 4, 6, 2, 7], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x610000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2, 1], [(7, 3), (2, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_53


namespace Levine.ChartWalshPrice.SignedPivot4_53

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 53 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_53
