import LeanVerify.Transitions
namespace LeanVerify
def hashkey_yield_aggregator_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_yield_aggregator_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
