import LeanVerify.Invariants
namespace LeanVerify
theorem labx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : labxMint st amt val = none := by
  simp [labxMint, hLock]

theorem labx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * labxUnitCostWei) : labxMint st amt val = none := by
  unfold labxMint
  simp [Nat.not_le_of_lt hUnder]

theorem labx_zero_owner_rejected (st : ContractState) :
    labxAcceptOwner st 0 = none := by
  simp [labxAcceptOwner]
end LeanVerify
