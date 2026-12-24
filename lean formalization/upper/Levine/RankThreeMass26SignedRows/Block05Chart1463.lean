import Levine.RankThreeMass26SignedRows.Block05Chart1463Price
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup000
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup001
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup002
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup003
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup004
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup005
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup006
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup007
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup008
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup009
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup010
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup011
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup012
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup013
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup014
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup015
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup016
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup017
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup018
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup019
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup020
import Levine.RankThreeMass26SignedRows.Block05Chart1463cellGroup021

namespace Levine.RankThreeMass26Signed

def circuitBlock5Chart1463 : Verified := ⟨Split1463.receipt, by
  apply test_of_parts
  · exact Split1463.price_ok
  · change (Split1463.cellGroup000 ++ Split1463.cellGroup001 ++ Split1463.cellGroup002 ++ Split1463.cellGroup003 ++ Split1463.cellGroup004 ++ Split1463.cellGroup005 ++ Split1463.cellGroup006 ++ Split1463.cellGroup007 ++ Split1463.cellGroup008 ++ Split1463.cellGroup009 ++ Split1463.cellGroup010 ++ Split1463.cellGroup011 ++ Split1463.cellGroup012 ++ Split1463.cellGroup013 ++ Split1463.cellGroup014 ++ Split1463.cellGroup015 ++ Split1463.cellGroup016 ++ Split1463.cellGroup017 ++ Split1463.cellGroup018 ++ Split1463.cellGroup019 ++ Split1463.cellGroup020 ++ Split1463.cellGroup021).all (cellPart Split1463.receipt) = true
    simp only [List.all_append, Split1463.cellGroup000_ok, Split1463.cellGroup001_ok, Split1463.cellGroup002_ok, Split1463.cellGroup003_ok, Split1463.cellGroup004_ok, Split1463.cellGroup005_ok, Split1463.cellGroup006_ok, Split1463.cellGroup007_ok, Split1463.cellGroup008_ok, Split1463.cellGroup009_ok, Split1463.cellGroup010_ok, Split1463.cellGroup011_ok, Split1463.cellGroup012_ok, Split1463.cellGroup013_ok, Split1463.cellGroup014_ok, Split1463.cellGroup015_ok, Split1463.cellGroup016_ok, Split1463.cellGroup017_ok, Split1463.cellGroup018_ok, Split1463.cellGroup019_ok, Split1463.cellGroup020_ok, Split1463.cellGroup021_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
