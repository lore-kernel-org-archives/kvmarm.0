Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902395;
	b=Rgw8KO0CUHqaxqS//PDDBIbk/Pel/+V3aEm5iMmJ6v4W8zLz6e8bGt8lkYZPvBF2qIfb
	 Fw7Pf/I0Ep8KWubtOyJuRFQOLSDQwOS4Ny5JqEA0fN3TC+RI4dwAMiDCWIjXsQU++DvTl
	 VSk3rXwYgXkt/rdFfBjwClHmaxCCi53w9C1SxkDTXuASQPBNsud6OfOSVkoYH0AIReHeE
	 JB+/ht2HgYm1+eTPNklFbjNX42MvRUJuY/pSbEA6qnL+T7UYeHw0iQ6iL6619ts2G1ZVJ
	 NQJWdJOA/Cm00tQQXkJNnfjaVz07BYej4EGVuYNUGZrlzTtyxtJGSM0pcvLlcdUkRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uKtOrl6ulSZ9s++xCv+aTkSw2zbs7l5gcSRl0OMtDQE=;
	b=IUwwBVnLkufi1ufTIdrVFwZ/F6KlUFh+g63vKklQaq/qDSGx1/Vc1p/8F48j6Uo0HAIN
	 zHCdajYAjaXdfer83unpT+S/Oy7jYlhAB+ptIa8kTNu3imH5zPh6CVwQdJNMfywFwvz8I
	 hkCzvRl4iOOEZMhubtslb2PE5EcxOk23B4jen2OK580ba1+xT2UtqQ6UOxJivklqpmhUo
	 sd875J353za5c0Fevun5dhfHI9UNWy0lK9zY8QGfrfdn9L4yk7gQ8wDJYpc2FZxhXiVxf
	 Zpr9OPvT0MD687Os2xQvyZU4AZt29vZVxGDn5rjfL33rQq4bavxJjcxIyKuiGxyMFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD0gePS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137AA606A323;
	Thu, 10 Dec 2026 11:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD0gePS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7819B1F00A04;
	Thu, 10 Dec 2026 11:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902394;
	bh=uKtOrl6ulSZ9s++xCv+aTkSw2zbs7l5gcSRl0OMtDQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WD0gePS6++5h8gw/pZmq1yasloLUa3zEvVR3DpH9W8RFVmm23VaRuSkbWW4wCEeZr
	 YRqnAbP/MQAY6d/X9AsCtvQmgYip8xO6m9OzBZwNraykbUiY1PBwFnBHVlHy90+Wm/
	 J4LWHtKWc47zNAHuG/mII5l6eK5KJCH58u5vjzr6LEkSFwFncntDUdvFpWoEvlY0RW
	 i0p3/gnNy+RfY7FyQhBGoLQvIuKW3cfvDxXumBfOJduSbMYNmd1E6K/htmGT1g93zY
	 fdTEQtA6z6+MCy8wR4BVx+rcZFXpQVqpl32jua55ynC6M/ALVgUed6bhKorVhu446Z
	 kOKuQD+LdBKgw==
Message-ID: <sashiko-outbox-260914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261210110722.31693-7-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-7-steven.price@arm.com>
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
Date: Thu, 10 Dec 2026 11:33:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: missing rescheduling in realm_destroy_rtt_level()
  teardown walk
- [Low] KVM: arm64: NR_SECONDARY_PAGETABLE mismatch on
  kvm_destroy_realm() error
--

commit 39ce4815b5cd976cb77a979541bb6a6e3bcae43d
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Destroy RTTs

This commit adds RTT teardown for Realms by unmapping protected stage-2
entries, terminating the Realm, recursively destroying non-root RTTs, and
deferring root RTT undelegation and freeing until after the RD is destroyed.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 1f83b8390b280..94ecdef07509e 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

[ ... ]

> @@ -141,6 +165,122 @@ static int realm_create_rtt_levels(struct realm *re=
alm, unsigned long ipa,
>  	return ret;
>  }
> =20
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size =3D kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (unsigned long addr =3D start; addr < end; addr =3D next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr =3D ALIGN(addr, map_size);

[ ... ]

> +		ret =3D realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;

[Severity: Medium]
Can realm_destroy_rtt_level() stall the CPU when tearing down a large Realm?

realm_destroy_rtts() walks the entire [0, BIT(ia_bits)) IPA space under
only the sleepable config_lock, issuing two synchronous SMCs
(RMI_RTT_DESTROY and RMI_GRANULE_RANGE_UNDELEGATE via free_rtt()) for each
destroyed RTT with no rescheduling point.

On CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels, tearing down a
large Realm with 4 KiB mappings can trigger need_resched latency warnings,
RCU stalls, or soft lockups.  Adding a periodic cond_resched() here, as
stage2_destroy_range() does, would avoid the stall.

[ ... ]

> @@ -346,28 +486,59 @@ void kvm_destroy_realm(struct kvm *kvm)
>  {

[ ... ]

> +out_keep_pgd:
> +	/* Leak the root RTT pages if any are still delegated to the RMM. */
> +	for (phys =3D pgd_phys; phys < pgd_phys + pgd_size; phys +=3D PAGE_SIZE)
> +		get_page(phys_to_page(phys));
> +out_free_pgd:
> +	/* Release host bookkeeping and any unreferenced root RTT pages. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);

[Severity: Low]
Does the out_keep_pgd error path leave leaked root RTT pages unaccounted in
NR_SECONDARY_PAGETABLE?

Pinning each page with get_page() keeps free_pages_exact() from freeing
them, but kvm_free_stage2_pgd() -> kvm_s2_free_pages_exact() still
unconditionally subtracts pgd_size from NR_SECONDARY_PAGETABLE via
kvm_account_pgtable_pages().

This is inconsistent with free_rtt(), which re-accounts leaked RTT granules
when rmi_free_delegated_page() fails.  Re-accounting the pinned root RTT
pages under out_keep_pgd would keep NR_SECONDARY_PAGETABLE consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210110722.3169=
3-1-steven.price@arm.com?part=3D6
