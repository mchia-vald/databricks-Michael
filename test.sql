SELECT
	dim_user.k_user,
	dim_user.bk_DataSource,
	dim_user.Name as UserName,
	dim_user.Email,
	CASE
		WHEN LOWER(dim_user.EmailVerified) = 'email verified' THEN INITCAP(dim_user.EmailVerified)
		WHEN LOWER(dim_user.EmailVerified) = 'email unverfieid' THEN INITCAP(dim_user.EmailVerified)
		ELSE 'N/A'
	END AS EmailValidityFlag
FROM
	prd_euw_gold.prd_euw_gold_valdidentity.prd_euw_gold_valdidentity_dim_users dim_user
WHERE
	dim_user.Name = 'Almarie Botha'


	
-- email most likely cleaned as gold level
-- if neither verified nor unverified -> add explanation to dashboard about why to avoid q's
-- [REDACTED] most likely just due to my current access.
-- Add email in Usage Overview tab add but also add the EmailValidityFlag
	
	
--	select us.* from prd_euw_gold.prd_euw_gold_valdidentity.prd_euw_gold_valdidentity_fct_user_team us
--	inner join prd_euw_gold.prd_euw_gold_valdidentity.prd_euw_gold_valdidentity_dim_users du
--	on us.k_user = du.k_user
--	where du.Name = 'Almarie Botha'