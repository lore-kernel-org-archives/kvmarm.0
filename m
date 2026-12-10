Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902242;
	b=g/Vbq9z3MAN5Qc6Akpwl+Yq1MJSamL5WVzzAWIvWWeHqnVzYylLrwiL/10Y0NtEcrjKl
	 H9jCnrKTCrffeYvusStbWu2BNubnR+zvr5431xI4MwV8Ol0ubJLf3dBl0znwuJpOQHJtP
	 RrVHor+LGyg5/QX2QKVFmxvPA2tY+xxNJ+hT0iN3V0pvvflwVzwwJgpqZTJx9dkBrMgfo
	 9tHlXN5fXCPkU8cafVh2/Gp8BS7LtxKxF91MyaX2THkJ3Nodtdv2FwaT/SXmVstKAx6Kn
	 6Ru/n0TVTDTVgMitQVbQyY+tH9QS8wA9psNVETXcrg5ntmh/HFHgBNNqvO8zP9tpkpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u52wa4AojUwMwo1IlrrhRJZssLFuX7hlLrmE4qLzx5g=;
	b=ZGXS9DzK2n4Etenzn5pdGcLQ7l9XtOvQ9YUKHVOUg6+bwqTQJVoIUQO/5SmC2NscNPY7
	 4df7BVbIXzMoH5YFfMi5uHDs3VRrhcvMt6DTcw+xjE8PPfAKCyXrUsDvNgT2EB3pTFXsF
	 SZETzopv7hJ/MbG5q97B5E/29LuV7UgA+qVbcn00Q9elPJk9gN/QHA9i2mBl3zj9PmRcd
	 PNc542lyon56vN338O9j61Syo/Jlw/8/IncJbuH7eOhW0bTG0mhRhBBSIUMsqjgwTGyfu
	 JDTZ4zbU0PRP9J7vbr7d4jMdExihuKrgbYLUAj75OGtIflXcS0XIxAYUzpmBu+MAIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgmBMK2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ECB606A31A;
	Thu, 10 Dec 2026 11:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgmBMK2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D601F00A04;
	Thu, 10 Dec 2026 11:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902242;
	bh=u52wa4AojUwMwo1IlrrhRJZssLFuX7hlLrmE4qLzx5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgmBMK2B3Gn8d7+Yr4LhgL3CGPxskcECTeQqXWT0Mzq2mL3nYABHWmTCqoRfC+DUH
	 NdSmAivP52cXW5wa3+resBMMMMsUfJgyzJliMICXRnSxHI168mbHSafmxJ2XqnE2vh
	 SVzCACfzJb2o+2S1PGf/33qwu3kE4awFZTkLaEU5SsJrw8RYI1VxDejcMWfZWrUwwy
	 9a4HxcPd4WELUdG1xubpdXg+GWxU/a3JecIx4+fWCdZgPWg73KGeiDSFh4OCnjR5km
	 jWB1IlK9hY81MLPuulb03RKEIhhgp3h49ocnKPX7VLQV/uyURMgv/EBG2pMX3XtdSM
	 hCG69v4SZl6IQ==
Message-ID: <sashiko-outbox-260910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261210110722.31693-6-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-6-steven.price@arm.com>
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
Date: Thu, 10 Dec 2026 11:30:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: undelegate_range_desc() does not pin pages or
  retry on failure
- [Low] KVM: arm64: question on RMI_ERROR_RTT handling in
  realm_create_rtt_levels()
--

commit f92fcb86c7bc271e2ccca23700313a3b3e8e992f
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers

This commit adds RMI RTT creation and stage-2 unmap helpers for CCA Realms,
and moves rmi_addr_block_size_to_bytes() to include/linux/arm-rmi-cmds.h so
KVM can share it with the RMM driver.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index e20d71f5553f3..1f83b8390b280 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -16,6 +16,332 @@ u32 kvm_rmm_ipa_limit(void)

[ ... ]

> +static int realm_create_rtt_levels(struct realm *realm, unsigned long ip=
a,
> +				   int level, int max_level,
> +				   struct kvm_mmu_memory_cache *mc)
> +{
> +	long result;
> +	phys_addr_t rtt =3D PHYS_ADDR_MAX;
> +	int ret =3D 0;
> +
> +	while (level++ < max_level) {
> +		if (rtt =3D=3D PHYS_ADDR_MAX)
> +			rtt =3D alloc_rtt(mc);
> +		if (rtt =3D=3D PHYS_ADDR_MAX)
> +			return -ENOMEM;
> +
> +		result =3D realm_rtt_create(realm, ipa, level, rtt);
> +		if (result < 0) {
> +			ret =3D result;
> +			break;
> +		}
> +
> +		if (RMI_RESULT_STATUS(result) =3D=3D RMI_ERROR_RTT &&
> +		    RMI_RESULT_DATA_LEVEL(result) =3D=3D level - 1) {
> +			/* The RTT already exists, reuse the granule at the next level. */
> +			continue;
> +		}

[Severity: Low]
This question rests on an RMM architectural detail that could not be confir=
med
from the kernel source: can SMC_RMI_RTT_CREATE at level return RMI_ERROR_RTT
with RMI_RESULT_DATA_LEVEL(result) =3D=3D level - 1 for any RTTE state at
level - 1 other than a table entry?

If so, realm_create_rtt_levels() skips creation, frees the unused granule, =
and
returns 0.  Both realm_unmap_shared_range() and realm_unmap_private_range()
then set next_addr =3D addr and retry the unmap without a retry bound, which
would spin indefinitely while holding write_lock(&kvm->mmu_lock).

[ ... ]

> +static void realm_unmap_private_range(struct kvm *kvm, unsigned long sta=
rt,
> +				      unsigned long end, bool may_block,
> +				      struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm =3D &kvm->arch.realm;
> +	unsigned long next_addr, addr;
> +	bool try_topup =3D may_block;
> +	long ret;
> +
> +	for (addr =3D start; addr < end; addr =3D next_addr) {
> +		unsigned long out_range;
> +		unsigned long flags =3D RMI_ADDR_TYPE_SINGLE;
> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
> +
> +		ret =3D rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,
> +					 &next_addr, &out_range, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			ret =3D undelegate_range_desc(out_range);
> +			WARN_ON(ret);
> +			break;

[Severity: Medium]
Does this leave still-delegated pages unpinned when undelegate_range_desc()
fails?

rmi_smccc_invoke() only retries RMI_BLOCKED twice before returning it, and
rmi_undelegate_range() stops on any non-RMI_SUCCESS result expecting the
caller to leak pages that cannot be undelegated.

Because this path only logs WARN_ON(ret) and kvm_realm_unmap_range_filter()
returns void, callers such as kvm_gmem_punch_hole() immediately free those
still-delegated folios back to the Normal-world page allocator.  Any later
host access to them will trigger a fatal Granule Protection Fault.

Should undelegate_range_desc() retry RMI_BLOCKED or pin the affected pages
with get_page() on failure, matching rmi_free_delegated_page()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210110722.3169=
3-1-steven.price@arm.com?part=3D5
