import Levine.BookPairCatalogue
import Levine.BookPairProgress.Orbits.Row8227.References
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit8227
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def values : State → Fin 10 → Int := ![![336,336,-90,-90,-90,-90,-90,-90,-90,-42],![-24,-24,90,-90,90,-90,90,-90,90,-42],![-336,336,0,0,0,0,0,-42,0,42],![24,-24,0,0,0,0,0,-42,0,42],![66,-66,0,0,0,0,0,42,0,-42],![66,-66,0,0,0,0,0,42,0,-42],![-66,-66,-90,90,90,-90,-90,90,90,42],![-66,-66,90,90,-90,-90,90,90,-90,42],![-66,-66,-90,-90,-90,90,90,90,90,42],![-66,-66,90,-90,90,90,-90,90,-90,42],![66,-66,0,0,0,0,0,42,0,-42],![66,-66,0,0,0,0,0,42,0,-42],![24,-24,0,0,0,0,0,-42,0,42],![24,-24,0,0,0,0,0,-42,0,42],![-24,-24,-90,90,90,90,90,-90,-90,-42],![-24,-24,90,90,-90,90,-90,-90,90,-42],![168,168,-48,-48,-48,-48,-48,-90,-48,42],![-192,144,48,-48,48,-48,48,-90,48,42],![-168,168,42,-42,42,-42,42,-42,42,-42],![192,144,-42,-42,-42,-42,-42,-42,-42,-42],![-18,-66,42,42,-42,-42,42,42,-42,42],![-18,-66,-42,42,42,-42,-42,42,42,42],![18,-66,-48,48,48,-48,-48,90,48,-42],![18,-66,48,48,-48,-48,48,90,-48,-42],![18,-66,-48,-48,-48,48,48,90,48,-42],![18,-66,48,-48,48,48,-48,90,-48,-42],![-18,-66,42,-42,42,42,-42,42,-42,42],![-18,-66,-42,-42,-42,42,42,42,42,42],![24,-24,42,42,-42,42,-42,-42,42,-42],![24,-24,-42,42,42,42,42,-42,-42,-42],![-24,-24,-48,48,48,48,48,-90,-48,42],![-24,-24,48,48,-48,48,-48,-90,48,42]]
private theorem readValues (i : State) (v : Fin (catalogue 8227).count) : (catalogue 8227).coefficient i v=values i v :=
  (by decide +kernel : ∀ (s : State) (t : Fin (catalogue 8227).count),(catalogue 8227).coefficient s t=values s t) i v

private def old0 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,3,4,5,6,7,8,9]
  invFun := ![0,1,2,3,4,5,6,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state0 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a928398a418820 i.val)
private def core0 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)
  old := old0
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state0
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state0 x) (old0 y)) i v).trans
      (readValues (state0 i) (old0 v)).symm)
  phase := by decide +kernel

private def old1 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,8,5,4,3,6,7,2,9]
  invFun := ![0,1,8,5,4,3,6,7,2,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state1 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbca56d7c675b9ca307b9ac214c74254b18820 i.val)
private def core1 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9276345810 0xfedcba9276345810 (by decide +kernel) (by decide +kernel)
  old := old1
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf9ab08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state1
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state1 x) (old1 y)) i v).trans
      (readValues (state1 i) (old1 v)).symm)
  phase := by decide +kernel

private def old2 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,4,3,2,5,8,7,6,9]
  invFun := ![0,1,4,3,2,5,8,7,6,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state2 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9ddeb38b5e959ca3073d8d5a92831c8518820 i.val)
private def core2 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9678523410 0xfedcba9678523410 (by decide +kernel) (by decide +kernel)
  old := old2
  slot := fun u=>Fin.ofNat 8 (entry 3 0xbbc298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state2
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state2 x) (old2 y)) i v).trans
      (readValues (state2 i) (old2 v)).symm)
  phase := by decide +kernel

private def old3 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,6,5,2,3,8,7,4,9]
  invFun := ![0,1,4,5,8,3,2,7,6,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state3 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9dad2f6c675b9ca3073d8d290e64254b18820 i.val)
private def core3 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9478325610 0xfedcba9672385410 (by decide +kernel) (by decide +kernel)
  old := old3
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb8af18 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state3
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state3 x) (old3 y)) i v).trans
      (readValues (state3 i) (old3 v)).symm)
  phase := by decide +kernel

private def old4 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,6,3,8,5,2,7,4,9]
  invFun := ![0,1,6,3,8,5,2,7,4,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state4 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9dd6f19bdab49ca3073d8d52d09398a418820 i.val)
private def core4 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9472583610 0xfedcba9472583610 (by decide +kernel) (by decide +kernel)
  old := old4
  slot := fun u=>Fin.ofNat 8 (entry 3 0x78cea8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state4
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state4 x) (old4 y)) i v).trans
      (readValues (state4 i) (old4 v)).symm)
  phase := by decide +kernel

private def old5 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,4,5,8,3,2,7,6,9]
  invFun := ![0,1,6,5,2,3,8,7,4,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state5 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9da56d7ce37a9ca3073d8d214c74a16a18820 i.val)
private def core5 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9672385410 0xfedcba9478325610 (by decide +kernel) (by decide +kernel)
  old := old5
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7ba328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state5
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state5 x) (old5 y)) i v).trans
      (readValues (state5 i) (old5 v)).symm)
  phase := by decide +kernel

private def old6 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,8,3,6,5,4,7,2,9]
  invFun := ![0,1,8,3,6,5,4,7,2,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state6 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcd6f19b5e959ca307b9ac52d0931c8518820 i.val)
private def core6 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9274563810 0xfedcba9274563810 (by decide +kernel) (by decide +kernel)
  old := old6
  slot := fun u=>Fin.ofNat 8 (entry 3 0x39cab8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state6
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state6 x) (old6 y)) i v).trans
      (readValues (state6 i) (old6 v)).symm)
  phase := by decide +kernel

private def old7 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,5,6,3,4,7,8,9]
  invFun := ![0,1,2,5,6,3,4,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state7 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcad2f6ce37a9ca307b9ac290e64a16a18820 i.val)
private def core7 : Motion (catalogue 8227) where
  hats := hatPermutation 0xfedcba9874365210 0xfedcba9874365210 (by decide +kernel) (by decide +kernel)
  old := old7
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state7
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state7 x) (old7 y)) i v).trans
      (readValues (state7 i) (old7 v)).symm)
  phase := by decide +kernel

private def move0 := core0.fresh (hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move1 := core2.fresh (hatPermutation 0xfedcba9678523410 0xfedcba9678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move2 := core1.fresh (hatPermutation 0xfedcba9276345810 0xfedcba9276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move3 := core4.fresh (hatPermutation 0xfedcba9472583610 0xfedcba9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move4 := core7.fresh (hatPermutation 0xfedcba9874365210 0xfedcba9874365210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move5 := core6.fresh (hatPermutation 0xfedcba9274563810 0xfedcba9274563810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move6 := core3.fresh (hatPermutation 0xfedcba9478325610 0xfedcba9672385410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move7 := core5.fresh (hatPermutation 0xfedcba9672385410 0xfedcba9478325610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move8 := core6.fresh (hatPermutation 0xfedcab9274563810 0xfedcab9274563810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move9 := core7.fresh (hatPermutation 0xfedcab9874365210 0xfedcab9874365210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move10 := core6.fresh (hatPermutation 0xfedbac9274563810 0xfedacb9274563810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move11 := core6.fresh (hatPermutation 0xfedacb9274563810 0xfedbac9274563810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move12 := core2.fresh (hatPermutation 0xfedcab9678523410 0xfedcab9678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move13 := core1.fresh (hatPermutation 0xfedcab9276345810 0xfedcab9276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move14 := core3.fresh (hatPermutation 0xfedcab9478325610 0xfedcab9672385410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move15 := core7.fresh (hatPermutation 0xfedacb9874365210 0xfedbac9874365210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move16 := core2.fresh (hatPermutation 0xfedabc9678523410 0xfedabc9678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move17 := core3.fresh (hatPermutation 0xfedabc9478325610 0xfedabc9672385410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move18 := core2.fresh (hatPermutation 0xfedbac9678523410 0xfedacb9678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move19 := core3.fresh (hatPermutation 0xfedacb9478325610 0xfedbac9672385410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move20 := core4.fresh (hatPermutation 0xfedcab9472583610 0xfedcab9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move21 := core1.fresh (hatPermutation 0xfedbca9276345810 0xfedbca9276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move22 := core5.fresh (hatPermutation 0xfedcab9672385410 0xfedcab9478325610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move23 := core4.fresh (hatPermutation 0xfedbca9472583610 0xfedbca9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move24 := core3.fresh (hatPermutation 0xfedbac9478325610 0xfedacb9672385410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move25 := core4.fresh (hatPermutation 0xfedacb9472583610 0xfedbac9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move26 := core4.fresh (hatPermutation 0xfedabc9472583610 0xfedabc9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move27 := core5.fresh (hatPermutation 0xfedbca9672385410 0xfedbca9478325610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move28 := core5.fresh (hatPermutation 0xfedbac9672385410 0xfedacb9478325610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move29 := core4.fresh (hatPermutation 0xfeabcd9472583610 0xfeabcd9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move30 := core4.fresh (hatPermutation 0xfedbac9472583610 0xfedacb9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move31 := core6.fresh (hatPermutation 0xfedabc9274563810 0xfedabc9274563810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move32 := core7.fresh (hatPermutation 0xfedabc9874365210 0xfedabc9874365210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move33 := core7.fresh (hatPermutation 0xfedbac9874365210 0xfedacb9874365210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)

private def moves : Array (Motion (catalogue 8227)) := #[move0,move1,move2,move3,move4,move5,move6,move7,move8,move9,move10,move11,move12,move13,move14,move15,move16,move17,move18,move19,move20,move21,move22,move23,move24,move25,move26,move27,move28,move29,move30,move31,move32,move33]
private def pick (i : Fin 34) : Motion (catalogue 8227) := moves[i.val]?.getD core0
def motion (i : Nat) := pick (Fin.ofNat 34 i)
theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat 34 i
  exact ⟨(by decide +kernel : ∀ (j : Fin 34) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin 34) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin 34) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩

end Levine.BookPair.Verified.Orbit8227
