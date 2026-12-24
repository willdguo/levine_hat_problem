import Levine.RankThreeMass26SignedRows.Block06Chart1510Price
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup000
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup001
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup002
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup003
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup004
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup005
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup006
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup007
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup008
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup009
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup010
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup011
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup012
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup013
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup014
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup015
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup016
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup017
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup018
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup019
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup020
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup021
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup022
import Levine.RankThreeMass26SignedRows.Block06Chart1510cellGroup023

namespace Levine.RankThreeMass26Signed

def circuitBlock6Chart1510 : Verified := ⟨Split1510.receipt, by
  apply test_of_parts
  · exact Split1510.price_ok
  · change (Split1510.cellGroup000 ++ Split1510.cellGroup001 ++ Split1510.cellGroup002 ++ Split1510.cellGroup003 ++ Split1510.cellGroup004 ++ Split1510.cellGroup005 ++ Split1510.cellGroup006 ++ Split1510.cellGroup007 ++ Split1510.cellGroup008 ++ Split1510.cellGroup009 ++ Split1510.cellGroup010 ++ Split1510.cellGroup011 ++ Split1510.cellGroup012 ++ Split1510.cellGroup013 ++ Split1510.cellGroup014 ++ Split1510.cellGroup015 ++ Split1510.cellGroup016 ++ Split1510.cellGroup017 ++ Split1510.cellGroup018 ++ Split1510.cellGroup019 ++ Split1510.cellGroup020 ++ Split1510.cellGroup021 ++ Split1510.cellGroup022 ++ Split1510.cellGroup023).all (cellPart Split1510.receipt) = true
    simp only [List.all_append, Split1510.cellGroup000_ok, Split1510.cellGroup001_ok, Split1510.cellGroup002_ok, Split1510.cellGroup003_ok, Split1510.cellGroup004_ok, Split1510.cellGroup005_ok, Split1510.cellGroup006_ok, Split1510.cellGroup007_ok, Split1510.cellGroup008_ok, Split1510.cellGroup009_ok, Split1510.cellGroup010_ok, Split1510.cellGroup011_ok, Split1510.cellGroup012_ok, Split1510.cellGroup013_ok, Split1510.cellGroup014_ok, Split1510.cellGroup015_ok, Split1510.cellGroup016_ok, Split1510.cellGroup017_ok, Split1510.cellGroup018_ok, Split1510.cellGroup019_ok, Split1510.cellGroup020_ok, Split1510.cellGroup021_ok, Split1510.cellGroup022_ok, Split1510.cellGroup023_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
