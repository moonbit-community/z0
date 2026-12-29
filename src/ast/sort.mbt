///|
#derive(Eq)
pub(all) enum SortKind {
  BoolSort
  IntSort
  UninterpretedSort(String)
}

///|
#deprecated
#doc(hidden)
pub extend SortKind with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct Sort {
  id : @util.SortId
  name : String
  kind : SortKind
  family : FamilyId
}

///|
#deprecated
#doc(hidden)
pub extend Sort with Eq::{not_equal, equal}
