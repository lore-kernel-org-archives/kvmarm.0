Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001679;
	b=UnluZu8zARzBqpIYjJZe10BfgVg0ND4KRR0TbjIeh+QQLwSu8A9O9aABeWEd+ZQc4o5t
	 /r9Da4uPKohn/y36fShcNQsz/3ng1iMM722/zVidU3qkYLh8FBk6FKdE7XOufEwvmJkc+
	 bYxKcJH1lm09Mdw4MoRxGzRhemR1lmqkz8DlmBKfu4/BkXKDp7vRejNL/QCW1kv2m+Tt1
	 bktx3RS2Unlwc/vv5WOJkLPrXVW8ZR5GII5ATg7O6ePEflwdOXbhHqTfaCvTxkEBXK8Aj
	 WPJWGoKzNqn/gar+iUShO5lxMC4V6XBPACpECuYYl7/JRNpbNk7i1HqGbzJSw6D7FyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hwI9fDq95tPXYI8fwxRnQqdG5AbWr1/R2XYwK5Y11vc=;
	b=YgZVeqOahxKvecWlU7/LokJ2cczWnuUWNLFpoO+E5M+ukn0D7Re48JaqsE5+tTuPh3Zb
	 yVBkYipS1bah6JfBRDI1JGKRxUIn5UvT6rOIv/kTZT7QE3z3luffKWtfEBA/MivxF2myQ
	 1Ri6a6hE9CFnSkj4ILI5rFPJvEQyFLAdzZasbdT14jofsHRT1cEHUizoXzzSZBNWGMXuB
	 URqHB5n/GMlviWxC7LKKiPg1N74GG6Sh0MpFRzOa3UIu0YjAPXCw+U0EiEtgHMPCwwBkm
	 wEO+eNDOQWDO77fgfcIjcaz9H6zd0WhAK4lT2p7wabQtqcimXkgZbRXLMn9WqpNb12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZfqK+WQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED40606A31A;
	Wed, 23 Dec 2026 04:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfqK+WQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD9C1F000DC;
	Wed, 23 Dec 2026 04:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001679;
	bh=hwI9fDq95tPXYI8fwxRnQqdG5AbWr1/R2XYwK5Y11vc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZfqK+WQ/3GzvjyDkqQ6uRwaHZjuFb6NJorMxj9pTIcsZfcV/Wkky1wg60j6TnjTyr
	 9LOL2OfYG23ttpvJQ/wJ62syZ1pNthTKoeJCqX7KOJCM1Rj6oigcFrzWgQfuLFk2uL
	 8dYhQb4mQF3/WrrQGeLmOzmGjCIQyaUUJ5RLQH4h9dkWPRq7kZfdy/9lKS3vcag3AJ
	 hjez5qOXnXvcrVbCTqINrrwFyfKzgVXHeYQBgBPUqF820Xx3B0DHUEVjV4q7Vir4FP
	 cnZfhaY0jG64lgdE4W9bbIxVum7J14faXJ/iW/DojVc8iv8dS6BMBBrh2JZw4h/gGT
	 ODkE+HumX421w==
Message-ID: <sashiko-outbox-285543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 81/86] KVM: arm64: pvm: Preserve global mappings on
 guest ASID invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-82-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-82-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:54:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: pvm: Unbounded non-preemptible mmu_lock hold in
  ASID unmap
- [Low] KVM: arm64: pvm: Question on TCR_EL1.AS masking in TLBI ASIDE1
  emulation
--

commit 3e8fa357c60afb17da285a6a3b00fb88e61b2011
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Preserve global mappings on guest ASID invalidation

This commit adds kvm_pvm_unmap_shadow_asid() and wires PVM_TLBI_ASID in
kvm_pvm_emulate_tlbi() to walk matching user shadow roots and all kernel
shadow roots while preserving global leaves, instead of unmapping all
shadows.

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index febc8d859822c..887e1c1ad74f4 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c
> @@ -864,6 +864,31 @@ static void pvm_unmap_selected(struct kvm_pvm_mmu *m=
mu, u64 addr, u64 size,
>  		pvm_unmap_mmu(mmu, false);
>  }
> =20
> +void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
> +{
> +	struct kvm_arch *arch =3D &kvm->arch;
> +	size_t i;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	arch->invalidating++;
> +	arch->invalidate_seq++;
> +	for (i =3D 0; i < arch->suser_mmus_size; i++) {
> +		struct kvm_pvm_mmu *user =3D arch->suser_mmus[i];
> +
> +		if (pvm_asid_matches(user, asid) && user->mmu.pgt)
> +			pvm_unmap_selected(user, 0, BIT_ULL(user->mmu.pgt->ia_bits),
> +					   KVM_PGTABLE_PROT_PVM_GLOBAL);
> +	}
> +	/* Scan all kernel roots conservatively and preserve proven globals. */
> +	for (i =3D 0; i < arch->skern_mmus_size; i++) {
> +		pvm_unmap_selected(arch->skern_mmus[i], PVM_SHADOW_S1_KERNEL_BASE,
> +				   BIT_ULL(PVM_GKERNEL_VA_BITS),
> +				   KVM_PGTABLE_PROT_PVM_GLOBAL);
> +	}
> +	arch->invalidate_seq++;
> +	arch->invalidating--;
> +}
> +
>  void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
>  {
>  	struct kvm_arch *arch =3D &kvm->arch;

[Severity: High]
Can kvm_pvm_unmap_shadow_asid() hold kvm->mmu_lock for write long enough
to trigger a host soft lockup?

Before this patch, PVM_TLBI_ASID fell through to
kvm_pvm_unmap_shadows(vcpu->kvm, true), which chunked full-root walks in
stage2_apply_range() and periodically dropped kvm->mmu_lock.

Now a single guest EL1 TLBI ASIDE1 or ASIDE1IS walks the full user shadow
space across all matching arch->suser_mmus roots and the kernel shadow
range across arch->skern_mmus in one uninterrupted critical section.  Even
the error fallback in pvm_unmap_selected() passes may_block =3D false.

A guest can populate multiple user contexts with the same ASID (varying
TTBR0_EL1 or MAIR_EL1) with 4 KiB non-global leaves, forcing per-leaf rmap
removal, 4 KiB dcache clean-and-invalidate, and TLB maintenance without
yielding, starving other vCPUs and risking host soft lockups or RCU stalls.

Bounding the work per lock hold or falling back to a preemptible unmap
would restore host lockup safety.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
> index a53f1403e7604..addd5b1d955f6 100644
> --- a/arch/arm64/kvm/pvm/tlbi.c
> +++ b/arch/arm64/kvm/pvm/tlbi.c
> @@ -263,6 +263,8 @@ int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 i=
nsn)
>  		kvm_pvm_unmap_shadow_range(vcpu->kvm, addr, PAGE_SIZE);
>  		break;
>  	case PVM_TLBI_ASID:
> +		kvm_pvm_unmap_shadow_asid(vcpu->kvm, val >> 48);
> +		break;
>  	case PVM_TLBI_ALL:
>  	default:
>  		kvm_pvm_unmap_shadows(vcpu->kvm, true);

[Severity: Low]
This question rests on an ARM64 architecture detail that could not be
confirmed from the kernel source: when a guest executes TLBI ASIDE1 or
ASIDE1IS with TCR_EL1.AS clear and non-zero Xt[63:56], does the hardware
ignore Xt[63:56] when matching TLB entries created with TCR_EL1.AS set?

If so, passing the unmasked val >> 48 to kvm_pvm_unmap_shadow_asid() can
miss cached user shadow roots.  pvm_asid_matches() masks asid only using
the target context's TCR_ASID16, so a 16-bit-ASID user root with a
matching low 8-bit ASID is skipped and keeps stale non-global mappings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D81
