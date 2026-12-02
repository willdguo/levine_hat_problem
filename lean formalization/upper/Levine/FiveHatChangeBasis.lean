import Levine.FiveHatOldArrows
import Levine.FiveHatPhysicalCuts

/-! Normalize the first cycle's physical anchor frame and transport
it to an arbitrary second presentation. Both bases describe exactly
the same seven physical directions. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset GraphRelabel QuotientBridge
open Distinct (Label)
open scoped BigOperators Classical

private theorem view_ext {d e : View} (s : d.second=e.second) (b : d.basis=e.basis)
    (p : d.position=e.position) (r : d.reverse=e.reverse) (w : d.shift=e.shift) : d=e := by
  cases d; cases e; subst_vars; rfl

private theorem point_code (r : Label) : pointCode (pointOfNat r.val) = r := by
  apply (by decide : Function.Injective (fun q : Label => pointOfNat q.val))
  exact @Classical.choose_spec Label (fun q => pointOfNat q.val = pointOfNat r.val) ⟨r,rfl⟩

private theorem code_point (v : Four) : pointOfNat (pointCode v).val = v := by
  have h := (by decide : ∀ v : Four, ∃ r : Label, pointOfNat r.val = v) v
  exact @Classical.choose_spec Label (fun r => pointOfNat r.val = v) h

private theorem normal_value (c : Change) (v : Four) : Triangle.decode (Triangle.oldNormal c) v = (c.basis v).2 := by
  simp only [Triangle.oldNormal,Triangle.decode_label,LinearMap.comp_apply,LinearEquiv.coe_coe,LinearMap.snd_apply]

private theorem orthogonal : ∀ r v : Label, SevenHat.oddDot r.val v.val = false ↔
    Triangle.decode r (pointOfNat v.val) = 0 := by decide +kernel

private theorem bases : ∀ b : Old.Base, let d := Old.base b
    d.second = Old.chart b ∧ d.reverse = false ∧ d.shift = 0 ∧ Function.Bijective d.position ∧
    Old.Valid (Old.anchor b) d.basis ∧ ∀ i, SevenHat.oddDot (Paired.mergedNormal (Old.anchor b)).val
      (d.basis i).val = false := by decide +kernel

theorem base_valid (b : Old.Base) : Old.Valid (Old.anchor b) (Old.base b).basis :=
  (bases b).2.2.2.2.1

noncomputable def physicalFrame (c : Change) (b : Old.Base) (i : Fin 3) : Three :=
  (c.basis (pointOfNat ((Old.base b).basis i).val)).1

noncomputable def normalizationShift (c : Change) (frame : Fin 3 → Three) : Fin 8 :=
  (viewOfChange false c frame id false 0).shift

theorem normalized (c : Change) (b : Old.Base)
    (hn : Triangle.oldNormal c = Paired.mergedNormal (Old.anchor b)) :
    viewOfChange (Old.chart b) c (physicalFrame c b) (Old.base b).position c.reverseAll
      (normalizationShift c (physicalFrame c b)) = Old.base b := by
  obtain ⟨s,r,w,_,_,ortho⟩ := bases b
  refine view_ext (d := viewOfChange (Old.chart b) c (physicalFrame c b) (Old.base b).position
    c.reverseAll (normalizationShift c (physicalFrame c b))) (e := Old.base b) s.symm ?_ rfl ?_ ?_
  · funext i
    have h := (orthogonal _ _).mp (ortho i)
    rw [← hn,normal_value] at h
    have ho : origin c (physicalFrame c b) i = pointOfNat ((Old.base b).basis i).val := by
      apply c.basis.injective
      rw [origin,LinearEquiv.apply_symm_apply]
      exact Prod.ext rfl h.symm
    change pointCode (origin c (physicalFrame c b) i) = _
    rw [ho,point_code]
  · rw [r]
    exact Bool.xor_self _
  · rw [w]
    apply Fin.ext
    change _ ^^^ (_ ^^^ 0) = 0
    simp

def blend {X : Type*} [Zero X] [Add X] (p : Old.OldPoint) (f : Fin 3 → X) : X :=
  (if (p.val+1).testBit 0 then f 0 else 0) + (if (p.val+1).testBit 1 then f 1 else 0) +
  (if (p.val+1).testBit 2 then f 2 else 0)

theorem map_blend {X Y : Type*} [AddCommMonoid X] [AddCommMonoid Y] [Module Bit X] [Module Bit Y]
    (L : X →ₗ[Bit] Y) (p : Old.OldPoint) (f : Fin 3 → X) :
    L (blend p f) = blend p (fun i => L (f i)) := by
  simp only [blend,map_add,apply_ite L,map_zero]

private def join (r v : Label) : Label := ⟨r.val ^^^ v.val, Nat.xor_lt_two_pow
  (show r.val<2^4 from r.isLt) (show v.val<2^4 from v.isLt)⟩

private def picked (p : Old.OldPoint) (f : Fin 3 → Label) (i : Fin 3) : Label :=
  if (p.val+1).testBit i.val then f i else 0

private def element (p : Old.OldPoint) (f : Fin 3 → Label) : Label :=
  join (join (picked p f 0) (picked p f 1)) (picked p f 2)

private theorem element_val (p : Old.OldPoint) (f : Fin 3 → Label) :
    (element p f).val = Old.formal f p := by
  simp only [element,join,picked,apply_ite Fin.val,Fin.val_zero,Old.formal,Fin.val_zero,Fin.val_one]
  rfl

private theorem element_vector (p : Old.OldPoint) (f : Fin 3 → Label) :
    pointOfNat (Old.formal f p) = blend p (fun i => pointOfNat (f i).val) := by
  have addv : ∀ r v : Label, pointOfNat (join r v).val = pointOfNat r.val + pointOfNat v.val := by decide +kernel
  have picked_at (i : Fin 3) : pointOfNat (picked p f i).val =
      if (p.val+1).testBit i.val then pointOfNat (f i).val else 0 := by
    cases h : (p.val+1).testBit i.val <;> simp [picked,h]
    decide
  rw [← element_val]
  simp only [element,addv,picked_at,blend]
  rfl

private def liftFrame (c : Change) : Three →ₗ[Bit] Four :=
  c.basis.symm.toLinearMap.comp (LinearMap.inl Bit Three Bit)

theorem formal_direction (c : Change) (s : Bool) (frame : Fin 3 → Three) (pos : Head → Head)
    (rev : Bool) (shift : Fin 8) (p : Old.OldPoint) :
    pointOfNat (Old.formal (viewOfChange s c frame pos rev shift).basis p) =
      c.basis.symm (blend p frame,0) := by
  rw [element_vector]
  change blend p (fun i => pointOfNat (pointCode (origin c frame i)).val) = liftFrame c (blend p frame)
  simp only [code_point,map_blend]
  rfl

private theorem raw_nonzero {p : Old.OldPoint} {f : Fin 3 → Label} :
    pointOfNat (Old.formal f p) ≠ 0 ↔ Old.formal f p ≠ 0 := by
  rw [← element_val]
  exact (by decide : ∀ r : Label, pointOfNat r.val ≠ 0 ↔ r.val ≠ 0) _

theorem base_direction_nonzero (c : Change) (b : Old.Base)
    (hn : Triangle.oldNormal c = Paired.mergedNormal (Old.anchor b)) (p : Old.OldPoint) :
    blend p (physicalFrame c b) ≠ 0 := by
  let f := physicalFrame c b
  have h := formal_direction c (Old.chart b) f (Old.base b).position c.reverseAll (normalizationShift c f) p
  rw [normalized c b hn] at h
  have nz := raw_nonzero.mpr (((bases b).2.2.2.2.1 p).1)
  intro zero
  rw [zero,show ((0:Three),(0:Bit)) = (0:Four) by rfl,map_zero] at h
  exact nz h

/-- The second basis is valid automatically when both actual old normals
are merged and the common frame was obtained from the first chart. -/
theorem other_valid (c d : Change) (b a : Old.Base)
    (hc : Triangle.oldNormal c = Paired.mergedNormal (Old.anchor b))
    (hd : Triangle.oldNormal d = Paired.mergedNormal (Old.anchor a))
    (s : Bool) (pos : Head → Head) (rev : Bool) (shift : Fin 8) :
    Old.Valid (Old.anchor a) (viewOfChange s d (physicalFrame c b) pos rev shift).basis := by
  intro p
  let f := (viewOfChange s d (physicalFrame c b) pos rev shift).basis
  have h := formal_direction d s (physicalFrame c b) pos rev shift p
  constructor
  · apply raw_nonzero.mp
    rw [h]
    intro hz
    have hpair := congrArg d.basis hz
    rw [LinearEquiv.apply_symm_apply,map_zero] at hpair
    exact base_direction_nonzero c b hc p (congrArg Prod.fst hpair)
  · rw [← element_val p f]
    apply (orthogonal _ _).mpr
    rw [←hd,normal_value,element_val,h,LinearEquiv.apply_symm_apply]

private def rawSlotFromNat (w : ℕ) : Exclusions.Slot := ⟨(w-1)%15,Nat.mod_lt _ (by decide)⟩

def formalSlot (f : Fin 3 → Label) (p : Old.OldPoint) : Exclusions.Slot := rawSlotFromNat (Old.formal f p)

theorem slot_formal (f : Fin 3 → Label) (p : Old.OldPoint) (h : Old.formal f p ≠ 0) :
    (numbered (formalSlot f p)).val = pointOfNat (Old.formal f p) := by
  let r := element p f
  have eq : r.val = Old.formal f p := element_val p f
  have hz : r.val ≠ 0 := eq ▸ h
  rw [formalSlot,←eq]
  exact (by decide : ∀ (u : Label), u.val ≠ 0 →
    (numbered (rawSlotFromNat u.val)).val = pointOfNat u.val) _ hz

theorem direction_slot (c : Change) (s : Bool) (frame : Fin 3 → Three) (pos : Head → Head)
    (rev : Bool) (shift : Fin 8) (p : Old.OldPoint)
    (nonzero : Old.formal (viewOfChange s c frame pos rev shift).basis p ≠ 0) :
    (QuotientSymmetry.points c.basis (numbered (formalSlot (viewOfChange s c frame pos rev shift).basis p))).val =
      (blend p frame,0) := by
  change c.basis _ = _
  rw [slot_formal _ _ nonzero,formal_direction,LinearEquiv.apply_symm_apply]

end Levine.FiveHats.Joint
