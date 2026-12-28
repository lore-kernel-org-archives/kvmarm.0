Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442219;
	b=lbyuD7+AfqQDBg8FqLVEa8IxlTqxRHmz32H0ryIkns0LBw+/MjjPzPxJrOPONOQdcP2Q
	 cAh9AufFZEyIL4LpzN4TO2zW3rHTztJYMVLaLOEZCjdR0C2CPd6aEuzh89n0IDqOKfTZj
	 isUtirrleKAavsc/UhOSlNr2bYXu+Ux3kgwnB59Y5GJMnJEMDWHqEqu8L4MtHcCyGOaVc
	 m6Aqt/rYmf+2XZBPaGGwrg+3IXtEoxgb9tlXlfc4IenfEpsZX+I4qVvSW+ncfLsv0RpnG
	 vIcZt4PfXFniWhjbQ0nm5IcR4aOWGvFDXuGrdhzD303h3Z8EP0HI9ejcQUt5X/pjU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GvoBuZAiUiApNWNpzYwG8FK6SCKS+RqTTuvqM5Jh/ms=;
	b=g175SOrB60VjJO8AHKQHVU9IHWr5ogvNjCTVB+W99FynGfDwYZbNYH1BWxXQAjBcZuuT
	 SaPV30Ewoo1xwNM+fKqvuxB3yTQjnkDUM/Wu3Yl9G89FIEcJox2oTcv6+hurO6DLsf3zc
	 ZkpmLrSo+cymlxIks+kiFUhEe7IE7GYdqwLM7cULvbSBghFoNx56kkDHQvBya2dfdiWnm
	 +WWwZj5tL8H8CUls8cRtGyXsos+Xjx7CQ6GPas01XFhO+kwCLUlBaiadmc05IdYSedTqP
	 23JyzF11EDlqfumggX5HYMwCuO/9bY6QsBSQno9ZWaK6tjcbRpKhP4+sVqqf8rnSfJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCcD+GM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD47B606A31F;
	Mon, 28 Dec 2026 07:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCcD+GM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65EA91F000DA;
	Mon, 28 Dec 2026 07:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442219;
	bh=GvoBuZAiUiApNWNpzYwG8FK6SCKS+RqTTuvqM5Jh/ms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCcD+GM5ihdI2t5uc5Kv7/3tgd9mR8UkaJe4XGIMVIajvTgJvYAw3iNZNrbwTax79
	 dakvOxqmomB5U30jqfBHsROSNGlkRg8/EIJHD7nlkevsxTIJowSxh19zE/McO1mT5M
	 CLgwoXDuRw7yB5kj3381FwZBLsp2+3JNll3KI9RSBVvdaaMEdybQCQFd+c+gAI1uAh
	 9jVMuNheDwFxbnNK64aeMWcZfyYzShOMSFUA5k3sLTaHIMAsPdgNrk/UqEB0iOZc4q
	 bc9EwIIuFXy8qZZ12tSrhpZUPqYNlGKbFYkRztkXRh3puBPMmf1pv1vQ7iOJmoxNSW
	 B0L6GrrKBvSIQ==
Message-ID: <sashiko-outbox-290104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] KVM: arm64: pkvm: Handle the protected vtimer in
 EL2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <ae4d37f2a5f479bcb71fd74b45c52216b4ca27d6.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
 <ae4d37f2a5f479bcb71fd74b45c52216b4ca27d6.1798440271.git.haseeb.ashraf@siemens.com>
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
Date: Mon, 28 Dec 2026 07:16:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pkvm: pvm_access_vtimer() lacks EL0
  CNTKCTL_EL1.EL0VTEN check
--

commit 8a82ea835274da06667a635fd6ac5c2e0f984ee7
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: pkvm: Handle the protected vtimer in EL2

This commit handles trapped virtual timer register accesses for protected
VMs in EL2 under the AmpereOne AC04_CPU_14 workaround and enables the
workaround in pKVM mode.

> diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe=
/sys_regs.c
> index e5502d5651b05..92ea8f78e710e 100644
> --- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
> +++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c

[ ... ]

> @@ -372,6 +374,63 @@ static bool pvm_idst_access(struct kvm_vcpu *vcpu,
>  	return false;
>  }
> =20
> +static bool pvm_access_vtimer(struct kvm_vcpu *vcpu,
> +			      struct sys_reg_params *p,
> +			      const struct sys_reg_desc *r)
> +{
> +	u64 now, cval, ctl;
> +
> +	/*
> +	 * Without AC04_CPU_14, the Oryon CNTVOFF workaround may trap these
> +	 * accesses. pKVM does not support that path, so preserve the old UNDEF.
> +	 */
> +	if (!has_broken_timer_cval()) {
> +		inject_undef64(vcpu);
> +		return false;
> +	}
> +
> +	/* Order the counter sample with respect to the trapped access. */
> +	now =3D arch_timer_read_cntpct_el0();
> +	cval =3D __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
> +	ctl =3D __vcpu_sys_reg(vcpu, CNTV_CTL_EL0);

[Severity: Low]
When CNTHCTL_EL2.EL1TVT is set by __timer_enable_traps() and the guest has
CNTKCTL_EL1.EL0VTEN cleared, can an EL0 access to CNTV_TVAL_EL0,
CNTV_CTL_EL0, or CNTV_CVAL_EL0 trap to EL2 ahead of trapping to guest EL1?

This rests on an ARM64 trap-priority detail that could not be confirmed
during review.  If hardware does route such an EL0 access to EL2,
pvm_access_vtimer() emulates it without checking vcpu_mode_priv(vcpu) or
CNTKCTL_EL1.EL0VTEN.

Unprivileged guest EL0 code could then read, reprogram, or disable the guest
kernel's virtual timer instead of taking an UNDEF at guest EL1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798440271.gi=
t.haseeb.ashraf@siemens.com?part=3D3
