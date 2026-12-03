import Levine.SingleCutMasks
import Levine.Quotient.Archive.Dims3
import Levine.Quotient.CensusBoolean

/-! In rank three the seven-bit cube has 128 elements. Each fixed
normal below stores the 128 values of its binary dot product in one
integer. All quotient charts use the same table. -/
namespace Levine.RankThreeMasks
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks
open GraphicMinor.Codes (Code)

set_option maxRecDepth 32768
set_option maxHeartbeats 0
set_option Elab.async false

private def normals : Array ℕ := #[
  0xffffffffffffffffffffffffffffffff, 0x55555555555555555555555555555555, 0x33333333333333333333333333333333, 0x99999999999999999999999999999999,
  0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f, 0xa5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5, 0xc3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3, 0x69696969696969696969696969696969,
  0xff00ff00ff00ff00ff00ff00ff00ff, 0xaa55aa55aa55aa55aa55aa55aa55aa55, 0xcc33cc33cc33cc33cc33cc33cc33cc33, 0x66996699669966996699669966996699,
  0xf00ff00ff00ff00ff00ff00ff00ff00f, 0x5aa55aa55aa55aa55aa55aa55aa55aa5, 0x3cc33cc33cc33cc33cc33cc33cc33cc3, 0x96699669966996699669966996699669,
  0xffff0000ffff0000ffff0000ffff, 0xaaaa5555aaaa5555aaaa5555aaaa5555, 0xcccc3333cccc3333cccc3333cccc3333, 0x66669999666699996666999966669999,
  0xf0f00f0ff0f00f0ff0f00f0ff0f00f0f, 0x5a5aa5a55a5aa5a55a5aa5a55a5aa5a5, 0x3c3cc3c33c3cc3c33c3cc3c33c3cc3c3, 0x96966969969669699696696996966969,
  0xff0000ffff0000ffff0000ffff0000ff, 0x55aaaa5555aaaa5555aaaa5555aaaa55, 0x33cccc3333cccc3333cccc3333cccc33, 0x99666699996666999966669999666699,
  0xff0f00f0ff0f00f0ff0f00f0ff0f00f, 0xa55a5aa5a55a5aa5a55a5aa5a55a5aa5, 0xc33c3cc3c33c3cc3c33c3cc3c33c3cc3, 0x69969669699696696996966969969669,
  0xffffffff00000000ffffffff, 0xaaaaaaaa55555555aaaaaaaa55555555, 0xcccccccc33333333cccccccc33333333, 0x66666666999999996666666699999999,
  0xf0f0f0f00f0f0f0ff0f0f0f00f0f0f0f, 0x5a5a5a5aa5a5a5a55a5a5a5aa5a5a5a5, 0x3c3c3c3cc3c3c3c33c3c3c3cc3c3c3c3, 0x96969696696969699696969669696969,
  0xff00ff0000ff00ffff00ff0000ff00ff, 0x55aa55aaaa55aa5555aa55aaaa55aa55, 0x33cc33cccc33cc3333cc33cccc33cc33, 0x99669966669966999966996666996699,
  0xff00ff0f00ff00f0ff00ff0f00ff00f, 0xa55aa55a5aa55aa5a55aa55a5aa55aa5, 0xc33cc33c3cc33cc3c33cc33c3cc33cc3, 0x69966996966996696996699696699669,
  0xffff00000000ffffffff00000000ffff, 0x5555aaaaaaaa55555555aaaaaaaa5555, 0x3333cccccccc33333333cccccccc3333, 0x99996666666699999999666666669999,
  0xf0ff0f0f0f00f0f0f0ff0f0f0f00f0f, 0xa5a55a5a5a5aa5a5a5a55a5a5a5aa5a5, 0xc3c33c3c3c3cc3c3c3c33c3c3c3cc3c3, 0x69699696969669696969969696966969,
  0xffff00ff0000ff00ffff00ff0000ff, 0xaa5555aa55aaaa55aa5555aa55aaaa55, 0xcc3333cc33cccc33cc3333cc33cccc33, 0x66999966996666996699996699666699,
  0xf00f0ff00ff0f00ff00f0ff00ff0f00f, 0x5aa5a55aa55a5aa55aa5a55aa55a5aa5, 0x3cc3c33cc33c3cc33cc3c33cc33c3cc3, 0x96696996699696699669699669969669,
  0xffffffffffffffff, 0xaaaaaaaaaaaaaaaa5555555555555555, 0xcccccccccccccccc3333333333333333, 0x66666666666666669999999999999999,
  0xf0f0f0f0f0f0f0f00f0f0f0f0f0f0f0f, 0x5a5a5a5a5a5a5a5aa5a5a5a5a5a5a5a5, 0x3c3c3c3c3c3c3c3cc3c3c3c3c3c3c3c3, 0x96969696969696966969696969696969,
  0xff00ff00ff00ff0000ff00ff00ff00ff, 0x55aa55aa55aa55aaaa55aa55aa55aa55, 0x33cc33cc33cc33cccc33cc33cc33cc33, 0x99669966996699666699669966996699,
  0xff00ff00ff00ff0f00ff00ff00ff00f, 0xa55aa55aa55aa55a5aa55aa55aa55aa5, 0xc33cc33cc33cc33c3cc33cc33cc33cc3, 0x69966996699669969669966996699669,
  0xffff0000ffff00000000ffff0000ffff, 0x5555aaaa5555aaaaaaaa5555aaaa5555, 0x3333cccc3333cccccccc3333cccc3333, 0x99996666999966666666999966669999,
  0xf0ff0f00f0ff0f0f0f00f0ff0f00f0f, 0xa5a55a5aa5a55a5a5a5aa5a55a5aa5a5, 0xc3c33c3cc3c33c3c3c3cc3c33c3cc3c3, 0x69699696696996969696696996966969,
  0xffff0000ffff00ff0000ffff0000ff, 0xaa5555aaaa5555aa55aaaa5555aaaa55, 0xcc3333cccc3333cc33cccc3333cccc33, 0x66999966669999669966669999666699,
  0xf00f0ff0f00f0ff00ff0f00f0ff0f00f, 0x5aa5a55a5aa5a55aa55a5aa5a55a5aa5, 0x3cc3c33c3cc3c33cc33c3cc3c33c3cc3, 0x96696996966969966996966969969669,
  0xffffffff0000000000000000ffffffff, 0x55555555aaaaaaaaaaaaaaaa55555555, 0x33333333cccccccccccccccc33333333, 0x99999999666666666666666699999999,
  0xf0f0f0ff0f0f0f0f0f0f0f00f0f0f0f, 0xa5a5a5a55a5a5a5a5a5a5a5aa5a5a5a5, 0xc3c3c3c33c3c3c3c3c3c3c3cc3c3c3c3, 0x69696969969696969696969669696969,
  0xff00ffff00ff00ff00ff0000ff00ff, 0xaa55aa5555aa55aa55aa55aaaa55aa55, 0xcc33cc3333cc33cc33cc33cccc33cc33, 0x66996699996699669966996666996699,
  0xf00ff00f0ff00ff00ff00ff0f00ff00f, 0x5aa55aa5a55aa55aa55aa55a5aa55aa5, 0x3cc33cc3c33cc33cc33cc33c3cc33cc3, 0x96699669699669966996699696699669,
  0xffffffff0000ffff00000000ffff, 0xaaaa55555555aaaa5555aaaaaaaa5555, 0xcccc33333333cccc3333cccccccc3333, 0x66669999999966669999666666669999,
  0xf0f00f0f0f0ff0f00f0ff0f0f0f00f0f, 0x5a5aa5a5a5a55a5aa5a55a5a5a5aa5a5, 0x3c3cc3c3c3c33c3cc3c33c3c3c3cc3c3, 0x96966969696996966969969696966969,
  0xff0000ff00ffff0000ffff00ff0000ff, 0x55aaaa55aa5555aaaa5555aa55aaaa55, 0x33cccc33cc3333cccc3333cc33cccc33, 0x99666699669999666699996699666699,
  0xff0f00ff00f0ff0f00f0ff00ff0f00f, 0xa55a5aa55aa5a55a5aa5a55aa55a5aa5, 0xc33c3cc33cc3c33c3cc3c33cc33c3cc3, 0x69969669966969969669699669969669]

def normalWord (b : Code 7) := normals[b.val]!

def normal (s : Fin 16) (t : Fin 8) := normals[16*t.val+s.val]!

private def axes : Fin 7 → ℕ := ![0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa, 0xcccccccccccccccccccccccccccccccc, 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0, 0xff00ff00ff00ff00ff00ff00ff00ff00, 0xffff0000ffff0000ffff0000ffff0000, 0xffffffff00000000ffffffff00000000, 0xffffffffffffffff0000000000000000]

private theorem axes_read : ∀ (j : Fin 7) (x : GraphicMinor.Codes.Code 7),
    (axes j).testBit x.val=x.val.testBit j.val := by decide +kernel

private def chartCheck (s : Fin 16) := (List.finRange 8).all (fun u => normal s u == SingleCutMasks.mask axes (SingleCutMasks.normalIndex (r:=3) s u))

private theorem all_checks : (List.finRange 16).all chartCheck = true := by kernel_check_true

theorem normal_columns : Columns 3 normal := by
  intro s u x
  have eq := beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp all_checks s (List.mem_finRange s)) u (List.mem_finRange u))
  change normal s u=SingleCutMasks.mask axes (SingleCutMasks.normalIndex (r:=3) s u) at eq
  rw [eq]
  apply SingleCutMasks.columns (r:=3) axes axes_read _ s u x
  decide +kernel

theorem word_columns : Columns 3 (fun s u => normalWord (SingleCutMasks.normalIndex s u)) := by
  intro s u x
  have same : ∀ (s : Fin 16) (u : Code 3), normalWord (SingleCutMasks.normalIndex s u)=normal s u := by decide +kernel
  change (normalWord (SingleCutMasks.normalIndex (r:=3) s u)).testBit x.val=true ↔ _
  rw [same]
  exact normal_columns s u x

theorem zero_word : normalWord 0=2^(2^7)-1 := by decide +kernel

def family (p : FourSubspaces.Index) := possible (r:=3) normal (FourSubspaces.basis p)

theorem actual {n : ℕ} (i j : Point → Fin n) (k : Fin (Archive.count 3))
    (image : LinearMap.range (projected i j)=decode (Archive.basis 3 k.val)) :
    ∃ p,∃ m∈family p,Represents 3 k.val m i j :=
  by
    change ∃ p : FourSubspaces.Index,∃ m∈possible (r:=3) normal (FourSubspaces.basis p),Represents 3 k.val m i j
    exact PhysicalCutMasks.actual (r:=3) (k:=k.val) i j normal normal_columns image
      (Archive.dim_of_rank (Archive.dims3 k.val (Nat.zero_le _) k.isLt))

end Levine.RankThreeMasks
