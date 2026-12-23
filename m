Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001915;
	b=Rhcz6wVkSvvdx1MUZR48Dqeq5KnvWQulJ4ocNKEnPGkOVPAVAEM3zRrqIOMJdfbhRvUm
	 zJUMAxMr9Sd+mR0JgJKlj/ApNYQQ67v1nCFQ70S9l+WpYMa9jfJVwkgKnTdURrv5ZPPq9
	 8WbMfPSX/BDFq+UPGXu2u2RfXQEK9inev2Smg3t8FOsrNEbUcv0Zt7dRb7SgDjt8NcSnk
	 3OX8EtLYH68kZVvKbb5lFw7Woq7md86wB1hW69zpY62T5DSVEy8QI/jkuooY65gdXi2hX
	 14lAU+R5YnPuDMoUH3whMZT9q8ht9KsKJ/7PVU0lyUlYdyR3axwjpj+yhkG1cktb/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ng03y2s/8acqQBxMCjBBMZZ/YsOdddPV7EECbIUmk24=;
	b=jLvi47445NgRDxyLMddaz+1EYAKqTsK9tqZZVz8I0Xz2+XzwkuemrwHtGDuUhWSZsdyT
	 wsvCqJYbSwZrJCVTMs0OJQP2lv7x5YAKj3/ohpT72wlHMZzOEpBxSJI1nY7eaPDc1q7qP
	 A/a9Wl1iD0JALtDE4YQ78sfjS4SQhZ6NMTnyd5fRGRQAD+9yOiOJTzAoUuWoOFr87Zyeo
	 3CF+HYsjmF2wBfc4E+nw4Crlg6GdVM3e7yY+kSVeyhre9mJqEY6xoVs3l34X0Zkj2YpMX
	 uqMZmqRKsxP4Jy3vyS+OAYHQixeqx75Iz9F8yPeJmFvtbYzYCcCx4Z/5E///yMZ0mOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkUvdDn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E7B606A31A;
	Wed, 23 Dec 2026 04:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkUvdDn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DFC81F000D9;
	Wed, 23 Dec 2026 04:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001915;
	bh=ng03y2s/8acqQBxMCjBBMZZ/YsOdddPV7EECbIUmk24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DkUvdDn8ansy0XDorMk1FWaEddWW8hfoEPTy0/Lsh4B//3INwxof2qcqugcjDv/oR
	 jKOdWnbUNtrm9VT4a+K0KtHK9uywalxNsSsS7tvghtohgfDcRhlLSYD1f1IxhBq6eU
	 HIEq8QJbQkatryvRJTmW6vh3B4QG+SPz/UMObvbMR/nLRKb9u8L1ju+mxFaN7mrMjx
	 IqozK0JClpGE2y+fyw2qhPvaxlOTsHtPG+OiawYtEypiHnZAjtRlivhKgac5TvWcqq
	 504skQnyp+QhaKsGLcCviuiBybEOCRdWybocG713hFcRSlf+441bGppyQSGX31Mrar
	 zWbneEJP1FdMw==
Message-ID: <sashiko-outbox-285549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 84/86] KVM: arm64: pvm: Emulate range and Outer
 Shareable TLBIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-85-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-85-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:58:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: arm64: unbatched non-preemptible 8 GiB range TLBI walk
  under mmu_lock
- [Medium] KVM: arm64: pvm: unbatched range TLBIs regress user shadow
  flushes
- [Low] KVM: arm64: pvm: duplicate OS TLBI switch and dead decode cases
- [Low] KVM: arm64: pvm: open-coded TLBI range masks and DS bit in
  pvm_tlbi_range()
--

commit fc4d9a7c1509517c220ab7254373486d1da215eb
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate range and Outer Shareable TLBIs

This commit caps ID_AA64ISAR0_EL1.TLB at 2 for PVM guests and adds
emulation for Outer Shareable and range EL1 TLBI instructions, dispatching
4 KiB range invalidations to kvm_pvm_unmap_shadow_range_asid() and
kvm_pvm_unmap_shadow_range().

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 1e617834f9198..92d72cb9ccf23 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c
> @@ -905,14 +905,22 @@ void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16=
 asid)
>  	kfree(batch);
>  }
> =20
> -void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
> +void kvm_pvm_unmap_shadow_range_asid(struct kvm *kvm, u64 addr, u64 size,
> +				     u16 asid)
>  {

[ ... ]

> @@ -922,12 +930,17 @@ void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 a=
ddr, u16 asid)
>  		enum kvm_pgtable_prot keep =3D pvm_asid_matches(user, asid) ? 0 :
>  						 KVM_PGTABLE_PROT_PVM_NONGLOBAL;
> =20
> -		pvm_unmap_selected(user, addr, PAGE_SIZE, keep, NULL);
> +		pvm_unmap_selected(user, addr, size, keep, NULL);
>  	}

[Severity: Medium]
Does passing batch =3D NULL here regress user range TLB invalidations
between 2 MiB and 8 GiB?

Exposing ID_AA64ISAR0_EL1.TLB =3D 2 raises a Linux guest's
__flush_tlb_range_limit_excess() limit from 2 MiB to 8 GiB, shifting user
range flushes such as munmap() from batched ASIDE1IS into RVAE1IS/RVALE1IS.
With batch =3D NULL, stage2_unmap_selected_walker() falls back to per-4 KiB
leaf broadcast TLBIs under write_lock(&kvm->mmu_lock) instead of
coalescing 64 leaves per flush.

For unrelated user contexts with tlbi_broad set, pvm_unmap_selected() also
widens the walk to the full user VA space and evicts THP/contiguous leaves
(which lack KVM_PGTABLE_PROT_PVM_NONGLOBAL).

Later commit "KVM: arm64: pvm: Batch targeted invalidation of kernel
shadow ranges" only batches kernel ranges, leaving
kvm_pvm_unmap_shadow_range_asid() unbatched.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
> index e778f29172c73..4518f4ca9627d 100644
> --- a/arch/arm64/kvm/pvm/tlbi.c
> +++ b/arch/arm64/kvm/pvm/tlbi.c

[ ... ]

> @@ -242,20 +245,73 @@ static enum pvm_tlbi_op pvm_decode_tlbi(u32 insn)
>  	case OP_TLBI_VAALE1:
>  	case OP_TLBI_VAALE1IS:
>  		return PVM_TLBI_VA_ALL_ASIDS;
> +	case OP_TLBI_VMALLE1OS:
> +		return features >=3D 1 ? PVM_TLBI_ALL :
> +				       PVM_TLBI_UNSUPPORTED;
> +	case OP_TLBI_ASIDE1OS:
> +		return features >=3D 1 ? PVM_TLBI_ASID :
> +				       PVM_TLBI_UNSUPPORTED;
> +	case OP_TLBI_VAE1OS:
> +	case OP_TLBI_VALE1OS:
> +		return features >=3D 1 ? PVM_TLBI_VA_ASID :
> +				       PVM_TLBI_UNSUPPORTED;
> +	case OP_TLBI_VAAE1OS:
> +	case OP_TLBI_VAALE1OS:
> +		return features >=3D 1 ? PVM_TLBI_VA_ALL_ASIDS :
> +				       PVM_TLBI_UNSUPPORTED;

[ ... ]

> +static bool pvm_tlbi_range(u64 val, u64 tcr, u64 *start, u64 *size)
> +{
> +	u64 tg =3D FIELD_GET(GENMASK_ULL(47, 46), val);
> +	u64 scale =3D FIELD_GET(GENMASK_ULL(45, 44), val);
> +	u64 num =3D FIELD_GET(GENMASK_ULL(43, 39), val);
> +	u64 base, last;
> +
> +	/* Fall back to a full invalidation for unsupported encodings. */
> +	if (tg !=3D TLBI_TTL_TG_4K || (tcr & BIT_ULL(59)))
> +		return false;
> +	base =3D sign_extend64((val & GENMASK_ULL(36, 0)) << PAGE_SHIFT,
> +			     36 + PAGE_SHIFT);
> +	*size =3D (num + 1) << (5 * scale + 1 + PAGE_SHIFT);
> +	if (check_add_overflow(base, *size - 1, &last))
> +		return false;
> +
> +	/* Complex guest leaves are covered by the context tlbi_broad flag. */
> +	*start =3D base & PVM_SHADOW_S1_ADDR_MASK;
> +	return *size && *size - 1 <=3D PVM_SHADOW_S1_ADDR_MASK - *start;
> +}

[Severity: Low]
Can pvm_tlbi_range() reuse the existing TLBIR_*_MASK, __TLBI_RANGE_PAGES(),
and TCR_EL1_DS definitions from asm/tlbflush.h and asm/sysreg.h instead of
open-coding the raw bitmasks, BIT_ULL(59), and shift formula?

[ ... ]

> @@ -263,6 +319,18 @@ int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 =
insn)
>  	addr =3D kvm_pvm_shadow_s1_addr(val << 12);
>  	/* Revoke software mappings too, or hardware can refill stale translati=
ons. */
>  	write_lock(&vcpu->kvm->mmu_lock);
> +	/* Ordinary Outer Shareable forms still use complete shadow invalidatio=
n. */
> +	switch (insn & GENMASK(20, 5)) {
> +	case OP_TLBI_VMALLE1OS:
> +	case OP_TLBI_ASIDE1OS:
> +	case OP_TLBI_VAE1OS:
> +	case OP_TLBI_VALE1OS:
> +	case OP_TLBI_VAAE1OS:
> +	case OP_TLBI_VAALE1OS:
> +		kvm_pvm_unmap_shadows(vcpu->kvm, true);
> +		goto out_unlock;
> +	}

[Severity: Low]
Are the fine-grained enum returns for the non-range OP_TLBI_*OS cases in
pvm_decode_tlbi() dead code?

Because kvm_pvm_emulate_tlbi() intercepts all six non-range OP_TLBI_*OS
opcodes here and jumps to out_unlock, those five enum values never reach
switch (op).  Returning PVM_TLBI_ALL for all six opcodes in
pvm_decode_tlbi() would remove this duplicate switch and out_unlock.

[ ... ]

> @@ -273,11 +341,24 @@ int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32=
 insn)
>  	case PVM_TLBI_ASID:
>  		kvm_pvm_unmap_shadow_asid(vcpu->kvm, val >> 48);
>  		break;
> +	case PVM_TLBI_RANGE_ASID:
> +	case PVM_TLBI_RANGE_ALL_ASIDS:
> +		if (pvm_tlbi_range(val, ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1),
> +				   &addr, &size)) {
> +			if (op =3D=3D PVM_TLBI_RANGE_ASID)
> +				kvm_pvm_unmap_shadow_range_asid(vcpu->kvm, addr, size,
> +								val >> 48);
> +			else
> +				kvm_pvm_unmap_shadow_range(vcpu->kvm, addr, size);
> +			break;
> +		}
> +		fallthrough;

[Severity: High]
Can a single guest range TLBI spanning up to 8 GiB hold
write_lock(&vcpu->kvm->mmu_lock) without preemption long enough to stall
sibling vCPUs or trigger host soft lockups?

An EL1 guest can choose num and scale in pvm_tlbi_range() to request up to
8 GiB (2,097,152 4 KiB pages).  Both kvm_pvm_unmap_shadow_range_asid() and
kvm_pvm_unmap_shadow_range() walk every user or kernel shadow MMU with
may_block =3D false, executing per-4 KiB-leaf broadcast TLBIs and dcache
cleans without releasing mmu_lock.

Even after commit "KVM: arm64: pvm: Batch targeted invalidation of kernel
shadow ranges", user ranges, tlbi_broad full-root unmaps, and the
continuous non-preemptible mmu_lock hold remain.  Capping the targeted
range size to fall back to kvm_pvm_unmap_shadows(vcpu->kvm, true) would
bound the lock hold time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D84
