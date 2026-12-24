import Levine.RankThreeMass26SignedRows.Block06Chart1503Price
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup000
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup001
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup002
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup003
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup004
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup005
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup006
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup007
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup008
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup009
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup010
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup011
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup012
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup013
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup014
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup015
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup016
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup017
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup018
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup019
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup020
import Levine.RankThreeMass26SignedRows.Block06Chart1503cellGroup021

namespace Levine.RankThreeMass26Signed

def circuitBlock6Chart1503 : Verified := ⟨Split1503.receipt, by
  apply test_of_parts
  · exact Split1503.price_ok
  · change (Split1503.cellGroup000 ++ Split1503.cellGroup001 ++ Split1503.cellGroup002 ++ Split1503.cellGroup003 ++ Split1503.cellGroup004 ++ Split1503.cellGroup005 ++ Split1503.cellGroup006 ++ Split1503.cellGroup007 ++ Split1503.cellGroup008 ++ Split1503.cellGroup009 ++ Split1503.cellGroup010 ++ Split1503.cellGroup011 ++ Split1503.cellGroup012 ++ Split1503.cellGroup013 ++ Split1503.cellGroup014 ++ Split1503.cellGroup015 ++ Split1503.cellGroup016 ++ Split1503.cellGroup017 ++ Split1503.cellGroup018 ++ Split1503.cellGroup019 ++ Split1503.cellGroup020 ++ Split1503.cellGroup021).all (cellPart Split1503.receipt) = true
    simp only [List.all_append, Split1503.cellGroup000_ok, Split1503.cellGroup001_ok, Split1503.cellGroup002_ok, Split1503.cellGroup003_ok, Split1503.cellGroup004_ok, Split1503.cellGroup005_ok, Split1503.cellGroup006_ok, Split1503.cellGroup007_ok, Split1503.cellGroup008_ok, Split1503.cellGroup009_ok, Split1503.cellGroup010_ok, Split1503.cellGroup011_ok, Split1503.cellGroup012_ok, Split1503.cellGroup013_ok, Split1503.cellGroup014_ok, Split1503.cellGroup015_ok, Split1503.cellGroup016_ok, Split1503.cellGroup017_ok, Split1503.cellGroup018_ok, Split1503.cellGroup019_ok, Split1503.cellGroup020_ok, Split1503.cellGroup021_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
