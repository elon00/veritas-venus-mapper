import LeanVerify.Security
namespace LeanVerify
theorem veritas_venus_mapper_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : veritas_venus_mapperMint st amt val = some st') :
    st'.totalSupply <= veritas_venus_mapperMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold veritas_venus_mapperMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem veritas_venus_mapper_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : veritas_venus_mapperMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold veritas_venus_mapperMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
