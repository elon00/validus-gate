import LeanVerify.Transitions
namespace LeanVerify
def validus_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validus_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
