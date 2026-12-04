import LeanVerify.Invariants
namespace LeanVerify
theorem battle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : battleMint st amt val = none := by
  simp [battleMint, hLock]

theorem battle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * battleUnitCostWei) : battleMint st amt val = none := by
  unfold battleMint
  simp [Nat.not_le_of_lt hUnder]

theorem battle_zero_owner_rejected (st : ContractState) :
    battleAcceptOwner st 0 = none := by
  simp [battleAcceptOwner]
end LeanVerify
