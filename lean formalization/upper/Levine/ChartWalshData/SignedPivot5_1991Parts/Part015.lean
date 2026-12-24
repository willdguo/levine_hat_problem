import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1991Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1991) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1991


namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1991


namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1991 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1991


namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 19 => 116
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 12 => 120
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 11 => 124
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 11 => 128
      | 21 => 132
      | 23 => 16386
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 21 => 136
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 21 => 140
      | 27 => 144
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 3 => 20482
      | 31 => 148
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => readGuide #[0xa00000009c000070020000000000000098000070060000600200000000] (j % 8)

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 5 => 164
      | 27 => 168
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 25 => 172
      | 31 => 176
      | _ => 0

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

def addr15 : ℕ → ℕ := fun j => match j with
      | 25 => 180
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => readGuide #[0x103e00000000000010120000102a00000000000000000000000000000008000000100000104600001022000000000000000c000010520000000000000000000000000000000000000000] (j % 19)

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => readGuide #[0x101a0000100e00000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000001c0000100a0000105a000000200000100200000000000000000000002c0000000000000000000000000000000000000028000000140000000000000000000000000000000000000000000000000000103600000000000000000000001800000000000000000000000000000000000000000000104a00000000] (j % 44)

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

def addr28 : ℕ → ℕ := fun j => match j with
      | 143 => 8194
      | 356 => 48
      | 890 => 52
      | 986 => 56
      | _ => 0

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

def addr32 : ℕ → ℕ := fun j => readGuide #[0x48000000400000004400000000000000000000003c000000000000300200000000] (j % 9)

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

def addr35 : ℕ → ℕ := fun j => match j with
      | 661 => 76
      | _ => 0

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

def addr36 : ℕ → ℕ := fun j => readGuide #[0x500000100600000000000000000000104e00000000000010320000000000000000000000000000103a00000000] (j % 12)

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

def addr41 : ℕ → ℕ := fun j => readGuide #[0x10260000005800000000000000000000101600000000000000000000000000000000000000540000000000001042000000000000005c] (j % 14)

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

def addr47 : ℕ → ℕ := fun j => readGuide #[0x64000000000000200600000060000000000000000000001056000000680000006c0000102e00000000000000000000000000000000000000000000101e00000070] (j % 18)

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

def addr52 : ℕ → ℕ := fun j => match j with
      | 32292 => 18
      | _ => 0

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

def addr54 : ℕ → ℕ := fun j => match j with
      | 4431 => 2
      | 14692 => 10
      | _ => 0

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

def addr60 : ℕ → ℕ := fun j => match j with
      | 7725 => 4
      | 12838 => 6
      | _ => 0

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

def addr62 : ℕ → ℕ := fun j => match j with
      | 28593 => 14
      | _ => 0

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 14, 15, 16], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 17], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 16, 18, 19], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 19, 16, 20], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 2, 19, 21], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 18, 22, 23], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 22, 19, 24], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 22, 16], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0, 25], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 2, 14, 15, 26], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 18], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 2, 19, 16], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 15, 16], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 19, 16], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 14, 15, 16], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 14, 17, 18], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 15, 2, 18, 16, 19], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 15, 14, 20], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 15, 14, 19, 20], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 15, 14, 21, 22, 23], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 15, 22, 2, 23, 16, 14], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 15, 1, 14], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 15, 24, 20, 2], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 15, 25, 14, 20], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [2, 15, 0, 19, 22, 9, 26, 1, 21, 14, 27, 28, 29, 30], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [2, 0, 26, 19, 20, 31, 21, 32, 29, 22, 33, 1, 16, 34], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [2, 0, 19, 35, 26, 10, 27, 14, 11, 28, 36, 21, 20], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 15, 19, 20, 2], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 15, 14], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 15, 2, 14], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 26, 0, 33, 19, 37, 38, 15, 36, 9, 30, 39, 40, 41], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 14, 19, 2], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 14, 2, 19, 36], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 15, 38, 22, 14], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [2, 0, 22, 7, 26, 8, 36, 20, 19, 14, 12, 9, 27, 13, 42], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 14, 22, 2], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 14, 22, 28, 20, 43], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 14, 17, 22, 2], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 17, 15, 19, 20], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [2, 26, 14, 1, 36, 20, 29, 0, 19, 41, 44, 38, 45, 46, 47, 48], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 15, 18, 22, 2], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 15, 22, 12], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 14, 25, 20], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 14, 15, 2, 16], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 15, 2, 14, 23, 19], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [2, 14, 26, 27, 38, 20, 0, 9, 1, 19, 22, 49], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 19, 22, 14], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 15, 1, 14], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 15, 2, 21, 16, 49], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 1, 14, 15, 16, 2, 3, 17, 18], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 14, 16, 2, 19, 4, 20, 21], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 14, 15, 0, 22, 18, 1, 23, 24, 5, 6, 25, 26], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 2, 14, 22, 15, 7, 27, 1, 8, 28], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [2, 14, 0, 15, 22, 1, 29, 30, 31, 32], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [0], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [2, 0, 14, 15, 22, 9, 20, 6, 33], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [2, 14, 0, 15, 20, 3, 17, 16], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

end Levine.ChartWalshPrice.SignedPivot5_1991
