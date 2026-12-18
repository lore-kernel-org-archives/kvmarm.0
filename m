Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584736;
	b=KWvu6gD947UXGqvEb+E0FQVtOhN+qZJKv9RSXdvkhci0/npsZ9Z7caCX+XfIHllNj7of
	 VsAF4qzeybBo0XPbmtYFyeXDk9lL0UfbalsFTVb/nRqqjh2zdrfGLPWd8Zo/Kz/laO3pO
	 XIIILD0IeTu9jUQqe/wNlt/KeY5q0SxPX5Znz2dZh68t3nc8mdjS9oKn2ojjOI/AyTTKv
	 YyInYEYbb7291dnq0uoAEhy66SxkMK+jkpttX/dHWF9zD5CrZqyaAqZ7/oftGAOjin41m
	 g8IQmBioNYhIhOMtJKsnMWss14zU6HpodvrFdtKScb/F5EVtwZHBSfUubqVUMjes+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p/Zs11F24cY/wo7IciTSBpZk4zwoh1rHa0QXxLSq1UY=;
	b=J5+JU2J9V2QSYIKH07Cf2JiI6FztSc3ccKezj6w/AktLLhD+UVPWczectCkJS3ZTpGBb
	 KCZhqJzP3hScBQjFZGfWjd23RyDWB64oM467OGHkNbzqH3A7scEB5DzFBvd2VonBuSmx1
	 NJ00CcUz2ZG1HDzl3irwkh8KmX1n+joehcealInPijkT74HaUcpgV6Wri5x8lfZW2LdJ/
	 1KnqrSugVHw729G5dn9ptOPgCMcgEEpteRWK8c4gM99fxv7RWu9cdV5ZdbzuRmL2OdlVI
	 EynxHPwHpIOD1AL3T0oF8OrItNf8jlh1JGN4JkzCmfvpmQqcd4sLsIWzHIYrBK4qpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0z5mKmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833D3606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 09:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0z5mKmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2ED11F000D9;
	Fri, 18 Dec 2026 09:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584736;
	bh=p/Zs11F24cY/wo7IciTSBpZk4zwoh1rHa0QXxLSq1UY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h0z5mKmKeX8Wt5rJO0ey25lQh5f3IbRgvmv9DYhriDt5YkRYlAUDpYVcq/MwrOAc7
	 RzDZUxmnxyHTDJ2gluaORVsXCIGWfG8bFeMVRxId87Nbhi1nhTMQ3cHdi8oLC2W3hW
	 1bXg7HhXiasgHYuYw+JQI8v8Aafle27M+D5P7bRwn3imtAmEG8hkTeD+lmwaSd++Ds
	 iDST6RBHssw7VIvGyrjPFQQxeQMNViyAwDKocy/eY4iOgSk2Cr5oaN0ytBKfPkKCaS
	 orOmGMRuBx+mPSAolLiSXuwrf2tBjaKZsm/o8jaPIxd/sXi1G3VCuw1gVhaGOSS4y5
	 T4EUP6D5A/JPg==
Message-ID: <sashiko-outbox-277091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] KVM: arm64: nv: Invalidate perf events on nested
 transitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Upton" <oupton@kernel.org>, kvmarm@lists.linux.dev
Cc: "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261218084411.1798759-11-oupton@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-11-oupton@kernel.org>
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
Date: Fri, 18 Dec 2026 09:05:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: over-broad PMU reload on nested transitions in
  kvm_pmu_nested_transition()
- [Low] KVM: arm64: check_vcpu_requests() checks KVM_REQ_RELOAD_PMU
  before nested IRQs
--

commit a623c589d92aac062d750bda439ac404b5e4d68c
Author: Oliver Upton <oupton@kernel.org>

KVM: arm64: nv: Invalidate perf events on nested transitions

This commit updates kvm_pmu_nested_transition() to check all implemented
PMU counters with attached perf events rather than only enabled counters,
and invalidates affected events via kvm_pmu_invalidate_event_mask().

> diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
> index b0a407e84df56..1a84a8ccfc484 100644
> --- a/arch/arm64/kvm/pmu-emul.c
> +++ b/arch/arm64/kvm/pmu-emul.c

[ ... ]

> @@ -1400,13 +1398,11 @@ void kvm_pmu_nested_transition(struct kvm_vcpu *v=
cpu)
>  		 * different at EL1 vs. EL2, as we're multiplexing the true EL1
>  		 * event filter bit for nested.
>  		 */
> -		if (kvm_pmc_counts_at_el1(pmc) =3D=3D kvm_pmc_counts_at_el2(pmc))
> -			continue;
> -
> -		kvm_pmu_create_perf_event(pmc);
> -		reprogrammed =3D true;
> +		if (!pmc->perf_event ||
> +		    kvm_pmc_counts_at_el1(pmc) =3D=3D kvm_pmc_counts_at_el2(pmc))
> +			__clear_bit(i, &mask);
>  	}
> =20
> -	if (reprogrammed)
> -		kvm_vcpu_pmu_restore_guest(vcpu);
> +	if (mask)
> +		kvm_pmu_invalidate_event_mask(vcpu, mask);
>  }

[Severity: Medium]
Does calling kvm_pmu_invalidate_event_mask() here regress nested
transition overhead by reloading every implemented PMU counter?

kvm_pmu_invalidate_event_mask() stops the counters in mask and posts
KVM_REQ_RELOAD_PMU, discarding mask.  On guest re-entry,
kvm_vcpu_reload_pmu() passes kvm_pmu_implemented_counter_mask(vcpu) to
kvm_pmu_reprogram_counter_mask().

Every unaffected counter with an attached perf_event then goes through
perf_event_enable() or perf_event_disable(), taking ctx->mutex and
ctx->lock even when already in the target state.  Any enabled counter
with a NULL perf_event also retries kvm_pmu_create_perf_event().

[Severity: Low]
Can posting KVM_REQ_RELOAD_PMU here cause an extra aborted guest-entry
pass when injecting a nested hypervisor IRQ?

When KVM_REQ_GUEST_HYP_IRQ_PENDING triggers kvm_inject_nested_irq() ->
kvm_inject_nested() -> kvm_pmu_nested_transition(), check_vcpu_requests()
has already checked KVM_REQ_RELOAD_PMU:

arch/arm64/kvm/arm.c:check_vcpu_requests() {
	...
		if (kvm_check_request(KVM_REQ_RELOAD_PMU, vcpu))
			kvm_vcpu_reload_pmu(vcpu);
	...
		check_nested_vcpu_requests(vcpu);
}

The pending KVM_REQ_RELOAD_PMU then makes kvm_vcpu_exit_request() abort
guest entry in kvm_arch_vcpu_ioctl_run() after disabling preemption and
IRQs and flushing hwstate, forcing the pre-entry loop to run twice.
Moving check_nested_vcpu_requests() before KVM_REQ_RELOAD_PMU would
avoid the extra pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218084411.1798=
759-1-oupton@kernel.org?part=3D10
