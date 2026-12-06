import LeanVerify.Invariants
namespace LeanVerify
theorem veritas_venus_mapper_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veritas_venus_mapperMint st amt val = none := by
  simp [veritas_venus_mapperMint, hLock]

theorem veritas_venus_mapper_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veritas_venus_mapperUnitCostWei) : veritas_venus_mapperMint st amt val = none := by
  unfold veritas_venus_mapperMint
  simp [Nat.not_le_of_lt hUnder]

theorem veritas_venus_mapper_zero_owner_rejected (st : ContractState) :
    veritas_venus_mapperAcceptOwner st 0 = none := by
  simp [veritas_venus_mapperAcceptOwner]
end LeanVerify
