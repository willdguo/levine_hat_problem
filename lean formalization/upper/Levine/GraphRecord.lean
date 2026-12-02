namespace Levine.GraphRecord

private def orientationSlots : List Nat := [11,9,8,7,5,4,3,2,1,0]

/-- Decode one slot of a signed star-list record from the original
catalogue. Physical slots are numbered from one; hat indices from zero. -/
def ends (orientation : Nat) (stars : List Nat) (v : Nat) : List Nat :=
  let pair := (stars.zipIdx.filter fun (mask,_) => mask.testBit (v-1)).map Prod.snd
  let reversed := orientationSlots.zipIdx.any fun (s,i) => s == v-1 && orientation.testBit i
  if reversed then pair.reverse else pair

end Levine.GraphRecord
