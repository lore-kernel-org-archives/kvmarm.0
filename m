Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001902;
	b=Nxz+PL11ZgTPdmlbJGDkHvGMSl70lWznQglAbSmARpXwEwOvebRJ31WMFwxoKq8q7S5D
	 OylwmgVhpGYklfOnrLYf+7p/KbWP6T/Khe+SwfBWDhWnL8RfPX9xwJkeCAFWnkr9P4a12
	 dTbGoeSZ+xgVKoe8B2uv4UB66E6fJ1sNFefvePip92B3CB8c82TR5UuVuBnhs1rPL8Szf
	 PInnQGMeq8yQ0YjVbn/Inv32vp7JfDqGnX4rJyP2oqyfV8PEw9c0dOj7GkR5BDp2wXXR5
	 2p4YbLpPwMjKzk0XaFvPrd7k7jRwh+aF4Tl2CB+ybCujzXaV2zS5T6BsNncdYVIQzhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=es5tuLdYEZ9BGYtc9L2+BwopC9nCmP0E3pQ8H6kp5eo=;
	b=khKaKZPv2kaaTHJIxfHN8KvOC7d7ZEl8J0bSRHGldGXFzUCO+K26RE6qVqLGWYvOp7kj
	 jUw7VDPGAQLFmYkSIX5TD5iZLgzkqpJ6zqdsHgxOolgP5Nd2X6ZdOn/LAMkahv7b9EjE0
	 FMUmWnFnZ2bWMofQlizR9H95UZp/LfqacUFx3cGuvPNMRmLEBrSpUR3Q8z9z8vKAdmhaQ
	 a2ovVS3thDm0+/xO/OgoxuHGebbRHUXjPBlvnN/H/rp0GvTJ5Z+Nol0PwLR6PzPxAEesW
	 szB/BxpO+gJHyugE1pZq0/Z+H3j+eu2GBIpX5VYQUWO6cGn9pcqx7i0ppMCMJY/Wx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UswSmayR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E6C606A31A;
	Wed, 23 Dec 2026 04:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UswSmayR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65841F000D9;
	Wed, 23 Dec 2026 04:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001902;
	bh=es5tuLdYEZ9BGYtc9L2+BwopC9nCmP0E3pQ8H6kp5eo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UswSmayRFrS9NS83a5LFr2CC11u1UBgDe9nWk9+L306TSGXfBsM5j0ikKf48Z9iZ/
	 yzoNIBsDn0GqMPtPTmxR5lCtf8n3IzFjko4lERtKX97eqJ/oDykrPAR/wIpudzC9A7
	 ZSr/63SMmJKNLQzLx3776W0DJ9g22IveTFleAdC8hjwSOk0vuh+ciHaW+UTvUJ9tst
	 OAbRe3aHYY79m9ON2Utg7fcaz8gQD+obJaPBzGxswnjYCf6uXgidDH7mq1VmFt1nHz
	 OZ9jBGKEsJ1jtQOmiMXOqVI65ssv5o8peg7tX4JoCJ9nhU1sLdgEUCYzdaiC3NwGu0
	 ao+9pNz5njCrw==
Message-ID: <sashiko-outbox-285548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 80/86] KVM: arm64: pvm: Scope single-address guest
 TLB invalidations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-81-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-81-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:58:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] KVM: arm64: non-preemptible full-root walks on tlbi_broad VA
  TLBI
- [High] KVM: arm64: pvm: targeted TLBI walks unused roots and fires
  redundant TLBIs
- [Medium] KVM: arm64: unconditional tlbi_broad write dirties
  kvm_pvm_mmu cacheline
- [Low] KVM: arm64: unmarked invalidate_seq increments race with
  READ_ONCE()
- [Low] KVM: arm64: pvm: arch question on TCR_EL1.AS masking in
  pvm_asid_matches()
--

commit 87e12b48b618bbffee366545acf2cb95aed24c14
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Scope single-address guest TLB invalidations

This patch records guest global/non-global attributes in PVM shadow PTE
software bits and scopes emulated single-address guest TLBIs to the
affected VA and matching ASID roots, falling back to wider invalidation
once a root has mapped a block or contiguous leaf.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 7d3e8d9da6dd2..fbfc3e10cddd6 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -2472,6 +2476,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fau=
lt_desc *s2fd)
>  		ret =3D adjust_shadow_s1_prots(vcpu, s2fd->s1, &prot);
>  		if (ret)
>  			goto out_unlock;
> +		if (s2fd->s1->level !=3D 3 || (s2fd->s1->desc & PTE_CONT))
> +			WRITE_ONCE(container_of(s2fd->mmu, struct kvm_pvm_mmu, mmu)->tlbi_bro=
ad,
> +				   true);
>  	}
> =20
>  	ret =3D kvm_pvm_rmap_begin(s2fd->mmu, &ctx, s2fd->s1);

[Severity: Medium]
Can this unconditional WRITE_ONCE() bounce the shared struct kvm_pvm_mmu
cacheline across vCPUs on every block or PTE_CONT shadow fault?

tlbi_broad sits in the same cacheline as shadow_asid, kern_pgd_phys, and
the context-matching fields that are read-mostly on VM entry in
__pvm_load_stage1() and on concurrent faults under read_lock(&kvm->mmu_lock=
).
Since tlbi_broad is sticky and never cleared, guarding the store with
if (!READ_ONCE(pmmu->tlbi_broad)) avoids dirtying that cacheline after
the first block or contiguous fault.

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 33a75e3b69a3e..febc8d859822c 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c
> @@ -801,6 +801,92 @@ void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may=
_block)
>  	pvm_unmap(kvm, false, may_block);
>  }
> =20
> +void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
> +{
> +	struct kvm_arch *arch =3D &kvm->arch;
> +	bool kernel =3D addr >=3D PVM_SHADOW_S1_KERNEL_BASE;
> +	size_t i, nr =3D kernel ? arch->skern_mmus_size : arch->suser_mmus_size;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	/* Do not split an invalid interval or let it reach the host PGD slots.=
 */
> +	if (!size || addr > PVM_SHADOW_S1_ADDR_MASK ||
> +	    size - 1 > PVM_SHADOW_S1_ADDR_MASK - addr ||
> +	    (!kernel && addr + size > PVM_SHADOW_S1_KERNEL_BASE)) {
> +		kvm_pvm_unmap_shadows(kvm, true);
> +		return;
> +	}
> +	arch->invalidating++;
> +	arch->invalidate_seq++;

[Severity: Low]
Does the plain arch->invalidate_seq++ here (and at the end of
kvm_pvm_unmap_shadow_range() and in kvm_pvm_unmap_shadow_va()) create a
KCSAN data race with the lockless READ_ONCE(kvm->arch.invalidate_seq) in
pvm_handle_guest_abort()?  Using WRITE_ONCE(arch->invalidate_seq,
arch->invalidate_seq + 1) would pair with the reader.

> +	for (i =3D 0; i < nr; i++) {
> +		struct kvm_pvm_mmu *mmu =3D kernel ? arch->skern_mmus[i] :
> +						 arch->suser_mmus[i];
> +		u64 limit;
> +
> +		if (!mmu->mmu.pgt)
> +			continue;

[Severity: High]
Should this loop (and kvm_pvm_unmap_shadow_va()) skip unpublished,
unpinned contexts with if (!mmu->used && !mmu->active) continue, as
pvm_unmap() does?

mmu->mmu.pgt stays non-NULL for every allocated pool entry, and
tlbi_broad is sticky even after a root is withdrawn.  Without the
used/active check, every guest single-address TLBI walks all unused pool
roots under write_lock(&kvm->mmu_lock) and calls pvm_unmap_mmu(mmu, false)
on withdrawn tlbi_broad roots, issuing spurious broadcast TLBIs and
non-preemptible full-range unmap loops.

> +		/* A 4 KiB TLBI can invalidate a larger original guest leaf. */
> +		if (mmu->tlbi_broad) {
> +			pvm_unmap_mmu(mmu, false);
> +		} else {
> +			limit =3D BIT_ULL(mmu->mmu.pgt->ia_bits);
> +			if (addr < limit)
> +				kvm_stage2_unmap_range(&mmu->mmu, addr,
> +						   min(size, limit - addr), false);
> +		}
> +	}
> +	arch->invalidate_seq++;
> +	arch->invalidating--;
> +}
> +
> +static bool pvm_asid_matches(struct kvm_pvm_mmu *mmu, u16 asid)
> +{
> +	return mmu->asid =3D=3D ((mmu->tcr & TCR_ASID16) ? asid : asid & 0xff);
> +}

[Severity: Low]
This question rests on an ARM64 architectural detail that could not be
confirmed from the kernel source: when an issuing PE has TCR_EL1.AS =3D=3D 0
and executes TLBI VAE1/VALE1 (or their IS variants) with non-zero bits
in Xt[63:56], does the architecture require ignoring Xt[63:56] and
matching the zero-extended 8-bit ASID (0x00XX) against TLB entries tagged
with 0x00XX that were created under TCR_EL1.AS =3D=3D 1?

If the answer is yes, kvm_pvm_emulate_tlbi() passes the unmasked
val >> 48 without checking the issuing vCPU's TCR_EL1.AS, and
pvm_asid_matches() masks only by the target root's TCR_ASID16, so a
cached 16-bit ASID root with mmu->asid =3D=3D 0x00XX will not match and its
non-global shadow leaves will survive the TLBI.

> +
> +static void pvm_unmap_selected(struct kvm_pvm_mmu *mmu, u64 addr, u64 si=
ze,
> +			       enum kvm_pgtable_prot keep)
> +{
> +	u64 limit;
> +	int ret;
> +
> +	if (!mmu->mmu.pgt)
> +		return;
> +	limit =3D BIT_ULL(mmu->mmu.pgt->ia_bits);
> +	if (mmu->tlbi_broad) {
> +		addr =3D mmu->kern_pgd ? PVM_SHADOW_S1_KERNEL_BASE : 0;
> +		size =3D mmu->kern_pgd ? BIT_ULL(PVM_GKERNEL_VA_BITS) : limit;
> +	}
> +	if (addr >=3D limit)
> +		return;
> +	size =3D min(size, limit - addr);
> +	ret =3D kvm_pvm_unmap_shadow_selected(mmu->mmu.pgt, addr, size, keep);
> +	if (ret)
> +		pvm_unmap_mmu(mmu, false);
> +}

[Severity: High]
Can a guest trigger host soft lockups or RCU stalls by repeatedly
executing single-address TLBIs once user roots have tlbi_broad set?

For a user VA TLBI VAE1/VALE1, kvm_pvm_unmap_shadow_va() holds
write_lock(&kvm->mmu_lock) across all user roots, and pvm_unmap_selected()
widens every non-matching tlbi_broad root to [0, BIT_ULL(ia_bits)) in a
single unchunked kvm_pvm_unmap_shadow_selected() walk.  Because
stage2_unmap_selected_walker() keeps all 4 KiB PVM_NONGLOBAL leaves,
those peer roots stay populated, so a guest looping on TLBI VAE1 with a
non-matching ASID repeatedly re-walks every resident leaf in every peer
root under exclusive mmu_lock with zero re-fault cost.

In addition, kvm_pvm_unmap_shadow_range() calls pvm_unmap_mmu(mmu, false)
on each tlbi_broad root, dropping the may_block =3D true yielding that
kvm_pvm_unmap_shadows() previously provided for full-root unmaps under
write_lock(&kvm->mmu_lock).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D80
