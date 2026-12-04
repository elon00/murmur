import LeanVerify.Correctness
namespace LeanVerify
def murmurInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (murmurMint murmurInit 2 (2 * murmurUnitCostWei)).isSome = true := by decide
example : murmurMint { murmurInit with locked := 2 } 1 murmurUnitCostWei = none := by decide
example : murmurAcceptOwner murmurInit 0 = none := by decide
end LeanVerify
