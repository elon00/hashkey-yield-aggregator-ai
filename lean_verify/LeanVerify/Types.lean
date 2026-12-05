-- Grounded in hashkey-yield-aggregator-ai (contracts/HKYIELDProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_yield_aggregator_aiUnitCostWei : Nat := 100000
def hashkey_yield_aggregator_aiMaxCap : Nat := 10000
def hashkey_yield_aggregator_aiDecimals : Nat := 9
inductive HashkeyYieldAggregatorAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
