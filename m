Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001959;
	b=EZVKR2+pvWRjt+bdw4F4zH4r9Ybz/jZLCmI9JoP6Gvd0VRXf4ZqNR2bKjkYH3fxZSPhW
	 1oCYpNtULCu6oveWjX9jeiK4jhCqdYIuMXFpi5/9gNpfmaLGL9PlcdCFbCi4p97hpfibw
	 6UfahlDrTMW0OKJTrYwSQnSy/9DfMEViLmouDBCITHu8ZLBJnQzSbBOaZvjNu/Gg3Xk8n
	 ZWoUhzKPEQaNaHJqKkAU9maofFOHRsGAfjqMObg4oKBWYiIg+fCqU30xlffdqpB4dQW4/
	 20mMf6kHSHRCoZut9SmbLmVMJ2M4BVg7aKdwNQcDOUk5qsM5WZniAmKVk2Gy/mohfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oI8doq/ll5rkzmq+9jkKpWAP/W7x7sOa+gqFhw9NEIc=;
	b=R7KkAJpaLODw3lFURMWdADBgrrqXN0pED7PntRLjk1f7+WurQWJJLVT5wZEAfx6hNdYl
	 lx0r1p/iHKIAwDcQ3K28lGV72UIls3LXTHsribiEYcu5kdxHnbl5/iqaSB8FYNdWkXvYo
	 GJ3OeYmPPqEul4jgLZSQtmj0dnU16XLkc/A6McQPyhwtyKOGdIee/HJAoOYSUq8MvD4tk
	 oHjzBW/Ceu12UzGFmsi+IxShwNN2tvsBR7sT4ew/Sl8e2h/of0OjeDcbgQuywfwrphwMN
	 OgENlCId+1GsuHiKaCQn1vB9SFurZF3/fQpGpdJREQ4XMC2IMVz3A2r1BLNzxp55IQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5WyOrWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C150F606A31A;
	Wed, 23 Dec 2026 04:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5WyOrWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382581F000D9;
	Wed, 23 Dec 2026 04:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001959;
	bh=oI8doq/ll5rkzmq+9jkKpWAP/W7x7sOa+gqFhw9NEIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5WyOrWW/XngNxCWcLYjlr0dW5E4CzU5QMqIMDurbHVqu1osKv+JPFOClQvem0hT9
	 Gs/VIcSNtAJNgjXs6U/qA3bipga1YNURr1CtTnZNMmf3jYHYoXKprTlWyocusi8Qcy
	 TYN4TFg77WNy4pxyW8tWhwv+nkhWY7NuPmAxBpldyOGL5gu4B6wuOHbOfmZqVRbYij
	 SUYyLOatRkADMdJ9ufy0ABHkHUnCj+/kSAB2AVDebzHhvXEmAIInbi3UfFibBH3RVf
	 Fbl51Js07Rj6rZNGv1o50zZw1oWUe0jW/7qMnA34E+rH8sPiXJ4+ou6NybLhunMyP8
	 /R5VVXCV+dZyA==
Message-ID: <sashiko-outbox-285550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 86/86] KVM: arm64: pvm: Limit TLB maintenance after
 a shadow leaf fault
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-87-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-87-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:59:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: race on kern_pgd and root_changed after
  mrmap->map_lock unlock
- [Medium] KVM: arm64: unconditional kvm_pvm_set_kern_pgd() when
  root_changed is false
- [Medium] KVM: arm64: redundant broadcast TLBIs in pvm_vm_mem_abort()
--

commit c9fffedad11f2837bcc06091b684a3d671f15af2
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Limit TLB maintenance after a shadow leaf fault

This commit updates pvm_vm_mem_abort() to check whether the last PGD
entry of the kernel run root changed before keeping a context-wide TLB
flush.  Otherwise it invalidates only the faulting VA when the update
did not return -EAGAIN and did not already flush the TLB.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index e0d4b257184fa..023786c5d9dcf 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -2504,12 +2505,21 @@ static int pvm_vm_mem_abort(const struct kvm_s2_f=
ault_desc *s2fd)
>  		kvm_pvm_rmap_check(s2fd->mmu, addr, gfn);
>  	kvm_pvm_rmap_end(s2fd->mmu);
> =20
> -	if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret)
> -		kvm_pvm_set_kern_pgd(vcpu->arch.skern_mmu,
> -				     READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]));
> -	if ((!ret || ret =3D=3D -EAGAIN) &&
> -	    (!tlb_flushed || (s2fd->s1 && kvm_pvm_is_kernel_va(addr))))
> -		kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);
> +	if (!ret || ret =3D=3D -EAGAIN) {
> +		bool root_changed =3D false;
> +
> +		if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret) {
> +			struct kvm_pvm_mmu *mmu =3D vcpu->arch.skern_mmu;
> +			kvm_pte_t entry =3D READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]);
> +
> +			root_changed =3D pgd_val(READ_ONCE(mmu->kern_pgd[PTRS_PER_PGD - 1])) =
!=3D entry;
> +			kvm_pvm_set_kern_pgd(mmu, entry);

[Severity: Medium]
Should kvm_pvm_set_kern_pgd() be guarded by if (root_changed)?

kvm_pvm_set_kern_pgd() calls set_pgd(), writing the shared TTBR1_EL1
root PGD slot and emitting dsb(ishst) and isb().  Since vCPUs share
skern_mmu, writing the unchanged entry on every kernel fault dirties
that cacheline across CPUs and adds unnecessary barriers.

> +		}
> +		if (root_changed || ret =3D=3D -EAGAIN)
> +			kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);

[Severity: Medium]
Can a concurrent vCPU on the same skern_mmu observe root_changed as
false and resume guest execution before the root-change context flush
completes?

pvm_vm_mem_abort() holds only read_lock(&kvm->mmu_lock), and
kvm_pvm_rmap_end() drops the per-MMU mrmap->map_lock before checking
root_changed, updating kern_pgd, and flushing the context.  Because
vCPUs share skern_mmu via pvm_get_mmu(), two faults racing on the first
population of pgt->pgd[PTRS_PER_PGD - 1] can interleave:

CPU0                                  CPU1
kvm_pvm_rmap_begin()
  map addr0 (pgt->pgd[last] =3D E0)
kvm_pvm_rmap_end()
                                      kvm_pvm_rmap_begin()
                                        map addr1 under E0
                                      kvm_pvm_rmap_end()
                                      root_changed =3D true
                                      kvm_pvm_set_kern_pgd(mmu, E0)
reads kern_pgd[last] =3D=3D E0
root_changed =3D false
skips __kvm_tlb_flush_vmid()
resumes guest  <-- flush pending
                                      __kvm_tlb_flush_vmid()

Moving the root_changed check, kern_pgd update, and root-change
__kvm_tlb_flush_vmid() before kvm_pvm_rmap_end() would serialize the
root update and its context flush across vCPUs sharing skern_mmu.

> +		else if (!tlb_flushed)
> +			kvm_pvm_flush_shadow_tlb_ipa(s2fd->mmu, addr, 3);
> +	}

[Severity: Medium]
Does this issue redundant broadcast TLBIs on translation faults and on
permission-fault -EAGAIN retries?

When !perm_fault succeeds without a root change,
kvm_pvm_flush_shadow_tlb_ipa() broadcasts vaae1is or vae1is on every
4 KiB fault.  If kvm_pgtable_stage2_map() replaced a valid leaf,
stage2_try_break_pte() already called __kvm_tlb_flush_vmid_ipa() for it.

On a 0 -> valid leaf install, kvm_pgtable_stage2_map() already ends with
dsb(ishst), so broadcasting a cross-CPU TLBI on every first-touch fault
is unnecessary.

Similarly, on perm_fault with -EAGAIN, kvm_pgtable_stage2_relax_perms()
already calls __kvm_tlb_flush_vmid_ipa_nsh() with TLBI_TTL_UNKNOWN (a
full broadcast flush), and the ret =3D=3D -EAGAIN branch here then calls
__kvm_tlb_flush_vmid() back-to-back.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D86
