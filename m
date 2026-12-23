Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997943;
	b=WRRDJlP6wUE21Ue9t4XlcEezxYRzIUnEQ2aLjoGKOyC9kdGq3LkYEwPt7L+IwMGLMg3l
	 gIEFP/JBk1+PD1/VyghlGGKpaLVtgVGKKuLQRXbLjNMsNV2X0WD9qLwoNpPoK3EZljN6Z
	 72xE3Ps5yHspnaJ/5VlgoDCN7qBsMLl9p8GMyBVccEYNaMGFh+w05P/AqmkiEuZBi/T5h
	 QkCuYgqIVxnmHf2fGFJJy5Y4R+h2dKEbsH6KEY8luUENjAeCr/zXg1FyAq8KqWEJ1WsU+
	 tcb9rVlqfFVUKi982lpJgSUWWOROHO7ZlGE6DPIXMBCjjvBvDgkfoUtWNgPxrEoL3JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZThK4tU7Xt9aQlBk+Xizdnkh2YvwbPs27NV1MCglEq8=;
	b=f6Wmd6aPtFwitUJjht6pz2UmI5PKBIgVuFgJNLzVYd7DP2kAz1MUxPU6xg3RPz83ZcNE
	 gGH5ChrY4TezoQKP5j9hDO/z4rDLRiU3yqiqT+yQEerHreo6/XDvB+5xVs4aTTKr0OTgq
	 p1NwsbIz/yTzWoyC30ZI55EjTduxPfU+bSQdUtZKzSozAUVliQE0CvFZ9G5/l6qSGghDt
	 qSDARcpYSx7MMcQ3R2VA5Wh3q9cv1myMwUtol30dk6m0GSOq3lSCQEJ3Tt/nlKdcPjnEk
	 o1nFHpvlTVphZYbRB1Fqwtq18QqelmFo8oHeqH/ETlgSMMtWLDzJwiYQZtQRVaqwKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwFYlVfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3794606A31A;
	Wed, 23 Dec 2026 03:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwFYlVfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9F11F000D9;
	Wed, 23 Dec 2026 03:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997942;
	bh=ZThK4tU7Xt9aQlBk+Xizdnkh2YvwbPs27NV1MCglEq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwFYlVfkNVvcjpacEHe1VKtCD6NlrWhrl2tDet3U31qbp0qEaGGAopext7qa37SrY
	 1mQdevt7kxw/xP3UCR+iGjw/OwRBAffj03BJQzkQ+wpf1X3B6vOtQ8CvgwJbzzIq7E
	 TYwA4hdqyBIIs+BCmTt3np/YJe+I2/x3d1l0AR3JpfunY2A+eaClCc0wYTJp9+e8lg
	 DGvMwH7mZCGJVSPNn0HA2uAlMDXKT3SLjuVVnDkuGxwIUA7VHIkizcjKERAU9bxXZU
	 docD9F+X6T9oL5cr2jwGE92oXurPIrcft8salbQXpMT9zAYilqulZ5rTYB0sB61g9V
	 QPUSFJ0J2KekA==
Message-ID: <sashiko-outbox-285407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 12/86] KVM: arm64: pvm: Context-switch CPACR_EL1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-13-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-13-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:52:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: missing NOKPROBE_SYMBOL on PVM CPACR_EL1 switch
  helpers
- [Low] KVM: arm64: missing isb() after restoring CPACR_EL1 in
  __hyp_call_panic()
--

commit b3c13370eced0ed703b31ea8c5084b7d40d936fd
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Context-switch CPACR_EL1

This commit saves and restores the host CPACR_EL1 around PVM guest runs
and derives the guest's physical EL0 FP/SIMD permission from its
CPACR_EL1.FPEN and virtual execution mode while disabling EL0 SVE/SME
access and trapping trace registers.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index 8f1eedaa79895..efde374bd55db 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c

[ ... ]

> @@ -642,6 +645,33 @@ static bool fixup_guest_exit(struct kvm_vcpu *vcpu, =
u64 *exit_code)
>  	return __fixup_guest_exit(vcpu, exit_code, hyp_exit_handlers);
>  }
> =20
> +static void __sysreg_save_host_state_pvm(struct kvm_cpu_context *ctxt)
> +{
> +	if (!is_pvm_mode())
> +		return;
> +
> +	ctxt_sys_reg(ctxt, CPACR_EL1) =3D read_sysreg_el2(SYS_CPACR);
> +}
> +
> +static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
> +{
> +	if (!is_pvm_mode())
> +		return;
> +
> +	write_sysreg_el2(ctxt_sys_reg(ctxt, CPACR_EL1), SYS_CPACR);
> +}
> +
> +static void __pvm_load_cpacr(struct kvm_vcpu *vcpu, u64 cpacr)
> +{
> +	/* Keep the host's EL1 controls and trap trace register accesses. */
> +	cpacr &=3D ~(PVM_CPACR_FLAGS | CPACR_EL1_FPEN_EL0EN);
> +	cpacr |=3D CPACR_EL1_TTA;
> +	if (pvm_vcpu_fp_enabled(vcpu))
> +		cpacr |=3D CPACR_EL1_FPEN_EL0EN;
> +
> +	write_sysreg(cpacr, cpacr_el1);
> +}

[Severity: Medium]
Should __sysreg_save_host_state_pvm(), __sysreg_restore_host_state_pvm(),
and __pvm_load_cpacr() be marked NOKPROBE_SYMBOL() or __always_inline?

vhe/switch.o is compiled into normal .text rather than __hyp_text, so
arch_populate_kprobe_blacklist() does not cover it and sibling switch
helpers in this file carry NOKPROBE_SYMBOL().

If emitted out of line and probed with kprobes, a probe in
__pvm_load_cpacr() runs after __activate_traps() installs kvm_hyp_vector
into VBAR_EL1, routing the BRK into pvm_host_sync and panicking the host.

Probing __sysreg_save_host_state_pvm() or __sysreg_restore_host_state_pvm()
would also run inside the RCU extended quiescent state entered by
kvm_arm_vcpu_enter_exit() (and for restore, inside __hyp_call_panic()).

[ ... ]

> @@ -744,6 +780,7 @@ static void __noreturn __hyp_call_panic(u64 spsr, u64=
 elr, u64 par)
> =20
>  	if (vcpu)
>  		__deactivate_traps(vcpu);
> +	__sysreg_restore_host_state_pvm(host_ctxt);
>  	sysreg_restore_host_state_vhe(host_ctxt);
> =20
>  	if (is_pvm_mode())

[Severity: Low]
Does __hyp_call_panic() need an isb() after restoring the host sysregs
and before calling panic()?

Unlike the normal exit path in __kvm_vcpu_run_vhe(), there is no isb()
after __deactivate_traps() and __sysreg_restore_host_state_pvm().  An
exception or trace register access in panic() or a panic notifier could
run before the restored VBAR_EL1 and CPACR_EL1 take effect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D12
