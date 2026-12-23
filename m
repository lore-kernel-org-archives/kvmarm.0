Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001537;
	b=dPpBmJ5jOUXu4iUk9Yw0BUYdFQ2Xq/erCegRz5LimhnqlhJpUxeeIBsMId6q35By6feD
	 3NggiXs8hmnNEoak3G7/2YWBdzpwK1l9fOzxXz4FHj0d5o9dFdCM0wIGrQiwDKClKKUWb
	 6/c1TSBtHGTTUGHOJRdZ/DgF3lwTW4YjjOke1Zd2Mes/vIhJ3Ty64h93UOYHbD0H5q2oT
	 5SVErIUApOqaRbEYtPgF5AQBtdcOLVN2ZY2CnMhE6amffpSPBIaQtqInJM+pdBjshjZB8
	 sPx12IhtzKwOj0Yi4BS3PEg2QQtk/S37bxG2mXLuKlhJHrdjlHPc+3LNSCNc4K0KnVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=14oTpRdBzzxPldkU6rb8/lhJbNEyIYCBXUkS25atsTw=;
	b=YVY/E19bHVh+dUsB7vj6PU+oBkRQPdJvO+of1n7eL7ITPonSpXCENU5nXW2tU4iFK4zh
	 w7GkKjgb2XGauP8Lv3oLBSQ0qCsP0t9Lm2uqV9ZIbQ8mAo3XCkBhxvSfFp0YYGYIDa8cL
	 E0+mBinHE3d3e8rdvRrU4aw3RwbXby8hmN0Cxgj93e6mqWTv7drzAYYIef+RzN6PPrr+d
	 cZnGB5SPe9DRHkexK1J9YaXvPLNUYWp+/1O23KuW9DKJ7g2sE4sKdWTqc2AuHvLpJJ+lJ
	 +sLs7nj+J+YcwwKSGkgKy4aDsNOwMQE8S8aLM/Uz6bDB7dfb2LdQ05zDRDS5tveBbXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsYBoRtg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478F9606A31A;
	Wed, 23 Dec 2026 04:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsYBoRtg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A166C1F000E4;
	Wed, 23 Dec 2026 04:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001536;
	bh=14oTpRdBzzxPldkU6rb8/lhJbNEyIYCBXUkS25atsTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FsYBoRtgBawopqYNPyjPY8c4o/PzjmpQUKxh90tVEKcxYK1PvV8YIupKTcPRWrgH/
	 ubYc/BiF/2i3dkiHIfHv4lOATAKx8xv7rOB7i1RkE7owIUJknqq4yIAmpHEN9vNM8Q
	 XMYGniErdfxIUn4rSmZyAHuN3/eR45qfaYDV0XJXD0HV6e33AbHEDZt9WBondH2iwv
	 4sgyLEW35U+mhp21d/NlDWuP3pGd3XdN6TwbZOIIB4f/SanGvdpzHlkzP62DnUxG/u
	 QqMK9iBxyMrb+Evo8YGpE6Oh/9g2ozRvCUIwimz6dz8uXzM1chxzYcsXNS2REKsYGD
	 3vZXKeqWlZWsg==
Message-ID: <sashiko-outbox-285534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 75/86] KVM: arm64: pvm: Scope shadow TLB
 invalidation to the affected contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-76-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-76-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:52:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: pvm: redundant vmalle1is flush for kernel MMUs in
  pvm_unmap_mmu()
- [Medium] KVM: arm64: pvm: broadcast escalation in
  kvm_pvm_flush_shadow_tlb_ipa_nsh()
- [Low] KVM: arm64: stale comment in pvm_wp_all() on
  __kvm_tlb_flush_vmid()
--

commit de6417c63a37bfbbf424769fa5298911237414bf
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Scope shadow TLB invalidation to the affected contexts

This commit scopes PVM shadow TLB invalidations by address, ASID, or
subtree instead of issuing full vmalle1is broadcasts on every flush, and
adds a trailing shadow TLB flush to pvm_unmap_mmu().

[ ... ]

> diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
> index d6ecc65fb54a2..1728fd4aa6b6f 100644
> --- a/arch/arm64/kvm/hyp/vhe/tlb.c
> +++ b/arch/arm64/kvm/hyp/vhe/tlb.c

[ ... ]

> @@ -212,7 +215,10 @@ void __kvm_tlb_flush_vmid(struct kvm_s2_mmu *mmu)
>  	struct tlb_inv_context cxt;
> =20
>  	if (is_pvm_mode()) {
> -		pvm_tlb_flush_all();
> +		if (mmu =3D=3D &mmu->arch->mmu)
> +			pvm_tlb_flush_all();
> +		else
> +			kvm_pvm_flush_shadow_tlb(mmu);
>  		return;
>  	}

[Severity: Low]
Should the comment in arch/arm64/kvm/mmu.c:pvm_wp_all() be updated to
match this change?  It still says that PVM's __kvm_tlb_flush_vmid()
performs vmalle1is regardless of the MMU passed in, whereas non-main user
shadow MMUs now flush only their own ASID:

arch/arm64/kvm/mmu.c:pvm_wp_all() {
	...
	/*
	 * PVM's __kvm_tlb_flush_vmid() performs vmalle1is regardless of the
	 * MMU passed in, so this also invalidates the user and kernel shadow
	 * roots protected above.
	 */
	kvm_call_hyp(__kvm_tlb_flush_vmid, &kvm->arch.mmu);
	...
}

pvm_wp_all() passes &kvm->arch.mmu so its runtime flush is unchanged, but
the stale comment can mislead future callers passing a shadow MMU.

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index ccbcbae847665..07ba6627ff8b1 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c
> @@ -424,6 +424,7 @@ static void pvm_unmap_mmu(struct kvm_pvm_mmu *mmu, bo=
ol may_block)
>  		kvm_stage2_unmap_range(&mmu->mmu, 0,
>  				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
>  	}
> +	kvm_pvm_flush_shadow_tlb(&mmu->mmu);
>  }

[Severity: Medium]
Does this trailing kvm_pvm_flush_shadow_tlb() repeat a full vmalle1is
broadcast for kernel shadow MMUs?

In the mmu->kern_pgd branch just above, pvm_unmap_mmu() already detaches
the borrowed guest subtree via kvm_pvm_set_kern_pgd(mmu, 0) and calls
__kvm_tlb_flush_vmid(&mmu->mmu), which broadcasts vmalle1is.  Because
stage2_unmap_defer_tlb_flush() returns false in PVM mode,
kvm_stage2_unmap_range() also flushes synchronously, leaving no pending
kernel invalidation.

pvm_unmap() calls pvm_unmap_mmu() for every used or active entry in
skern_mmus, doubling the system-wide vmalle1is broadcasts on VM-wide
invalidations.  Moving kvm_pvm_flush_shadow_tlb() into the else branch
would keep the ASID flush for user shadows without duplicating the kernel
broadcast.

> diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
> index 64db0f0940c4d..ad2dbf1435fd1 100644
> --- a/arch/arm64/kvm/pvm/tlbi.c
> +++ b/arch/arm64/kvm/pvm/tlbi.c

[ ... ]

> +void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, =
int level)
> +{
> +	/* Permission grants may leave other CPUs to fault on their old permiss=
ions. */
> +	if (level !=3D KVM_PGTABLE_LAST_LEVEL) {
> +		kvm_pvm_flush_shadow_tlb_ipa(mmu, addr, level);
> +		return;
> +	}

[Severity: Medium]
Can this fallback escalate a local non-shareable flush into an
inner-shareable broadcast?

The sole caller of __kvm_tlb_flush_vmid_ipa_nsh() is
kvm_pgtable_stage2_relax_perms(), which passes TLBI_TTL_UNKNOWN whenever
stage2_update_leaf_attrs() returns -EAGAIN during a concurrent permission
fault.  Because TLBI_TTL_UNKNOWN is not KVM_PGTABLE_LAST_LEVEL (nor 1 or
2), kvm_pvm_flush_shadow_tlb_ipa() falls through to
kvm_pvm_flush_shadow_tlb() and broadcasts vmalle1is or aside1is across all
CPUs.

Immediately afterward, pvm_vm_mem_abort() sees -EAGAIN and calls
__kvm_tlb_flush_vmid(), issuing a second back-to-back broadcast.  Falling
back to a local vmalle1 with dsb(nsh) and isb() here would preserve the
non-shareable behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D75
