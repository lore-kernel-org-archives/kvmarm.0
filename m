Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584832;
	b=uEq1MKxXVh2g1bl1tYTmsLjmPyjLBdS29wH4pncx3BN/2dpwPtDXEQKkdW9RZ0UZ6b8Y
	 D1eqB3xA2ld9/ivFvDhUmwHU3sANG6I0rsOb48FPa8CB23G+H6/1qPcnD13uU95V3jRsW
	 k5ropn/sadKYXk6w1Tg4tXFZ0fuQyTbXPu+lNDEA5JpJW870QK0+DOfOMoGQnt6lglp8A
	 /p+XjmNOQqGW1AH9KlbsiP4dwxagc/aKqAZOGIwb4vnYQ+Zd88zdTeW5EajG/CIjJ6soz
	 pSzqm6pcRlr5ybYukY4MYRFzeRFrcFPvJS6nnxhwvzbVLScBhnybWQcifgvFLcs1l0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fbmL0kU1ClV2osvWAm+TW1ZbDtd1McugxwC6SUM0/Ww=;
	b=G/5B9Y11cal/xyP7pdKo3pMmJijAiVbX3EG/chi+ZgwuEYi0j6w6sWINr29x3Z9BpkIi
	 E6qQinM35ifRbasfONI9IInKqD1ZqQAP9MRmjMyjLvD2rlLX45Xp518/qUY67hNmG5R/4
	 csm3nI7F4brHKz6EuYZOevATrhvQICqQENe/CD5gGblhjSRReanJzxdW0gjIRG/5zdSZq
	 UCzOminyQg7F820A8OKTvZqAdSpLPtFfGk7+Vews/NSEDXqiLrsUHNs17eoyPi1hQwvAT
	 pt7rYwF7fYIbDAuV3dlL96JdPkNprf/wDqWLL5D/43Sjcyq4AsvDs7E0WRLE6zhf8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0eqWFny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472D6606A684
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 09:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0eqWFny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060051F000D9;
	Fri, 18 Dec 2026 09:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584832;
	bh=fbmL0kU1ClV2osvWAm+TW1ZbDtd1McugxwC6SUM0/Ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k0eqWFny82ne1y+fgXHrw6J87J7teK6cTlu1GrnEB2iW7l7vJf6cwH5BhpCs33nZT
	 gvthgiKzGuTeqrCwi809jvIPNCpTNDTcELn9X9DO1kHOFteczBtQtYSHCJRLpa8ZuG
	 m83568LgiLfHMmdS2MkxFCKKGsjGfhhc0IiJX0ldZLGAn/OQozjBkEdej1kce+1Rwg
	 QNfFxtFmau7rHg3kjk5JWpt/o6wkfGkNqAAz73w1Y9r8nx1rGdd0n32G4zOdyvfejf
	 JldhPtogl3qb5GcjxNyPGXs6xmwKc6PoCBxlJjru9ZacH28UahYfl/n0YX9ETbYc+/
	 rESPY1mAHzGWQ==
Message-ID: <sashiko-outbox-277098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/11] KVM: arm64: nv: Invalidate perf events for PMU
 fields in MDCR_EL2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Upton" <oupton@kernel.org>, kvmarm@lists.linux.dev
Cc: "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261218084411.1798759-10-oupton@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-10-oupton@kernel.org>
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
Date: Fri, 18 Dec 2026 09:07:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: access_mdcr() invalidates all PMU perf events on
  any field change
--

commit 9d6f29edfa6dcc0f06cd9d9d6e837868327d805d
Author: Oliver Upton <oupton@kernel.org>

KVM: arm64: nv: Invalidate perf events for PMU fields in MDCR_EL2

This commit reads back the sanitised MDCR_EL2 value in access_mdcr() and
invalidates all implemented PMU counters whenever HPMN, HLP, HPMD, or HCCD
changes.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index e8fa577961b5a..69e1f39974906 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

> @@ -3150,15 +3151,23 @@ static bool access_mdcr(struct kvm_vcpu *vcpu,
>  		u64p_replace_bits(&val, hpmn, MDCR_EL2_HPMN);
>  	}
> =20
> +	/* Read back after assignment to get the RESx sanitised view */
>  	__vcpu_assign_sys_reg(vcpu, MDCR_EL2, val);
> +	val =3D __vcpu_sys_reg(vcpu, MDCR_EL2);
> =20
> -	/*
> -	 * Request a reload of the PMU to enable/disable the counters
> -	 * affected by HPME.
> -	 */
> +	/* Changes to the enable bit can be handled by KVM_REQ_RELOAD_PMU alone=
 */
>  	if ((old ^ val) & MDCR_EL2_HPME)
>  		kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
> =20
> +	/*
> +	 * Everything else changes the context of the counters and requires
> +	 * reprogramming the backing perf events.
> +	 */
> +	mask =3D MDCR_EL2_HPMN | MDCR_EL2_HLP | MDCR_EL2_HPMD | MDCR_EL2_HCCD;
> +	if ((old ^ val) & mask)
> +		kvm_pmu_invalidate_event_mask(vcpu, kvm_pmu_implemented_counter_mask(v=
cpu));

[Severity: Medium]
Can access_mdcr() narrow the counter mask passed to
kvm_pmu_invalidate_event_mask() per changed field, as kvm_pmu_handle_pmcr()
does?

Passing kvm_pmu_implemented_counter_mask(vcpu) tears down and recreates the
backing perf_event for every implemented counter on any change to HPMN, HLP,
HPMD, or HCCD.  For a nested hypervisor toggling HCCD or HPMD across L1/L2
transitions, this adds unnecessary perf_event teardown on MDCR_EL2 traps.

Each field only affects a subset of counters: HCCD only affects the cycle
counter, HLP only affects kvm_pmu_hyp_counter_mask(vcpu) (which is empty
when HPMN equals nr_pmu_counters), HPMD excludes hyp-reserved counters, and
HPMN only changes membership between the old and new hyp masks.

Computing the union of affected counter masks and skipping invalidation when
the mask is zero avoids reprogramming unaffected counters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218084411.1798=
759-1-oupton@kernel.org?part=3D9
