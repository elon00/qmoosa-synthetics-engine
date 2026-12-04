import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_synthetics_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_synthetics_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
