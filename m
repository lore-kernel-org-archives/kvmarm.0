Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387293;
	b=xGMm0p6bC1eaBShEt3Q92LSN8Fxby+3MUehWntY2xBiITS3j7v1z36e0ruCzuk36+LR3
	 khy2BGrVRR3etFZyLpY/TK4fyAxWkimpR32XPy6y2yjxMZBxSft8QTJJJkBYKd2WM+QlX
	 xmh6t+fvl1/u1KgZeH0Ok3ajQbARXcEKBmDjEPEN+hrDEBM5okM634l9RQIikcc0vIgUa
	 VMlVt5nRHDDO+Q9YJVlRjlK0B7XQQBpCSe9Zkh9PR/zWp/icfwOqF26fmZ4VUSXJ7qREN
	 QxrFIdsiTpC1X5JqT7ZZ4BaSa+op65lMubgILEJzg9F+U0yK8NyJGuNAwN3/hvcOQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ed6xCDYPVNxFZ24ixQ9EbqiLJ0tIzV8zMgx23w3dkzA=;
	b=j4tQMxomisJfI2oouhYfha1VJB+GYbb8HP8Y/JveuATtWdvOalJhuwYTwX7GrY2C8oc2
	 yznpwqcP298nm1MWNcH58hFHfPCPoD/98mwmiWW6IfKHyNIugKpAbVxdBe21yKm901gbX
	 MCXfHJMW73GBjG6c0fc33C1QfPAjsnQiOIIaFSC6TSUtRj4NwHZ2Qjf9kMiQKR83iBubm
	 uFUqEj0g5oMkfmmu/jIpTYVWdUFrwQCB1RkPYk9PuMhfrAlQQQNaBMFVW4MIY6YZ/KLVA
	 RPearjOxdTsV6Ogam3oPwMfkrmwVjVtfOPGJqBR/q+XZoKGnUq++033oN/fW2Hc/Zkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1rP78RI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A90606A322;
	Fri,  4 Dec 2026 12:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1rP78RI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D68E1F000C2;
	Fri,  4 Dec 2026 12:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387292;
	bh=ed6xCDYPVNxFZ24ixQ9EbqiLJ0tIzV8zMgx23w3dkzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U1rP78RINOMqb9yMsPwNs/vGGlYyfYx4FOFpN4CMsjdc/DQpA7RE45I3A6FMQNqGp
	 FhMihMS3lCSXqe4N9ak+/FUOLCknlQFmw7xN76LOvOoXo7Rq/aOHK6KnPACK9U4dny
	 X7npV3TCVUmgj3SkTX+Sn4qLsJI+LsGziF+nJf+2gK0zXli33o5OftdJKWMF4B71Ut
	 mEmHYb3cokdqFtBnt+OJHtN72fym4+qDQIdHlQbcnTfxZECn1J9Y1yhg5dvoelaDvP
	 pKI7ng4g7HxCc53zp3aXu2OClajzDlyMe+Tr+GMB3eHFSa5DnLXV6q7LUUm5bG0pg0
	 3kan0FSCWRpKw==
Message-ID: <sashiko-outbox-249789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:28:12 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: kvm_destroy_realm() leaks mmu->pgt and
  last_vcpu_ran on error
- [Low] KVM: arm64: mix of guard(mutex) and goto cleanup in
  kvm_destroy_realm()
- [Low] KVM: arm64: mismatched RMI_SUCCESS check in realm_rtt_destroy()
--

commit 4cf622c6d71a9932890c5983b5d74291beb02ebe
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Destroy RTTs

This commit adds helpers to unmap a Realm's protected stage-2 range and
recursively destroy non-root Realm Translation Tables (RTTs) during Realm
teardown, deferring kvm_free_stage2_pgd() until after the RD is destroyed
and the root RTTs are undelegated.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9aa..f176ea9184d7c 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -102,6 +102,30 @@ static long realm_rtt_create(struct realm *realm,
>  	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
>  }
> =20
> +/*
> + * realm_rtt_destroy - Destroy an RTT at @level for @addr.
> + *
> + * Returns - Result of the RMI_RTT_DESTROY call, and:
> + * @rtt_granule:	RTT granule, if the RTT was destroyed.
> + * @next_addr:		IPA corresponding to the next possible valid entry we
> + *			can target
> + */
> +static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
> +			      int level, phys_addr_t *rtt_granule,
> +			      unsigned long *next_addr)
> +{
> +	unsigned long out_rtt;
> +	long ret;
> +
> +	ret =3D rmi_rtt_destroy(realm->rd_phys, addr, level,
> +			      &out_rtt, next_addr);
> +
> +	if (ret =3D=3D RMI_SUCCESS)
> +		*rtt_granule =3D out_rtt;
> +
> +	return ret;
> +}

[ ... ]

> +	for (addr =3D start; addr < end; addr =3D next_addr) {
> +		phys_addr_t rtt_granule;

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

[Severity: Low]
This question rests on an RMM ABI detail that could not be confirmed from
the kernel source: can SMC_RMI_RTT_DESTROY return a non-negative RmiResult
with RMI_RESULT_STATUS(ret) =3D=3D RMI_SUCCESS while any upper bits are
non-zero?

If so, rmi_rtt_destroy() sets *out_rtt (switching on RMI_RESULT_STATUS(ret))
and returns the raw result, but realm_rtt_destroy() skips assigning
*rtt_granule because it tests ret =3D=3D RMI_SUCCESS.  realm_destroy_rtt_le=
vel()
then enters case RMI_SUCCESS and passes the uninitialized stack variable
rtt_granule to free_rtt(), which can corrupt memory or crash during Realm
teardown.  Checking RMI_RESULT_STATUS(ret) =3D=3D RMI_SUCCESS in
realm_rtt_destroy() would avoid depending on the upper bits being zero.

[ ... ]

> @@ -352,14 +495,32 @@ void kvm_destroy_realm(struct kvm *kvm)
>  	struct realm *realm =3D &kvm->arch.realm;
>  	size_t pgd_size =3D kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
> =20
> +	/*
> +	 * Serialize final Realm destruction with Realm creation and stage-2 un=
mapping,
> +	 * which also access Realm state under config_lock.
> +	 */
> +	guard(mutex)(&kvm->arch.config_lock);
> +
>  	if (!kvm_realm_is_created(kvm))
>  		goto out_free_sro;

[Severity: Low]
This isn't a bug, but kvm_destroy_realm() mixes guard(mutex) with
goto out_free_sro cleanup.  Should it use explicit mutex_lock() and
mutex_unlock() (or scope-based cleanup for realm->sro as well) instead of
mixing the two styles?

>  	kvm_set_realm_state(kvm, REALM_STATE_DYING);
> =20
> +	/*
> +	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
> +	 * been destroyed and the root RTTs must be empty. Unmap protected IPAs
> +	 * and destroy any non-root RTTs before tearing down the RD. The root
> +	 * RTT pages are still owned by the RMM at this point, so keep the KVM
> +	 * pgtable alive until after REALM_DESTROY and undelegation.
> +	 */
> +	kvm_realm_unmap_stage2_all(kvm);
> +
>  	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
>  		goto out_free_sro;
> =20
> +	if (WARN_ON(realm_destroy_rtts(kvm)))
> +		goto out_free_sro;
> +
>  	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
>  		goto out_free_sro;
>  	rmi_free_delegated_page(realm->rd_phys);
> @@ -370,6 +531,9 @@ void kvm_destroy_realm(struct kvm *kvm)
> =20
>  	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
> =20
> +	/* Now that the realm is destroyed, free the entry-level RTTs. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +
>  out_free_sro:
>  	kfree(realm->sro);
>  	realm->sro =3D NULL;

[Severity: Medium]
Does jumping to out_free_sro on teardown errors leak mmu->pgt and
mmu->last_vcpu_ran?

Because kvm_uninit_stage2_mmu() skips kvm_free_stage2_pgd() for created
Realms, kvm_destroy_realm() is the only path that frees the host-only
allocations created in kvm_init_stage2_mmu().  When rmi_realm_terminate(),
realm_destroy_rtts(), rmi_realm_destroy(), or rmi_undelegate_range() fails,
skipping kvm_free_stage2_pgd() intentionally retains the still-delegated
pgt->pgd pages, but it also permanently leaks the non-delegated mmu->pgt
slab object and mmu->last_vcpu_ran per-CPU allocation.

Separating freeing of the host-only mmu->pgt and mmu->last_vcpu_ran
allocations from freeing the delegated pgt->pgd pages would avoid leaking
them on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204115725.4527=
2-1-steven.price@arm.com?part=3D6
