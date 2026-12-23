import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1726Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1726


namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1726 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1726


namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => match j with
      | 11 => 8
      | _ => 0

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 14 => 10
      | 19 => 12
      | 21 => 14
      | 28 => 16
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => readGuide #[0x1b0000001800000000000000000000000000000016000000140000001c00000012000000000000001a00000019] (j % 14)

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => readGuide #[0x220000002000000026000000240000001e000000000000002300000000] (j % 8)

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 14 => 40
      | 24 => 41
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => match j with
      | 200 => 2
      | 222 => 3
      | _ => 0

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => match j with
      | 668 => 4
      | _ => 0

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

def addr40 : ℕ → ℕ := fun j => match j with
      | 461 => 6
      | _ => 0

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 14], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 14], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 14], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 14], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 14], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 14], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0], addr7⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 14], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0, 14, 15, 16, 17], addr10⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 14], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 14], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 14], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 15], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 14], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 15, 2], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 16, 8, 17, 5, 18], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 16, 19, 5, 20, 21], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 16, 9, 22, 20, 23, 24], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 16, 9, 8, 3], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 16, 20, 11, 8, 25], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 16, 8, 21, 5, 26, 2], addr25⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 16, 9, 3], addr27⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 16, 21, 2, 18], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 16, 11, 27, 9, 20, 28, 5, 25], addr31⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 14, 15], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 16, 9, 3, 8, 12], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 16, 21, 2, 27, 26, 23], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 14], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 14], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 16, 9, 21, 8, 29, 2], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 16, 30, 4, 5, 20, 31, 28, 8, 32], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 16], addr41⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 14], addr43⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 16, 2, 3, 4, 13], addr45⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 14, 15, 1], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 14, 15, 2, 16, 17, 3], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 15, 4], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [2, 16, 0, 17, 18, 3, 14], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [2, 14, 0, 18, 19, 5, 6], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 15, 16, 20, 7], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 16, 15, 2, 8, 5, 20], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 15, 16, 2, 4, 21], addr59⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 15, 4], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 15, 16, 22, 17, 9, 10], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 0, 2, 3], [(8, 7), (6, 7), (5, 7), (3, 1), (3, 0), (1, 3), (1, 0), (3, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1726


namespace Levine.ChartWalshPrice.SignedPivot5_1726

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1726 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1726
