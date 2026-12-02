import Levine.FourCutLifts
import Levine.RankEightFourier
import Levine.Quotient.Archive.Dims7

/-! The packed cube has four simplex coordinates followed by the
published quotient generators. Every physical cut space above a stored
quotient is the common kernel of lifted functionals in these coordinates.
Each generator of the four-bit image has exactly the expected free tail. -/

namespace Levine.RankSeven.Ambient

open Anchor CutSpace Quotient QuotientBridge QuotientSymmetry SpaceCensus Finset
open scoped Classical BigOperators

def column (r k : ℕ) (i : Fin r) : Code := PackedActions.digit (Archive.words r k) i.val

theorem decode_span (b : SpaceCensus.Basis) :
    decode b = Submodule.span Bit {x | ∃ c∈b,vector c=x} := by
  induction b with
  | nil => simp [decode]
  | cons c b ih =>
    have he : {x | ∃ u ∈ c::b,vector u=x} =
        {x | ∃ u∈b,vector u=x} ∪ ({vector c} : Set Q) := by ext; simp [or_and_right,exists_or]; tauto
    rw [decode,SpaceCensus.extend,ih,he,Submodule.span_union]

def quotientMap (r k : ℕ) : Cube r →ₗ[Bit] Q :=
  Fintype.linearCombination Bit (fun h => vector (column r k h))

theorem quotient_range (r k : ℕ) :
    LinearMap.range (quotientMap r k) = decode (Archive.basis r k) := by
  rw [quotientMap,Fintype.range_linearCombination,decode_span]
  congr 1
  ext x
  constructor
  · rintro ⟨i,rfl⟩
    exact ⟨_, List.mem_map.mpr ⟨i.val,List.mem_range.mpr i.isLt,rfl⟩,rfl⟩
  · rintro ⟨c,h,rfl⟩
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp h
    exact ⟨⟨i,List.mem_range.mp hi⟩,rfl⟩

theorem quotient_injective {r k : ℕ} (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    Function.Injective (quotientMap r k) := by
  have hr : Module.finrank Bit (LinearMap.range (quotientMap r k))=r := (quotient_range _ _) ▸ rank
  have ht := (quotientMap r k).finrank_range_add_finrank_ker
  rw [hr] at ht
  have hd : Module.finrank Bit (Cube r)=r := by simp [Cube]
  rw [hd] at ht
  apply LinearMap.ker_eq_bot.mp
  exact Submodule.finrank_eq_zero.mp (by omega)

def lowIndex (r : ℕ) (h : Fin 4) : Fin (r+4) := ⟨h.val,by omega⟩
def highIndex {r : ℕ} (h : Fin r) : Fin (r+4) := ⟨4+h.val,by omega⟩

def low {r : ℕ} (x : Cube (r+4)) : Four :=
  (fun h=>x (lowIndex r h.castSucc),x (lowIndex r 3))

def tail {r : ℕ} (x : Cube (r+4)) : Cube r := fun h=>x (highIndex h)

def join {r : ℕ} (a : Four) (u : Cube r) (h : Fin (r+4)) : Bit :=
  if z : h.val<3 then a.1 ⟨h.val,z⟩ else if _t : h.val=3 then a.2 else u ⟨h.val-4,by omega⟩

@[simp] theorem low_join {r : ℕ} (a : Four) (u : Cube r) : low (join a u)=a := by
  apply Prod.ext
  · funext j; simp [low,join,lowIndex]
  · simp [low,join,lowIndex]

@[simp] theorem tail_join {r : ℕ} (a : Four) (u : Cube r) : tail (join a u)=u := by
  funext j
  simp [tail,highIndex,join,show ¬4+j.val<3 by omega,show 4+j.val≠3 by omega]

theorem join_parts {r : ℕ} (x : Cube (r+4)) : join (low x) (tail x)=x := by
  funext h
  by_cases z:h.val<3
  · simp [join,low,z,lowIndex]
  by_cases t:h.val=3
  · simpa only [join,dif_neg z,dif_pos t,low] using congrArg x (show lowIndex r 3=h from Fin.ext t.symm)
  · simp only [join,dif_neg z,dif_neg t,tail]
    apply congrArg x
    apply Fin.ext
    dsimp [highIndex];omega

theorem parts_ext {r : ℕ} {x y : Cube (r+4)} (hl : low x=low y) (ht : tail x=tail y) : x=y := by
  calc x = join (low x) (tail x) := (join_parts x).symm
       _ = join (low y) (tail y) := congrArg₂ join hl ht
       _ = y := join_parts y

def formal (r : ℕ) : Four →ₗ[Bit] Cube (r+4) where
  toFun a := join a 0
  map_add' a b := by funext h; by_cases z:h.val<3 <;> by_cases t:h.val=3 <;> simp [join,z,t]
  map_smul' c a := by funext h; by_cases z:h.val<3 <;> by_cases t:h.val=3 <;> simp [join,z,t]

def packed (r k : ℕ) : Cube (r+4) →ₗ[Bit] (Point → Bit) where
  toFun x := FourSubspaces.simplex (low x) + sectionLinear (quotientMap r k (tail x))
  map_add' a b := by
    change FourSubspaces.simplex (low a+low b) + sectionLinear (quotientMap r k (tail a+tail b))=_
    rw [map_add,map_add,map_add]; abel
  map_smul' a b := by
    change FourSubspaces.simplex (a•low b) + sectionLinear (quotientMap r k (a•tail b))=_
    rw [map_smul,map_smul,map_smul,smul_add]; rfl

theorem coordinates_packed {r k : ℕ} (x : Cube (r+4)) :
    coordinates (packed r k x)=quotientMap r k (tail x) := by
  change coordinates (QuotientSymmetry.simplex (low x) + zeroSection (quotientMap r k (tail x)))=_
  rw [map_add,coordinates_simplex,coordinates_section,zero_add]

theorem packed_formal {r k : ℕ} (a : Four) : packed r k (formal r a)=FourSubspaces.simplex a := by
  change FourSubspaces.simplex (low (join a (0:Cube r)))+sectionLinear (quotientMap r k (tail (join a 0)))=_
  rw [low_join,tail_join,map_zero,map_zero,add_zero]

theorem packed_range {r k : ℕ} (c : Point→Bit) :
    c∈LinearMap.range (packed r k) ↔ coordinates c∈decode (Archive.basis r k) := by
  rw [←quotient_range]
  constructor
  · rintro ⟨x,rfl⟩
    exact ⟨tail x,(coordinates_packed _).symm⟩
  · rintro ⟨u,hu⟩
    refine ⟨join (axisValues c) u,?_⟩
    change FourSubspaces.simplex (low (join (axisValues c) u))+
      sectionLinear (quotientMap r k (tail (join (axisValues c) u)))=c
    rw [low_join,tail_join,hu]
    funext v
    change dot (axisValues c) v+zeroSection (coordinates c) v=c v
    rw [zeroSection_coordinates]
    exact (by decide : ∀ a b : Bit, b+(a+b)=a) _ _

theorem packed_injective {r k : ℕ} (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    Function.Injective (packed r k) := by
  intro x y he
  have ht : tail x=tail y := quotient_injective rank <|
    (coordinates_packed (k:=k) x).symm.trans ((congrArg coordinates he).trans (coordinates_packed y))
  have hs : FourSubspaces.simplex (low x)=FourSubspaces.simplex (low y) := by
    change FourSubspaces.simplex (low x)+sectionLinear (quotientMap r k (tail x))=
      FourSubspaces.simplex (low y)+sectionLinear (quotientMap r k (tail y)) at he
    rw [ht] at he; exact add_right_cancel he
  have hi : ∀ a b : Four, FourSubspaces.simplex a=FourSubspaces.simplex b → a=b := by decide
  exact parts_ext (hi _ _ hs) ht

def physicalSpace {r k : ℕ} (S : Submodule Bit (Point→Bit)) := S.comap (packed r k)

theorem covers {r k n : ℕ} (i j : Point→Fin n)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j)) ⊔ LinearMap.range (formal r)=⊤ := by
  apply top_unique
  intro x _
  have hx : quotientMap r k (tail x)∈LinearMap.range (projected i j) := by
    rw [image,←quotient_range]; exact LinearMap.mem_range_self _ _
  obtain ⟨a,ha⟩ := hx
  let c := cutMap i j a
  have hc : coordinates c∈decode (Archive.basis r k) := image ▸ LinearMap.mem_range_self _ a
  obtain ⟨y,hy⟩ := (packed_range c).mpr hc
  have ht : tail y=tail x := quotient_injective rank <|
    (coordinates_packed (k:=k) y).symm.trans ((congrArg coordinates hy).trans ha)
  let u := low x+low y
  have hz : y+formal r u=x := by
    apply parts_ext
    · change low y+low (join u (0:Cube r))=low x
      rw [low_join]; exact (by decide : ∀ a b : Four, b+(a+b)=a) _ _
    · change tail y+tail (join u (0:Cube r))=tail x
      rw [tail_join,add_zero,ht]
  exact Submodule.mem_sup.mpr ⟨y,⟨a,hy.symm⟩,formal r u,⟨u,rfl⟩,hz⟩

theorem all_lifts {r k n : ℕ} (i j : Point→Fin n)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    ∃ (p : FourSubspaces.Index) (L : FourSubspaces.Code→Module.Dual Bit (Cube (r+4))),
      (∀ w∈FourSubspaces.basis p,(L w).comp (formal r)=FourSubspaces.functional w) ∧
      ∀ x, packed r k x∈LinearMap.range (cutMap i j) ↔ ∀ w∈FourSubspaces.basis p,L w x=0 :=
  FourSubspaces.physical_candidates _ _ (covers i j image rank)

theorem seven_rank (k : Fin (Archive.count 7)) : Module.finrank Bit (decode (Archive.basis 7 k.val))=7 :=
  Archive.dim_of_rank (Archive.dims7 k.val (Nat.zero_le _) k.isLt)

end Levine.RankSeven.Ambient
