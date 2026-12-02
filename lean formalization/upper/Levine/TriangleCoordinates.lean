import Levine.GraphBounds
import Levine.SevenPhysical
import Levine.TrianglePriceRecord

/-! Undoing a change of formal basis in the selected character.
Its first three coordinates and its fourth sign are the original
physical observations of the selected output hat. -/

namespace Levine.Triangle

open FiniteGame Anchor CutSpace QuotientBridge GraphRelabel
open scoped BigOperators Classical

def decode (r : Fin 16) : Four →ₗ[Bit] Bit := linear (pointOfNat r.val)

private theorem phase_decode : ∀ (r : Fin 16) (s : Fin 15),
    (if SevenHat.oddDot r.val (s.val+1) then (-1:ℤ) else 1) =
      hatCharacter (dot (pointOfNat r.val) (numbered s).val) := by decide

theorem decode_label (f : Four →ₗ[Bit] Bit) : decode (SevenPhysical.label f)=f := by
  apply LinearMap.ext
  intro v
  by_cases h : v=0
  · simp [h]
  obtain ⟨s,hs⟩ := numbered.surjective ⟨v,h⟩
  have id : (numbered s).val=v := congrArg Subtype.val hs
  have eq := (phase_decode (SevenPhysical.label f) s).symm.trans (SevenPhysical.label_sign f s)
  rw [id] at eq
  have injective : Function.Injective hatCharacter := by decide
  exact injective eq

private theorem code_unique : ∀ (r u : Fin 16), (∀ t : Four, dot (pointOfNat r.val) t = dot (pointOfNat u.val) t) → r=u := by decide

theorem decode_injective : Function.Injective decode := fun r u h =>
  code_unique r u (fun t => by simpa only [decode,linear_apply] using DFunLike.congr_fun h t)

private def xorLabel (r v : Fin 16) : Fin 16 := ⟨r.val ^^^ v.val,(by decide : ∀ p q : Fin 16, p.val ^^^ q.val<16) r v⟩

private theorem decode_xor : ∀ r v : Fin 16, ∀ u : Four,
    dot (pointOfNat (xorLabel r v).val) u = dot (pointOfNat r.val) u + dot (pointOfNat v.val) u := by decide

private theorem forms_eq (f g : Four →ₗ[Bit] Bit) (old : ∀ t : Three,f (t,0)=g (t,0))
    (last : f (0,1)=g (0,1)) : f=g := by
  apply LinearMap.ext
  rintro ⟨t,b⟩
  fin_cases b
  · exact old t
  · have e : (t,(1:Bit)) = (t,0)+(0,1) := by simp
    change f (t,1)=g (t,1)
    rw [e,map_add,map_add,last,old]

private theorem forms_old (f g : Four →ₗ[Bit] Bit) : (∀ t : Three,f (t,0)=g (t,0)) ↔
    f=g ∨ f=g+LinearMap.snd Bit Three Bit := by
  constructor
  · intro eq
    by_cases h : f (0,1)=g (0,1)
    · exact Or.inl (forms_eq f g eq h)
    · refine Or.inr (forms_eq f _ ?_ ?_)
      · intro t
        simpa using eq t
      · change f (0,1)=g (0,1)+1
        exact (by decide : ∀ a b : Bit, a≠b → a=b+1) _ _ h
  · rintro (rfl | rfl) t <;> simp

def undoLabel (c : GraphRelabel.Change) (r : Fin 16) : Four →ₗ[Bit] Bit :=
  (decode r+linear c.offset).comp c.basis.symm.toLinearMap

def oldCoordinate (c : GraphRelabel.Change) (r : Fin 16) : Three → Bit := fun t => undoLabel c r (t,0)

def fourthCoordinate (c : GraphRelabel.Change) (r : Fin 16) : Bool := bitToHat (undoLabel c r (0,1))

noncomputable def oldNormal (c : GraphRelabel.Change) : Fin 16 :=
  SevenPhysical.label ((LinearMap.snd Bit Three Bit).comp c.basis.toLinearMap)

private theorem normal_at (c : GraphRelabel.Change) (u : Four) : decode (oldNormal c) u=(c.basis u).2 := by
  simp only [oldNormal,decode_label,LinearMap.comp_apply,LinearEquiv.coe_coe,LinearMap.snd_apply]

private theorem undo_at (c : GraphRelabel.Change) (r : Fin 16) (u : Four) :
    undoLabel c r (c.basis u)=decode r u+linear c.offset u := by simp [undoLabel]

private theorem undo_injective (c : GraphRelabel.Change) : Function.Injective (undoLabel c) := by
  intro r v h
  apply decode_injective
  apply LinearMap.ext
  intro u
  exact add_right_cancel (by simpa only [undo_at] using DFunLike.congr_fun h (c.basis u) :
    decode r u+linear c.offset u=decode v u+linear c.offset u)

theorem old_fourth_separate (c : GraphRelabel.Change) (r v : Fin 16)
    (same : oldCoordinate c r=oldCoordinate c v) : r=v ↔ fourthCoordinate c r=fourthCoordinate c v := by
  constructor
  · rintro rfl
    rfl
  · intro h
    apply undo_injective c
    exact forms_eq _ _ (congrFun same) (bitToHat.injective h)

theorem old_coordinate_fiber (c : GraphRelabel.Change) (r v : Fin 16) :
    oldCoordinate c r=oldCoordinate c v ↔ r=v ∨ r.val ^^^ v.val=(oldNormal c).val := by
  have twist : undoLabel c r = undoLabel c v+LinearMap.snd Bit Three Bit ↔
      r.val ^^^ v.val=(oldNormal c).val := by
    constructor
    · intro h
      have eq : decode (xorLabel r v)=decode (oldNormal c) := by
        apply LinearMap.ext
        intro u
        have E := DFunLike.congr_fun h (c.basis u)
        simp only [LinearMap.add_apply,LinearMap.snd_apply,undo_at] at E
        rw [normal_at]
        change dot (pointOfNat (xorLabel r v).val) u=_
        rw [decode_xor]
        change decode r u+decode v u=_
        exact (by decide : ∀ a b o t : Bit, a+o=b+o+t → a+b=t) _ _ _ _ E
      exact congrArg Fin.val (decode_injective eq)
    · intro h
      have H : xorLabel r v=oldNormal c := Fin.ext h
      apply LinearMap.ext
      intro w
      obtain ⟨u,rfl⟩ := c.basis.surjective w
      simp only [LinearMap.add_apply,LinearMap.snd_apply,undo_at]
      have E := decode_xor r v u
      rw [H] at E
      change decode (oldNormal c) u=decode r u+decode v u at E
      rw [normal_at] at E
      exact (by decide : ∀ a b o t : Bit, t=a+b → a+o=b+o+t) _ _ _ _ E
  have inject (u v : Fin 16) : undoLabel c u=undoLabel c v ↔ u=v := (undo_injective c).eq_iff
  rw [← twist,← inject r v]
  constructor
  · intro same
    exact (forms_old _ _).mp (congrFun same)
  · intro pair
    exact funext ((forms_old _ _).mpr pair)

private theorem word_twice {n : ℕ} (c : GraphRelabel.Change) (x : Word n) : c.word (c.word x)=x := by
  cases h : c.reverseAll <;> simp [GraphRelabel.Change.word,h]

noncomputable def actualCode {n : ℕ} (c : GraphRelabel.Change) (S : Four →ₗ[Bit] Observations n)
    (g : Strategy n) (x : Word n) := SevenPhysical.label (c.selector (fun t => selectedLabel S (g t)) (c.word x))

theorem actualCode_undo {n : ℕ} (c : GraphRelabel.Change) (S : Four →ₗ[Bit] Observations n)
    (g : Strategy n) (x : Word n) : undoLabel c (actualCode c S g x)=selectedLabel S (g x) := by
  apply LinearMap.ext
  intro u
  simp only [undoLabel,actualCode,decode_label,GraphRelabel.Change.selector,word_twice,
    LinearMap.comp_apply,LinearEquiv.coe_coe,LinearMap.add_apply,LinearEquiv.apply_symm_apply]
  exact (by decide : ∀ a b : Bit, a+b+b=a) _ _

theorem actualCode_old {n : ℕ} (c : GraphRelabel.Change) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (g : Strategy n) (x : Word n) :
    oldCoordinate c (actualCode c (extend T y) g x)=fun t => T t (g x) := by
  funext t
  simp [oldCoordinate,actualCode_undo,selectedLabel,extend]

theorem actualCode_fourth {n : ℕ} (c : GraphRelabel.Change) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (g : Strategy n) (x : Word n) :
    fourthCoordinate c (actualCode c (extend T y) g x)=(physicalWord n y) (g x) := by
  simp [fourthCoordinate,actualCode_undo,selectedLabel,extend,physicalWord]

end Levine.Triangle
