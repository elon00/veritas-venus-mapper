import LeanVerify.Transitions
namespace LeanVerify
def veritas_venus_mapperSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veritas_venus_mapperMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
