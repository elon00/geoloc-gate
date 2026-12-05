import LeanVerify.Transitions
namespace LeanVerify
def geoloc_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= geoloc_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
