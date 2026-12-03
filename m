Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312236;
	b=zVspgC2X9bvhldfsbD6Rqy0ekKfmPQIw/O4yceBtxBY+bzhDn/sessAGRD6cLz6F2Ysk
	 F0VMhIHWqW0pYMbpFUSibXafAVldX3ZljXbt/L7l3STzp9iTzTzzBQ4lAqAGhog3d9+1g
	 J6k9uicTQAUBwyALaTT0KwEk17QfVIWlyPcdw2+dFiH5OJsfui/TS6lt4cS6g+GZFUvNt
	 qOzEzphKTcLZQI/hOyZrAqzV8zbgdAJ/vXUoBrzS6CliJGhj6TcNpvV8eU3hcUWlna86L
	 txWxEdzfgaOhNxtwXu6gtb0PA/orHOMO03ggpppHF1qgAiqLZ11BCsc69MbFh1hck5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6JrIkVkC7/+WhA+0v/3j13acqvmsevasvW/ws/8ultc=;
	b=ItgL+iHPzZ5xOH2YYd/UyoznozTVgJJV/T20FTzMQnCA4QaBZ5wLG00a+gXBVwtdwLab
	 7fbj4e0a/gJtR2e3aZXwfw0s4HNb1LDjZC+Y97t7VhWhbdH3hfDpbU0I0M/txH3btSHSc
	 PEw8BOzJjcHUd0Meu3ma1ohpXt9O9wg9tfvon2u0Xt/fP3Vk4cJPyHbELYfd8Us2qawG+
	 1gUO0QepvgWlRj/KA2BSrF1LZvFrk080yzYT8HgL6aSOmQXGZ/yFhtmbqvSk9Fo1N98kR
	 68XfiC1N42GokWswhoEIm5LHDvfU212oh06X57fiGY7uLnJGP2tm03Roy0e0mmn0BwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkqz7xOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19417606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 15:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkqz7xOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFCC1F00899;
	Thu,  3 Dec 2026 15:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312235;
	bh=6JrIkVkC7/+WhA+0v/3j13acqvmsevasvW/ws/8ultc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nkqz7xOe7bzspBZuB+3aJfr3M2IsoV86MVkU1/Bqh6zkdi3zK9CM9gb3cb/OUyp/I
	 0XNpTW2K73gaMaDMWPHLbt+jRdCKd13NOXky35nFX0aOHwQHPQ+gMse2ra2ykx7gJ1
	 yay5M1HvHcmXOJrMef4AqA70TNmDomtKnZtETtqXfh8hVr/WHWw27opN6PTg5NqXuu
	 zI8HWaOFchFQWoN3iVtrlni4H1JoCupJazxPAzT0ZtqilNLj5FIGK2VSLKsB9ACH6S
	 XTUQLCvuX7P0/Mkc8rhNxUkxS7dTMDcL1KgYTAVj+uw+S5pXwHgwFAA9YdgAE+HA9r
	 gjSuQVYNLLW3w==
Message-ID: <sashiko-outbox-248123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/24] KVM: arm64: Handle huge mappings in
 __pkvm_host_force_reclaim_page_guest()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261203115209.1690207-14-vdonnefort@google.com>
References: <20261203115209.1690207-1-vdonnefort@google.com>
 <20261203115209.1690207-14-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:37:14 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kvm: __pkvm_host_force_reclaim_page_guest() holds global
  locks over PMD
--

commit e4160fc03dbf17fa5fb410c53a8820d2609da1f1
Author: Vincent Donnefort <vdonnefort@google.com>

KVM: arm64: Handle huge mappings in __pkvm_host_force_reclaim_page_guest()

This commit extends __pkvm_host_force_reclaim_page_guest() to handle PMD_SI=
ZE
mappings by reading the mapping size from the host stage-2 page table and
validating it against the guest stage-2.

> diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/n=
vhe/mem_protect.c
> index d9b67b4ca581f..da5aa3bbca72f 100644
> --- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> +++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c

[ ... ]

>  int __pkvm_host_force_reclaim_page_guest(phys_addr_t phys)
>  {
> +	u64 gfn, ipa, pa, size;
>  	struct pkvm_hyp_vm *vm;
> -	u64 gfn, ipa, pa;
>  	kvm_pte_t pte;
>  	int ret;
> =20
> -	phys &=3D PAGE_MASK;
> -
>  	hyp_spin_lock(&vm_table_lock);
>  	host_lock_component();
> =20
> -	ret =3D host_stage2_get_guest_info(phys, &vm, &gfn);
> +	ret =3D host_stage2_get_guest_info(phys, &size, &vm, &gfn);
>  	if (ret)
>  		goto unlock_host;
> =20
>  	ipa =3D hyp_pfn_to_phys(gfn);
> +
>  	guest_lock_component(vm);
> -	ret =3D get_valid_guest_pte(vm, ipa, PAGE_SIZE, &pte, &pa);
> +	ret =3D get_valid_guest_pte(vm, ipa, size, &pte, &pa);
>  	if (ret)
>  		goto unlock_guest;
> =20
> +	phys =3D ALIGN_DOWN(phys, size);
> +	pa =3D ALIGN_DOWN(pa, size);
> +
>  	WARN_ON(pa !=3D phys);
>  	if (guest_get_page_state(pte, ipa) !=3D PKVM_PAGE_OWNED) {
>  		ret =3D -EPERM;
> @@ -1403,14 +1412,14 @@ int __pkvm_host_force_reclaim_page_guest(phys_add=
r_t phys)
>  	}
> =20
>  	/* We really shouldn't be allocating, so don't pass a memcache */
> -	ret =3D kvm_pgtable_stage2_annotate(&vm->pgt, ipa, PAGE_SIZE, NULL,
> +	ret =3D kvm_pgtable_stage2_annotate(&vm->pgt, ipa, size, NULL,
>  					  KVM_GUEST_INVALID_PTE_TYPE_POISONED,
>  					  0);
>  	if (ret)
>  		goto unlock_guest;
> =20
> -	hyp_poison_range(phys, PAGE_SIZE);
> -	WARN_ON(host_stage2_set_owner_locked(phys, PAGE_SIZE, PKVM_ID_HOST));
> +	hyp_poison_range(phys, size);
> +	WARN_ON(host_stage2_set_owner_locked(phys, size, PKVM_ID_HOST));
>  unlock_guest:
>  	guest_unlock_component(vm);
>  unlock_host:

[Severity: Medium]
Can holding vm_table_lock, host_mmu.lock, and vm->lock across
hyp_poison_range() for a PMD_SIZE mapping cause long EL2 stalls across the
host and unrelated VMs?

hyp_poison_range() zeroes up to 2 MiB (4K), 32 MiB (16K), or 512 MiB (64K)
and flushes dcache to PoC with interrupts masked at EL2.  Holding
vm_table_lock blocks pkvm_load_hyp_vcpu() and pkvm_put_hyp_vcpu() across all
VMs, while host_mmu.lock blocks host stage-2 faults across the host.

On 64K kernels, HAS_FIXBLOCK is undefined in arch/arm64/kvm/hyp/nvhe/mm.c,
so hyp_fixblock_map() falls back to PAGE_SIZE.  __apply_guest_page() then
iterates 8192 times per 512 MiB PMD, issuing 8192 broadcast vale2is TLBIs
under these locks.

A VMM running a THP-backed protected VM can reach this path through a GUP
syscall that accesses a donated page via the kernel linear mapping
(is_spurious_el1_translation_fault() -> pkvm_force_reclaim_guest_page()).

Once kvm_pgtable_stage2_annotate() completes, neither vm nor vm_table is
used again, so guest_unlock_component(vm) and hyp_spin_unlock(&vm_table_loc=
k)
could be released before hyp_poison_range(), leaving only host_mmu.lock held
until host_stage2_set_owner_locked() finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203115209.1690=
207-1-vdonnefort@google.com?part=3D13
