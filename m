Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387308;
	b=zkALA9C4Yuc68U8et92r2A2994UBqpUzSbpAgTrxvgWc/huli2xY2zEwUJrhot6kemQ6
	 OF2I/nW4+22/8/6zDjnK+JUfzt8wav8tr5/OKh7XgH0gUE/Udw1+UlG3fOF0u0MU/2Zzq
	 LBPaIpQ9yI5/OMLMaP2cqdWjdY20MHjfH9w6rJhVjrPEXGmzD9I1reHQGQTrZt9fFPXRd
	 IFmVxK3+caDCU/noHG499ACWY4L+H97h/gnb9vv4ufghE8YI+RRoe70X2X5z/cV+MomDt
	 YyVxQdAogWAcMPR1J6afqaF39pbXwoIiFWijQSlMdcfcAwoBCtdOR8XmkLkeF1mZi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ST2mkbGs1fQDeWaErBm1kmN46rXRDpD5R/4Vjmm5VPM=;
	b=Fmxapc61xeRd7LV8iJ8yCsgN+1opvFZLiBJaFm8WiYyhkhsq9mrnAqePEWibC4mlKcIr
	 I8E7zmkJMfpLuWFGry1rqE7miEuyfQyR/SZo1IAzh1IpfWUlNri0Bh0pjRacgFJEUlpLj
	 06Us1fGnnYNpVKO6aY+btdNqlZIljxjeTSW61W/++WgABzvkaxgS3INharZmA/fKug/pJ
	 qPI2mZq8FiZoBlNQUsejGEGSXn0XMxqJULZCRfhV8HAeyflL0Zn3i9pDOvwl2ZjF09dqr
	 N5K9NRnS9n40RRTzSSa/QYboOMl795s48C7TKnC4RjNQZ/q5wLNIAzVYnqj3ICj61wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1VAEcz1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A658A606A337;
	Fri,  4 Dec 2026 12:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1VAEcz1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4351F000CE;
	Fri,  4 Dec 2026 12:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387308;
	bh=ST2mkbGs1fQDeWaErBm1kmN46rXRDpD5R/4Vjmm5VPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V1VAEcz1j7r2AB2yt96UxtqVO9bAbhnND4OKsdMwlmNbHf3DTK9nEyCNwfpcvb8RQ
	 kIJh2zx0fduXeCXpRVk7MhVzaA3B+DkiM8fmwG5yC0c15AIhtoAXpwQ96mPIwRCGBp
	 xM2yVFwGpO4f4tTvX+aVQV6bBTFi0ktsGRp0GYvbdVdvRkijv5oUyVHkDugO2/2bCL
	 YEjegrMiXO1FgyUw2IQp6QtS2pHIN6abBqUK4reI0sTz3w+1p8neb6pOI9b6hABWD3
	 jloSidPRgHidQ3ZqX+H90c4qRzJf+nwKWv519WX6fwCB8T8wCa1aoLqCFaD4PAYjYD
	 ZirrurQDnxv7A==
Message-ID: <sashiko-outbox-249790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261204115725.45272-6-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-6-steven.price@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:28:27 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: early return on undelegate error abandons private
  unmap range
- [Medium] KVM: arm64: KVM_BUG_ON() warns on -ENOMEM in
  realm_unmap_private_range()
- [Medium] KVM: arm64: unhandled RMI_BLOCKED in Realm RTT unmap and
  create helpers
- [Low] KVM: arm64: try_topup never resets on address advance in private
  unmap
--

commit 6a6c7236f977c112e6be13a65e7a962486113d13
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers

This commit adds the RMI Realm Translation Table (RTT) creation and
unmapping helpers for CCA Realm stage-2 memory operations, and moves
rmi_addr_block_size_to_bytes() into include/linux/arm-rmi-cmds.h.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 6a8bff1d8d467..ee16f5364b9aa 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -16,6 +16,337 @@ u32 kvm_rmm_ipa_limit(void)

[ ... ]

> +static void realm_unmap_shared_range(struct kvm *kvm,
> +				     unsigned long start,
> +				     unsigned long end,
> +				     bool may_block,
> +				     struct kvm_mmu_memory_cache *mc)
> +{

[ ... ]

> +		ret =3D rmi_rtt_unprot_unmap(rd, addr, end, RMI_ADDR_TYPE_NONE,
> +					   0, &next_addr, NULL, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {

[ ... ]

> +		default:
> +			WARN_ON(1);
> +			return;
> +		}

[Severity: Medium]
Can an RMI_BLOCKED return from rmi_rtt_unprot_unmap() abort shared
unmapping mid-range?

rmi_smccc_invoke() only retries RMI_BLOCKED twice before returning it
for the caller to handle.  Hitting default here returns early from a
void invalidation callback, so callers such as MMU notifiers or
kvm_gmem_punch_hole() can reclaim or free host pages while the Realm
still has live unprotected stage-2 mappings to them (use-after-free).

realm_unmap_private_range() has the same early return on RMI_BLOCKED,
leaving still-mapped, still-delegated granules to be freed back to the
host allocator.  realm_create_rtt_levels() also warns and turns
RMI_BLOCKED into -ENXIO instead of retrying or returning -EAGAIN,
which triggers KVM_BUG_ON() in realm_unmap_private_range().

[ ... ]

> +static void realm_unmap_private_range(struct kvm *kvm,
> +				      unsigned long start,
> +				      unsigned long end,
> +				      bool may_block,
> +				      struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm =3D &kvm->arch.realm;
> +	unsigned long rd =3D realm->rd_phys;
> +	unsigned long next_addr, addr;
> +	bool try_topup =3D may_block;
> +	long ret;
> +
> +	for (addr =3D start; addr < end; addr =3D next_addr) {
> +		unsigned long out_range;
> +		unsigned long flags =3D RMI_ADDR_TYPE_SINGLE;
> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
> +
> +		ret =3D rmi_rtt_data_unmap(rd, addr, end, flags, 0,
> +					 &next_addr, &out_range, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			ret =3D undelegate_range_desc(out_range);
> +			if (WARN_ON(ret))
> +				return;
> +			break;

[Severity: Medium]
Does returning here on an undelegate_range_desc() failure abandon
unmapping and undelegating [next_addr, end)?

Because kvm_realm_unmap_range_filter() returns void, callers such as
kvm_gmem_punch_hole() still truncate and free the remaining backing
pages back to the host allocator.  Leaving [next_addr, end) mapped in
a runnable Realm and still delegated risks guest use-after-free and
host Granule Protection Faults.

Continuing the loop after WARN_ON(ret) would leak only the failed
range (as rmi_sro_free() does) while still unmapping the rest.  The
other early returns in realm_unmap_private_range() also exit without
marking the VM bugged via KVM_BUG_ON(1, kvm).

[ ... ]

> +			if (try_topup) {
> +				bool lock_dropped;
> +
> +				if (realm_unmap_cache_topup(kvm, mc,
> +							    level - err_level,
> +							    &lock_dropped))
> +					try_topup =3D false;
> +				if (lock_dropped) {
> +					/* Retry the RTT walk with mmu_lock held. */
> +					next_addr =3D addr;
> +					break;
> +				}
> +			}

[Severity: Low]
Should try_topup be reset to may_block whenever addr advances?

Once realm_unmap_cache_topup() fails for one address, try_topup stays
false for the rest of the range.  If the loop moves on (for instance
after a concurrent split/unmap while mmu_lock was dropped, or via the
atomic fallback), later splits in the same call skip sleepable topups
and rely only on GFP_ATOMIC, making a failed split and KVM_BUG_ON()
more likely.

> +
> +			ret =3D realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (!ret) {
> +				next_addr =3D addr;
> +				break;
> +			}
> +
> +			/* A failed split cannot leave the backing pages mapped. */
> +			KVM_BUG_ON(1, kvm);

[Severity: Medium]
Can this KVM_BUG_ON(1, kvm) trigger a host WARN_ON_ONCE() on -ENOMEM?

When realm_create_rtt_levels() fails with -ENOMEM (from a GFP_ATOMIC
allocation failure or rmi_delegate_page() failure in
alloc_delegated_granule()), KVM_BUG_ON() emits a WARN_ON_ONCE(),
tainting the kernel and panicking hosts with panic_on_warn=3D1 on an
out-of-memory condition rather than a kernel bug.

Unlike realm_unmap_shared_range(), which uses WARN_ON(ret !=3D -ENOMEM),
this warns unconditionally.  Using kvm_vm_dead(kvm) on -ENOMEM and
reserving KVM_BUG_ON() for ret !=3D -ENOMEM would still kill the VM
without firing a warning on allocation failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204115725.4527=
2-1-steven.price@arm.com?part=3D5
