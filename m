Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772452;
	b=i6FqR4ICm+m1f/aXTUOgTCxVwPshNNWyWn/rTBwEAbUn4nzrLGSlLnFQ9iwixL6ed64u
	 ZUIK4pCKglzLqV0QATfgkMOP/21OnBc3jpl23o6oEjvRuGLoYRp3FFf3DcJAAh0OlQSkV
	 azOd7PNDkL4icmgXBgagxJ8k+sbY1c7BMqexhqBUUyzwUCqQaz732TS0ClSfz6a6Se3m7
	 nkAyb1pQ1HPKRmZFJPc/KdxaF2lDmVfizE5Fz8YQHcRa7GMjvy3pkxhI0FDZt4veaft35
	 YXnuj7DgI3LWoqg7eRGWvdiKHJhq+FfOaO1GWgYBd9kzZvaHjAtl4cFNhjORTgjEUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pl+Pe1vfRU8FpHIUa6xB7Ct3W4QL2q92YoOQ+WEJ2wM=;
	b=Tpzh/9ySreUHFaFkREUlqQdf7yIIo50ZJRmnKCdm0oeQUL+lngYvs+gx0Z1jbgT0X5fT
	 OpC5EIP3YSTbOEO6k1bNxPAiEWRFNxZ0WNNfkLRE5Z0Bffij1U1X/vz4rJseLElONDC0G
	 AU0TcHNsNn8QtY/TSLmxNgXxNOwM8HF3AEztsXzQeC+f4vT62ZzclYbwRPLS23JkYrKXW
	 48P1VJm83QiT/5+Y57VRVhTbabB9tLfR1qHEoO28rL7AarRpCnR1OI1gThTWGe1Zc36yF
	 AVLSohDvvK7S2LoyH59k5XKI//u539Jk2Jxz9TJJTlAv7WsnzdtyewECDjkVHbgHpIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ii1zzM/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4176606A330;
	Tue,  8 Dec 2026 23:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii1zzM/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322E31F00936;
	Tue,  8 Dec 2026 23:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772452;
	bh=pl+Pe1vfRU8FpHIUa6xB7Ct3W4QL2q92YoOQ+WEJ2wM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ii1zzM/vdAkkp6lBCnDsup+ClGezfvuH4pliyZZbGIqBcrItO6wSNm9qTyBD6kea8
	 TV3tQ5CZjtapJQYO5NZMyniW3xVAtDXAEcxjtR1Ne6CYBJ/YRZjqU9JuVywtZzvgoI
	 61fms5k3UxzEpOsfM9st/AsPxdpdiUR1ft6W/HSU2Et2pqWklwv341CYGkQhJoLpu5
	 VpSFARhT74sUF7IsLEKxoxwRadZ+YMeipgYnjmrE2D6M3WaENREaCgE7q9VVN5ZyLv
	 3g8Xddb/+/5KnFjZh/I7tsN4Vsc52S1UMzpQJLRsgAM8TOe9h+wPWqxXivL2OP2czq
	 yd+a7JS2sPr2A==
Message-ID: <sashiko-outbox-257661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2
 mapping entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261208230353.1005512-2-coltonlewis@google.com>
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-2-coltonlewis@google.com>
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
Date: Tue, 08 Dec 2026 23:27:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] KVM: arm64: guest_s2_mapping_unmapped() drops entry despite
  skipped TLBI
- [Low] KVM: arm64: question on sub-block deferred TLBI before tracking
  removal
--

commit 6c88acca5f58828645195c464c3ba6ce6f3e8f16
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries

This commit updates kvm_remove_guest_s2_mappings() to check the shadow
stage-2 page table on partial unmaps and remove tracking entries when no
valid leaf PTE or child table remains at the tracked granule size.

> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 78d5b18dbd2d6..3dcf2ea54873e 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -928,6 +928,27 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *=
mmu, gpa_t canonical_ipa,
>  	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappi=
ngs);
>  }
> =20
> +/*
> + * Each tracked range [nested_start, nested_start + map_size - 1] is ali=
gned
> + * to one host stage-2 granule. After kvm_pgtable_stage2_unmap() unlinks=
 any
> + * empty child tables, an invalid leaf at or above that granule level me=
ans
> + * neither a block mapping nor a child table remains in the tracked rang=
e.
> + */
> +static bool guest_s2_mapping_unmapped(struct kvm_s2_mmu *mmu,
> +				      gpa_t nested_start, size_t map_size)
> +{
> +	kvm_pte_t pte;
> +	s8 level;
> +
> +	if (!mmu->pgt)
> +		return true;
> +
> +	if (kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0))
> +		return false;
> +
> +	return !kvm_pte_valid(pte) && kvm_granule_size(level) >=3D map_size;
> +}

[Severity: Critical]
Can guest_s2_mapping_unmapped() drop a tracking entry even when
kvm_pgtable_stage2_unmap() performed no TLB invalidation?

On a 16KB or 64KB host with FEAT_TLBIRANGE and ARM64_HAS_STAGE2_FWB, an L1
guest can issue TLBI IPAS2E1IS with a 4KB TTL hint on a page in a non-empty
leaf table.  s2_mmu_unmap_ipa() -> compute_tlb_inval_range() then passes
SZ_4K (< PAGE_SIZE) to kvm_pgtable_stage2_unmap().

That clears the leaf PTE, skips per-PTE invalidation because
stage2_unmap_defer_tlb_flush() is true and the table is non-empty, and calls
kvm_tlb_flush_vmid_range() with SZ_4K.  There, pages =3D size >> PAGE_SHIFT=
 is
0, so no TLB invalidation runs.

Previously, kvm_remove_guest_s2_mappings() kept the entry on partial unmaps,
so later host reclamation via kvm_unmap_gfn_range() ->
kvm_nested_unmap_cipa_range() still flushed the shadow stage-2 TLB.

With this regression, the entry is freed immediately and host reclamation
skips the shadow stage-2 TLB flush, leaving the nested guest with a live
hardware TLB entry pointing to a freed host physical page (guest-to-host
use-after-free).

[ ... ]

> @@ -944,18 +965,24 @@ void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu=
 *mmu, gpa_t nipa,
> =20
>  	node =3D interval_tree_iter_first(&mmu->guest_s2_mappings, nipa, nipa_e=
nd);
>  	while (node) {
> -		unsigned long nested_start;
> +		unsigned long nested_start, nested_end;
> +		size_t map_size;
> =20
>  		next =3D interval_tree_iter_next(node, nipa, nipa_end);
>  		mapping =3D container_of(node, struct kvm_guest_s2_mapping,
>  				       nested);
>  		/*
> -		 * Tracking must be conservative on removal, only remove
> -		 * mappings that are within the unmap range.
> +		 * Remove the tracking entry if it is fully enclosed by the
> +		 * unmap range, or if a partial unmap left no shadow mappings
> +		 * anywhere in its tracked range.
>  		 */
>  		nested_start =3D s2_mapping_to_nested_start(mapping);
> -		if (nipa <=3D nested_start && nipa_end >=3D mapping->nested.last) {
> -			interval_tree_remove(&mapping->nested, &mmu->guest_s2_mappings);
> +		nested_end =3D mapping->nested.last;
> +		map_size =3D nested_end - nested_start + 1;
> +		if ((nipa <=3D nested_start && nipa_end >=3D nested_end) ||
> +		    guest_s2_mapping_unmapped(mmu, nested_start, map_size)) {
> +			interval_tree_remove(&mapping->nested,
> +					     &mmu->guest_s2_mappings);
>  			interval_tree_remove(&mapping->canonical,
>  					     &kvm->arch.mmu.guest_s2_mappings);
>  			kfree(mapping);

[Severity: Low]
This rests on an ARM64 architecture detail that could not be confirmed from
the kernel source: after clearing a stage-2 block PTE for [nested_start,
nested_start + map_size), may hardware retain cached TLB entries outside
[addr, addr + size) after a TTL =3D 0 TLBI covering only [addr, addr + size=
)?

On a sub-block TLBI (PAGE_SIZE <=3D size < map_size) with
stage2_unmap_defer_tlb_flush() enabled, kvm_pgtable_stage2_unmap() clears
the entire block PTE, skips per-PTE invalidation, and calls
kvm_tlb_flush_vmid_range(pgt->mmu, addr, size) for only the sub-range.

If TLB entries outside [addr, addr + size) can survive, freeing the block's
tracking entry here makes later host reclamation via kvm_unmap_gfn_range()
-> kvm_nested_unmap_cipa_range() skip shadow stage-2 TLB invalidation for
the remaining pages, leaving stale TLB entries to freed host pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208230353.1005=
512-1-coltonlewis@google.com?part=3D1
