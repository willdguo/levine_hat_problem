import Levine.ChartWalshData.SignedPivot4_5822Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5822

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [2], addr10⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [], addr13⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [2], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 1], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 2], addr25⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [2], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 2], addr35⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [2], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [2], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [2], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [2], addr47⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 1], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0], [(6, 5), (5, 6), (5, 4), (6, 5), (2, 0), (0, 2), (2, 0)]⟩
theorem descent0_ok : descent0.valid 5822 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2], [(7, 6), (7, 5), (7, 4), (7, 2), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (1, 2), (1, 0)]⟩
theorem descent1_ok : descent1.valid 5822 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 2), (7, 0), (5, 4), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (2, 0), (1, 2), (0, 2), (2, 0)]⟩
theorem descent2_ok : descent2.valid 5822 = true := by kernel_check_true

theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5822 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5822 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inr resolved5))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inl (Or.inr resolved7))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inl (Or.inr resolved10))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inl (Or.inr resolved13))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inl (Or.inr resolved15))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inl (Or.inr resolved21))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inl (Or.inr resolved28))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inl (Or.inr resolved33))
      (Star.Tail.step (a:=34) (by decide) (Or.inl (Or.inr resolved34))
      (Star.Tail.step (a:=35) (by decide) (Or.inl (Or.inr resolved35))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inl (Or.inr resolved44))
      (Star.Tail.step (a:=45) (by decide) (Or.inl (Or.inr resolved45))
      (Star.Tail.step (a:=46) (by decide) (Or.inl (Or.inr resolved46))
      (Star.Tail.step (a:=47) (by decide) (Or.inl (Or.inr resolved47))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inl (Or.inr resolved49))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))


end Levine.ChartWalshPrice.SignedPivot4_5822
