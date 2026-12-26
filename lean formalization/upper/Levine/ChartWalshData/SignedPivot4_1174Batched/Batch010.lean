import Levine.ChartWalshData.SignedPivot4_1174Batched.Batch009

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1174) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1174 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x480000602c0000400c000000000000004000000050000000380000400400000000] (j % 9)

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 88
      | 4 => 89
      | 6 => 32772
      | 7 => 40964
      | _ => 0

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 5 => 49156
      | 10 => 96
      | _ => 0

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 5 => 24588
      | 9 => 16404
      | 10 => 104
      | _ => 0

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => readGuide #[0x8800000000000000800000000000000000000000000000007800006004000000cc00006014000000000000401c00000070] (j % 13)

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => readGuide #[0x603c00000000000000000000009000004024000000d400000000000000a00000601c00000098] (j % 10)

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0xb0000000000000000000000000000000000000c00d000000a90000c00c000000a8000000b100000000] (j % 11)

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0xc000006034000000b8000000c8000040340000402c00000000] (j % 7)

def scheme15 : Scheme 4 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => readGuide #[0xe000006044000000d800000000000000d0000000000000e005000000000000e00400006024000000e1] (j % 12)

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 90 => 4
      | _ => 0

def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 118 => 12
      | 184 => 8
      | _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 118 => 20
      | _ => 0

def scheme21 : Scheme 8 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 118 => 140
      | 246 => 148
      | _ => 0

def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 22 => 28
      | 88 => 16
      | 118 => 156
      | _ => 0

def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr30 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => match j with
      | 116 => 36
      | _ => 0

def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 59 => 24
      | 117 => 44
      | _ => 0

def scheme34 : Scheme 8 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => match j with
      | 59 => 32
      | 117 => 52
      | _ => 0

def scheme35 : Scheme 8 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 39 => 60
      | 117 => 68
      | _ => 0

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => match j with
      | 54 => 76
      | 87 => 84
      | 90 => 92
      | _ => 0

def scheme43 : Scheme 8 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def scheme44 : Scheme 8 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr44 : ℕ → ℕ := fun j => match j with
      | 55 => 164
      | 117 => 100
      | 212 => 108
      | 217 => 172
      | _ => 0

def scheme45 : Scheme 8 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr45 : ℕ → ℕ := fun j => readGuide #[0xb400000000000000300000007500000000000000b50000000000000028000000000000000000000074] (j % 11)

def scheme46 : Scheme 8 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr46 : ℕ → ℕ := fun j => match j with
      | 55 => 8196
      | 117 => 8197
      | _ => 0

def scheme48 : Scheme 8 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 55 => 188
      | 87 => 189
      | 246 => 124
      | _ => 0

def scheme49 : Scheme 8 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => match j with
      | 87 => 132
      | 246 => 196
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [14, 1, 3, 15, 16], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 14, 17, 18], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [1, 14, 19, 13, 20, 21, 22], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [5, 19, 15, 14, 20, 22], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [15, 1, 19], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [15, 1, 19, 23], addr7⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [14, 0, 7, 22, 24], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [22, 1, 15, 24], addr13⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [14, 10, 15, 24], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 14, 15, 16, 1, 17, 18, 2, 19, 20], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 18, 21, 22, 0, 23, 3, 16, 4, 24, 25], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 18, 22, 21, 15, 5, 26, 0, 27, 28], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 21, 18, 0, 5, 17, 29, 14, 26], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 21, 18, 0, 14, 30, 31, 29, 16], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 30, 18, 21, 2, 5, 32, 33, 15, 34, 35], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 30, 15, 29, 32, 26, 36, 37, 0, 34, 16], addr22⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 18, 22, 4, 14, 0, 6, 25], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 18, 25, 30, 16, 5, 38, 7], addr30⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 30, 14, 18, 16, 8, 39, 5, 33], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [1, 18, 21, 5, 40, 0, 32, 6, 41], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 18, 22, 21, 39, 42, 14, 38, 5], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [1, 30, 18, 39, 42, 14, 9, 43], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 30, 25, 18, 17, 32, 16, 5, 21, 44, 0, 9], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1, 18, 15, 3, 25, 8, 20, 45, 0, 33, 36, 7, 21, 46], addr37⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 18, 21, 0, 17, 14, 45, 20], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 30, 14, 6, 32, 36, 15, 1, 47, 25, 21, 10, 48], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 30, 1, 14, 32, 47, 36, 49, 5, 25, 11, 50, 51, 52], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 30, 1, 29, 14, 21, 32, 10, 36, 20, 42, 47], addr46⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 14, 47, 7, 18, 50, 29, 36, 1, 20, 52], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 18, 1, 2, 22, 25, 47, 36, 45, 12, 20, 16, 53, 54], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x100050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2], [(6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1174 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1174
