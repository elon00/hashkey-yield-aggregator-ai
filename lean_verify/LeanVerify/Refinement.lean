import LeanVerify.Correctness
namespace LeanVerify
def hashkey_yield_aggregator_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_yield_aggregator_aiMint hashkey_yield_aggregator_aiInit 2 (2 * hashkey_yield_aggregator_aiUnitCostWei)).isSome = true := by decide
example : hashkey_yield_aggregator_aiMint { hashkey_yield_aggregator_aiInit with locked := 2 } 1 hashkey_yield_aggregator_aiUnitCostWei = none := by decide
example : hashkey_yield_aggregator_aiAcceptOwner hashkey_yield_aggregator_aiInit 0 = none := by decide
end LeanVerify
