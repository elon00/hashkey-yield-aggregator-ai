import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_yield_aggregator_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_yield_aggregator_aiMint st amt val = none := by
  simp [hashkey_yield_aggregator_aiMint, hLock]

theorem hashkey_yield_aggregator_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_yield_aggregator_aiUnitCostWei) : hashkey_yield_aggregator_aiMint st amt val = none := by
  unfold hashkey_yield_aggregator_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_yield_aggregator_ai_zero_owner_rejected (st : ContractState) :
    hashkey_yield_aggregator_aiAcceptOwner st 0 = none := by
  simp [hashkey_yield_aggregator_aiAcceptOwner]
end LeanVerify
