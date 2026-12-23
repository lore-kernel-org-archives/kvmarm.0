Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000697;
	b=38U0DIFtoAw8vSu3fD/BWsyUYdOHpDFW734qWFY59IhV9pV2Gsvwt9D29nOJSbAK6tX4
	 NfUO7YllNbkCw8eVIUMO3jAigl9hljBLt8r73DH9lG8oMVhx6HnjFiwPkLe4/JrvWdEic
	 87QFZLuN8AOYTXqst7uP3ZC65J8+tz+T6WKdR58gTL9Hai+qRV+8ZynYuYFhhe9+GnK3a
	 BOJa2iK8mqcEH7J95XpGOdwjl+55bcwH71IjjCbT385ug8wox87Hh+cEHLfqyR6CpJZTR
	 ZZafwcLdZsTDrbVHvxZRXJiffzeDzJM8VnafPG7gztaXNTdq0sbO2SW6SXKM5ZCvlqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wI0WnzlGVsoN/uPbnZXOgADqPcySryx+FefldyPGBeQ=;
	b=nOXTzFdtQ7U9hwRFhZo7Q5Wka9Wg/yRJ2ES0YA9sqF/FafqTn7WYT6nfjNcJmXeTvHsJ
	 l9gQwzgyMbw6SXAAw3jC3Ykxk0O4uXemfXoatMhxO92TeeHoezvmADotSGZnRZ9Y9/h1v
	 Xn1wzkyC5n2v17TLHlsHLTxfMkLcjIszoRCu4kvJWxYR72VbkRkBdd8HEzqOJlkLpr8YJ
	 l2vUmfF9/hfMab3+S4/v+fHZHWz1ujWldAqXbA8ahnpJRUe7EF8ftJ+6VMCjuA6x5ndHK
	 wXRmcWx5KYAAmrpYv4BsBIbNpxyYseDPjUTLfwn8pCerWAEF7hF4gbs5GtWVNP2hqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrSJ+O9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2487A606A31A;
	Wed, 23 Dec 2026 04:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrSJ+O9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99FEB1F000D9;
	Wed, 23 Dec 2026 04:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000696;
	bh=wI0WnzlGVsoN/uPbnZXOgADqPcySryx+FefldyPGBeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GrSJ+O9YoIEoYvbxLxww5EPEPl3rlinxwFQQUXuZ4XvUxFqu3vKAq6i5xwEMKHttx
	 ygeLq4UVL7H8govyW9/Up2kssrvapvtIRZQuqV543rp3Rqvm8EAjskyiIw1QT08L6X
	 Mk+ejyYlIIxO84W6qU4dcwzVCFl9XhCHo82tQCQ7tA45/D0yf5Ru4imc7AlSH+aECr
	 m7Eqf9YKJgf/Oa+KufCwZK6hCBVoazmdlCn7bFynPtkzMrZY492y2eNV+mycjkj+pe
	 sXAGcxHn26PeKDu+NffW+7MfTqXlf1LT4BFS1Ov24/QNZTpuFAZBvDNut48P7WkfEp
	 /5BhSz+wwYy/A==
Message-ID: <sashiko-outbox-285512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 50/86] KVM: arm64: pvm: Manage shadow roots for
 guest kernel mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-51-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-51-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:38:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: pvm: redundant TLB shootdown storm in
  pvm_unmap_mmu()
- [Medium] KVM: arm64: pvm: O(vcpus) skern scan and cacheline bounce on
  user switches
- [Medium] KVM: arm64: pvm: missing dsb(ishst) after populating PGD in
  pvm_copy_host_pgd()
- [Medium] KVM: arm64: pvm: kasan_free_pud() frees host PUDs borrowed by
  kern_pgd
--

commit bb1b317622a7b0da2ff0d1eddb17feb1aa8320f1
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Manage shadow roots for guest kernel mappings

This commit allocates and manages per-VM pools of shadow TTBR1 kernel roots
for PVM guests by copying the host PGD with EL0 access denied and leaving t=
he
final entry for the guest kernel subtree. It also pre-populates the host PUD
tables and prevents memory hot-remove from freeing them while PVM is active.

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 85fd9614e0e66..252baae3eb2e2 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c

[ ... ]

> +/* Keep host mappings usable by EL1 but inaccessible to the EL0 guest. */
> +static int pvm_copy_host_pgd(pgd_t *pgd)
> +{
> +	unsigned int i;
> +
> +	memcpy(pgd, init_mm.pgd, PAGE_SIZE);
> +	for (i =3D 0; i < PTRS_PER_PGD - 1; i++) {
> +		pgdval_t entry =3D pgd_val(pgd[i]);
> +
> +		if (!(entry & PTE_VALID))
> +			continue;
> +		/* With a 4K host granule and 48-bit VA, level 0 is a table. */
> +		if ((entry & P4D_TYPE_MASK) !=3D P4D_TYPE_TABLE)
> +			return -EOPNOTSUPP;
> +		/* APTable[0] denies EL0 data; UXNTable denies EL0 execution. */
> +		pgd[i] =3D __pgd(entry | BIT_ULL(61) | P4D_TABLE_UXN);
> +	}
> +	pgd[PTRS_PER_PGD - 1] =3D __pgd(0);
> +	return 0;
> +}

[Severity: Medium]
Does pvm_copy_host_pgd() need a dsb(ishst) before returning?

Neither kvm_pvm_init_mmu() nor pvm_alloc_mmu() emits a dsb(ishst) before
publishing kern_pgd_phys.  Without ordering these plain stores against the
hardware table walker (compare init_clear_pgtable() in arch/arm64/mm/mmu.c
and __kvm_pgtable_stage2_init()), a CPU installing kern_pgd_phys into
TTBR1_EL1 can observe stale zeroed or unrestricted host PGD entries, causing
a host EL1 fault or bypassing EL0 isolation on the first walk.

[ ... ]

> +static void pvm_unmap_mmu(struct kvm_pvm_mmu *mmu, bool may_block)
> +{
> +	/* A copied host root borrows only this context's guest subtree. */
> +	if (mmu->kern_pgd) {
> +		kvm_pvm_set_kern_pgd(mmu, 0);
> +		kvm_call_hyp(__kvm_tlb_flush_vmid, &mmu->mmu);
> +		kvm_stage2_unmap_range(&mmu->mmu, PVM_SHADOW_S1_KERNEL_BASE,
> +				   BIT_ULL(PVM_GKERNEL_VA_BITS), may_block);
> +	} else {
> +		kvm_stage2_unmap_range(&mmu->mmu, 0,
> +				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
> +	}
> +}

[Severity: Medium]
Does calling kvm_stage2_unmap_range() after detaching kern_pgd trigger a
redundant broadcast TLB shootdown storm?

kvm_pvm_set_kern_pgd(mmu, 0) and kvm_call_hyp(__kvm_tlb_flush_vmid, ...)
already disconnect the guest kernel subtree and globally flush the TLB.
kvm_stage2_unmap_range() then walks the 512 GiB window in 1 GiB chunks and
repeats broadcast TLB invalidations across all host CPUs on every chunk or
freed PTE.  In kvm_pvm_unmap_all(), this repeats for up to 2 * online_vcpus
contexts while holding write_lock(&kvm->mmu_lock), stalling all vCPUs and
degrading host TLB performance.

Unmapping the already-detached subtree with a TLBI-free walk would avoid
these redundant shootdowns.

[ ... ]

> +	/* Prefer an existing private root to faulting on its nG leaves again. =
*/
> +	for (i =3D 0; i < pool_size; i++) {
> +		struct kvm_pvm_mmu *candidate =3D pool[i];
> +
> +		if (candidate->used &&
> +		    pvm_key_matches(candidate, kernel, tcr, sctlr, mair,
> +				    ttbr0, ttbr1, asid)) {
> +			if (candidate->global_only) {
> +				if (request =3D=3D PVM_KERNEL)
> +					shared =3D candidate;
> +				continue;
> +			}
> +			candidate->active++;
> +			return candidate;
> +		}
> +	}
> +	if (shared) {
> +		shared->active++;
> +		return shared;
> +	}

[Severity: Medium]
Can guest user process switches cause an O(vcpus) scan under
write_lock(&kvm->mmu_lock) and bounce the shared skern_mmu cacheline across
all vCPUs?

On a TTBR0_EL1 or ASID switch, pvm_cached_contexts_match() misses on
suser_mmu and kvm_pvm_vcpu_select_mmu() unconditionally calls
pvm_get_mmu(vcpu, PVM_KERNEL, may_block).  When matching a shared
global_only kernel root, the loop above does not break, scanning all
2 * online_vcpus scattered heap allocations even when no private roots
exist.

kvm_pvm_vcpu_select_mmu() then increments shared->active in pvm_get_mmu()
and immediately decrements it via pvm_put_mmu(vcpu->arch.skern_mmu) even
when the kernel context did not change.  Because active shares a cacheline
in struct kvm_pvm_mmu with the read-mostly key fields checked on every VM
entry in pvm_cached_contexts_match(), every user switch on one vCPU dirties
that cacheline for all other vCPUs.

> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 19459a4a870a2..fb4a5d5bf02e4 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -1755,7 +1756,8 @@ static void free_empty_pud_table(p4d_t *p4dp, unsig=
ned long addr,
>  		free_empty_pmd_table(pudp, addr, next, floor, ceiling);
>  	} while (addr =3D next, addr < end);
> =20
> -	if (!pgtable_l4_enabled())
> +	/* PVM shadow TTBR1 roots borrow the host's top-level PUD tables. */
> +	if (!pgtable_l4_enabled() || is_pvm_mode())
>  		return;
> =20
>  	if (!pgtable_range_aligned(start, end, floor, ceiling, P4D_MASK))

[Severity: Medium]
Can kasan_free_pud() still free host PUD tables borrowed by PVM kern_pgd
roots?

With CONFIG_KASAN_GENERIC or CONFIG_KASAN_SW_TAGS, pvm_populate_host_pgd()
pre-populates empty PUD pages in KASAN shadow PGD slots, and
pvm_copy_host_pgd() copies their descriptors into kern_pgd.  When
ZONE_DEVICE memory is unmapped via pageunmap_range() (or hot-removed via
mhp_deinit_memmap_on_memory()), kasan_remove_zero_shadow() ->
kasan_remove_p4d_table() -> kasan_free_pud() frees an empty PUD via
pud_free(&init_mm, pud_start) and clears the P4D entry without checking
is_pvm_mode().  Live PVM kern_pgd roots are left pointing to a freed PUD
page, causing a hardware TTBR1 page-table use-after-free once that page is
reallocated.

Separately, pvm_copy_host_pgd() copies init_mm.pgd with plain memcpy()
without get_online_mems() or READ_ONCE(), allowing it to race with
concurrent KASAN shadow teardown or population.  For a PGDIR_SIZE-aligned
shadow range, zero_p4d_populate() also overwrites *p4d with
kasan_early_shadow_pud without checking p4d_none(*p4d), leaking the
pre-populated PUD page and diverging from existing kern_pgd copies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D50
