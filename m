Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000024;
	b=Z5yQGyKWiw1W58bEZWnh+U1F4HGEnPAYHVf+Kn6oX4GJ1mJoXkfFmQ3NlZrzxQ5opPVt
	 hIkE1byQamjQM4b6/KAC/FgAocbIPO2eOl0CPcgNMZAFNQB8TdC862Dzbn2Ta4Ap74BGV
	 gS/RmVzykzICkBfcXqyjLohTfAnifsMY0sGZjlK+MlvizTV3YdDu0xTtpnjlcEqRca0Zy
	 5hjmoQ1S/L1aZ1cexC9F7gxl602ROXI5+N9Z+JmGgy4LU/UlgGI7DrWD3ip5PWuTQGOW/
	 678GBH3vN4FlxVPvrHRFS4EOzAi8RyPP7yhxaYdeW8gbsNkgTTT+MICgbs6K7sbhSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9ryrXCyxHLOisTsbTTOG2EmbqeimCEuqId94XimNlF0=;
	b=qo4WaG5znfIxIWuqZDbr84zseZoGnZPBvI2KQj01fjGbiOiHwCiBdGq37evLoCkbZkzy
	 l8bQlX1Ii76TObEHPqjMRgNj3bKxrMdigjLrQIrZ+3oW1ftaGvExOtcwmqr/MR1mfjhgj
	 RNssza3ASgx9V1evOBwQWAWTWWcEmLzVmxsrCaLfgLdzJp/Ozg2K6JedPgYsP9B5QyGfC
	 tn1YniD/UpZEm/KjJIH3117lmBEBf/FWNEVBx6E0qYUJ8SsNN1pP7PNiZONO0TvUdtaTl
	 O+K2Bt9LUc+kvMVQHlX3Qx2DiLeH6rZ/XHqfQETpcmvD0FYj1bvPtmg5ubm8YID2rxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puw3Eg1g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3070D606A31A;
	Wed, 23 Dec 2026 04:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puw3Eg1g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0A171F000D9;
	Wed, 23 Dec 2026 04:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000024;
	bh=9ryrXCyxHLOisTsbTTOG2EmbqeimCEuqId94XimNlF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Puw3Eg1gVkCoubhr/Xt+vpI32FAQA3d9yBERwV56JrY7mkvxhoW+F/ituNXYb4n9R
	 GaoXW85oHz08l/UUUUeB1vUc8TAMj1TldcAcWuEf8dUlQnjF80zfDhETSLJDzxYNf0
	 7dBwYPwAeu58s73NjzBan/w6bLpiefGDbbgMmfq9rtoOFtSMKkzDLcWYEHsHtoGg4o
	 COpWSYf9S0BnJ8slxM3MlHMNtWASg7HYvI6SeJ4dob3i96av5OJBepjpuAmhgOEJ/k
	 ZaZcvaMDAvsLa1BiygaetlkqPUUU5iGncGV6lzVGZimZ1+GmN3P6HePtBG11tfLQ8T
	 aJeu23rLLdKhw==
Message-ID: <sashiko-outbox-285486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 45/86] KVM: arm64: pvm: Encode shadow permissions in
 stage-1 descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-46-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-46-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:27:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: arm64: pvm_s1_set_prot_attr() sets SH bits colliding with
  LPA2 PA
- [Medium] KVM: arm64: pvm_s1_set_prot_attr() leaves PXN clear on
  executable leaves
- [Medium] KVM: arm64: pvm_s1_set_prot_attr() omits AF on MMU-off shadow
  leaves
--

commit 327240d113819c842ed01ed05f81deac7d37c977
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Encode shadow permissions in stage-1 descriptors

This commit adds stage-1 attribute encoding for PVM shadow page-table leaves
and updates executable-mapping checks and permission relaxation to use
stage-1 descriptor bits in PVM mode.

> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index 642735ad00c0a..70a4cea5b9add 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c

[ ... ]

> @@ -747,6 +749,65 @@ static int stage2_set_prot_attr(struct kvm_pgtable *=
pgt, enum kvm_pgtable_prot p
>  	return 0;
>  }
> =20
> +static int pvm_s1_set_prot_attr(enum kvm_pgtable_prot prot,
> +				kvm_pte_t *ptep)
> +{

[ ... ]

> +	attr =3D FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_ATTRIDX, mtype);
> +	attr |=3D FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_AP, ap);
> +	attr |=3D FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_SH,
> +			   KVM_PTE_LEAF_ATTR_LO_S1_SH_IS);

[Severity: High]
Can setting KVM_PTE_LEAF_ATTR_LO_S1_SH unconditionally here corrupt the
decoded physical address on hosts with ARM64_HAS_LPA2?

KVM_PTE_LEAF_ATTR_LO_S1_SH and KVM_PTE_ADDR_51_50_LPA2 share bits [9:8].
When kvm_lpa2_is_enabled() is true, kvm_pte_to_phys() decodes bits [9:8]
as PA[51:50], so kvm_pte_follow() returns phys_to_virt(pa | (3ULL << 50))
and stage2_map_walker_try_leaf() panics in mm_ops->icache_inval_pou().

ARM64_HAS_LPA2 is enabled on 4K/VA48 hosts whenever ID_AA64MMFR0_EL1
advertises 4K LPA2, even with CONFIG_ARM64_LPA2 disabled and TCR_EL1.DS
clear.  In PVM mode, both SH handling and kvm_pte_to_phys()/kvm_phys_to_pte=
()
need to follow the host stage-1 format consistently.

> +	/*
> +	 * A leaf executable by either guest privilege stays executable
> +	 * at EL0: the virtual EL1 consumes the UXN bit too.
> +	 */
> +	if (!(prot & KVM_PGTABLE_PROT_X)) {
> +		attr |=3D KVM_PTE_LEAF_ATTR_HI_S1_PXN;
> +		attr |=3D KVM_PTE_LEAF_ATTR_HI_S1_UXN;
> +	}

[Severity: Medium]
Should KVM_PTE_LEAF_ATTR_HI_S1_PXN be set unconditionally on PVM shadow
leaves?

Both guest modes run at physical EL0, while the shadow tables remain live
in TTBR0_EL1 and TTBR1_EL1 during physical EL1 entry and exit.  For
read-only (AP_EL0_RO) and execute-only (AP_EL0_NONE) mappings, leaving PXN
clear makes guest-controlled pages executable at physical EL1.

The same issue appears in kvm_pgtable_stage2_relax_perms(), which clears
KVM_PTE_LEAF_ATTR_HI_S1_PXN alongside KVM_PTE_LEAF_ATTR_HI_S1_UXN.  Setting
PXN unconditionally here and clearing only UXN during relaxation would
preserve host EL1 PXN isolation.

> +	if (prot & KVM_PGTABLE_PROT_AF)
> +		attr |=3D KVM_PTE_LEAF_ATTR_LO_S1_AF;

[Severity: Medium]
Does making KVM_PTE_LEAF_ATTR_LO_S1_AF opt-in leave MMU-off shadow leaves
installed with AF=3D0?

In commit "KVM: arm64: pvm: Install shadow mappings on guest faults",
pvm_vm_mem_abort() skips adjust_shadow_s1_prots() when the guest MMU is
off, calling kvm_pgtable_stage2_map() without KVM_PGTABLE_PROT_AF.  Without
hardware AF updates, each 4 KiB fault then takes an extra AF VM exit.

On all hosts, a concurrent shared-walk fault on the same page also races
once AF becomes 1, because stage2_pte_needs_update() does not mask BIT(10):

CPU0 (vCPU 0)                       CPU1 (vCPU 1)
pvm_vm_mem_abort() (MMU off)        pvm_vm_mem_abort() (MMU off)
  kvm_pgtable_stage2_map()            ...
    installs leaf with AF=3D0
  AF becomes 1 (HW or mkyoung)
                                      kvm_pgtable_stage2_map(..., SHARED)
                                        stage2_pte_needs_update() -> true
                                        stage2_try_break_pte()  <-- BBM/TLBI
                                        stage2_make_pte()       <-- AF=3D0

Instead of returning -EAGAIN, CPU1 breaks the live entry, broadcasts TLBI,
repeats cache maintenance, and rewrites the leaf with AF=3D0 (potentially
downgrading permissions).  Setting KVM_PTE_LEAF_ATTR_LO_S1_AF unconditional=
ly,
like stage2_set_prot_attr(), would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D45
