import LeanVerify.Invariants
namespace LeanVerify
theorem murmur_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : murmurMint st amt val = none := by
  simp [murmurMint, hLock]

theorem murmur_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * murmurUnitCostWei) : murmurMint st amt val = none := by
  unfold murmurMint
  simp [Nat.not_le_of_lt hUnder]

theorem murmur_zero_owner_rejected (st : ContractState) :
    murmurAcceptOwner st 0 = none := by
  simp [murmurAcceptOwner]
end LeanVerify
