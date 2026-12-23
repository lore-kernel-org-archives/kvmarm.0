Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001407;
	b=uCJtfbmypATUaUNBsFHaL0pIyaMItnZuA8k7UL8mbwVp4n0oLDBYEldw4HJmK3+19FhD
	 cygh4Bt0erc1QXAo98IajXjWzmdZiChAbMhKBTTQ4IhJ819/lX0EfKCCANrzrX3SaxxrY
	 oszqxz2kfHd7YpYJsouwA7v2JygWgJIZg2ND6+O3iiVlIixtKMal4Yxb91/V6Bp/V7KFB
	 q5YQJyAgxhN0WPQLm7XF0SMg1HIWg0Ty9REH106x4g+RPKk9YGRq/nFjF7nZ82LP6eGK2
	 LeFMxPAHkzV0/6idxTyl14bXaaLXmxnBoCypDoOROPvCVJcD3yKs6Htzg2UE/stZhpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JcOd1RqDLL+3bFndsKG87HszotEoR+3xqg2ZkcUiNcw=;
	b=nRPgiuAiuQKnZgK9OnJIMEXUIKORt2E9WgKnBUlnWa2LGa+8FxSzWdWo6kvULWv3/068
	 azL8S5z+zvjFGJDDSxqe8IVrjbAYf9MLb6etxAthBuZZ1oke54aalnHfBg9tz1KC1My1b
	 LhmaNif+++IeBEt9zJCZd/MtKy+sQedm1bIpUR8e30uynfRvMO82bO3Ij6cTy4SihCe44
	 a6t3X53nB6iB1f0aTncuMzay7BKxdGbKwckKeqqQk1867bBNsO8ROLDlwh0JlQ8eGQESi
	 ZFRmJngj0B3uzcxqLFCjIb6r8pK610wPEiKLZ8GEyAOuMweBRIZs9G/iJT5rPCH2eig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNqWGYoq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE60606A31A;
	Wed, 23 Dec 2026 04:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNqWGYoq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E85991F000D9;
	Wed, 23 Dec 2026 04:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001407;
	bh=JcOd1RqDLL+3bFndsKG87HszotEoR+3xqg2ZkcUiNcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PNqWGYoqPXnPI4Jl/iKA2QgI1nisSPETXjAPUtpcIP8hEmn2uGcgcV7V5fJkBjuXC
	 vot/Hz5CVHC0v455Vc44aJph3BqqJbT42tBTqBNBbEAF6rJT9+jFneJt2leVR0185h
	 QdT2qGhDWmbgOovWeCv+FPtVTiu8XNGv7bagfwZE9QibX4rd+aBNqX40kCtNgjaW6j
	 yD8hi3+veZ1xSiqnzenlUqDoxLmEg23nvXB/WrgVvpLZSXYnFesJgdkQvkonC7xD8e
	 vyogqORl2ffwQbM9GytcEIO1ztMY56Ot0ohJrs7j4/KUY2hcLcGoeaznfCEnnS2ac7
	 GE0gfPJKXlMSg==
Message-ID: <sashiko-outbox-285529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 73/86] KVM: arm64: pvm: Handle counter reads in the
 vCPU run loop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-74-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-74-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:50:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: pvm: kvm_hyp_handle_pvm_counter() calls
  instrumented counter path
--

commit 250edecf1fc13906833e6b82ad775517bf633963
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Handle counter reads in the vCPU run loop

This commit adds kvm_hyp_handle_pvm_counter() to satisfy permitted
CNTPCT_EL0 and CNTVCT_EL0 reads directly in the vCPU run loop without
returning to the outer trap dispatcher.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp=
/include/hyp/switch.h
> index aac934b53483f..e0b4d5859cd22 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/switch.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/switch.h

[ ... ]

> @@ -732,6 +733,35 @@ static inline u64 compute_counter_value(struct arch_=
timer_context *ctxt)
>  	return arch_timer_read_cntpct_el0() - timer_get_offset(ctxt);
>  }
> =20
> +static bool kvm_hyp_handle_pvm_counter(struct kvm_vcpu *vcpu)
> +{
> +	u64 esr =3D kvm_vcpu_get_esr(vcpu);
> +	u64 val, access;
> +
> +	if (!is_pvm_mode() || !(esr & ESR_ELx_SYS64_ISS_DIR_READ))
> +		return false;
> +
> +	switch (esr_sys64_to_sysreg(esr)) {
> +	case SYS_CNTPCT_EL0:
> +		access =3D ARCH_TIMER_USR_PCT_ACCESS_EN;
> +		break;
> +	case SYS_CNTVCT_EL0:
> +		access =3D ARCH_TIMER_USR_VCT_ACCESS_EN;
> +		break;
> +	default:
> +		return false;
> +	}
> +
> +	if (pvm_vcpu_in_user_ctxt(vcpu) &&
> +	    !(__vcpu_sys_reg(vcpu, CNTKCTL_EL1) & access))
> +		return false;
> +
> +	val =3D kvm_rv_timer_get_reg(vcpu, KVM_REG_ARM_TIMER_CNT);

[Severity: High]
Is it safe to call kvm_rv_timer_get_reg() from the vCPU run loop?

kvm_hyp_handle_pvm_counter() runs in fixup_guest_exit() while RCU is in an
extended quiescent state and VBAR_EL1 is __pvm_hyp_vector.  The path
kvm_rv_timer_get_reg() -> rv_counter_read() -> arch_counter_read_cc() calls
functions lacking noinstr, notrace, and NOKPROBE_SYMBOL.

If a kprobe is attached to kvm_rv_timer_get_reg() or arch_counter_read_cc(),
the BRK vectors through pvm_host_sync to kvm_unexpected_el2_exception() and
panics the host via hyp_panic() when a PVM guest reads a counter.  Enabling
ftrace or BPF tracing there also runs callbacks while RCU is not watching.

Computing the counter inline from noinstr-safe primitives, as
compute_counter_value() does, would avoid calling into instrumented code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D73
