Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998929;
	b=uziOe39o6GzeG1cMrwY6neQbNAjM9C4x7aOD1m3IA6A6BRhAwYWmR4il6dSkJiEbVBDh
	 tjl0TXi86fN1uC76G8JEaeLnGu5ebYhHbvt4166qMP/nTMaMF9c+I56HpCu+AO2Dd4odO
	 MJ+C1oX6gnzumlL3m2gPclosyhCKxvpz8BYVDSxx4lIO89RF7jsLSOtRPvnB8fGqALhlX
	 umLMHg2u98p8Z/73ZKIcuCgwq6DGlL0Hs/IbV7UoFJWNsD2Vahf9IzwS4Mc8NL94QlGbJ
	 QeAAPscdUD/P/JchOp4VALS0d2u8eZ+ra41vcCGs2o+iUbVvTPMaiRpGGiSfwjvTX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z8yTHR6TNzMGtsD87SxGWarJdHF9bpzGYnrIe8JbdEQ=;
	b=ygPGdfqo2e8DNfO7qYoCClxHbz6w0rRw2vcbwjGWd+2QyJgJZ1HJ6ac8zXXrl4sOeUjk
	 WieETqauZZaBP5PYXEigTdjKTMFSwQ7T61/GlaDN88lNnaSE/4w92BwsGuTIPAg3NDsaE
	 m1cbBjst7DG5/BH7RWHDbsQ9ur+6p09jgWDvCwBJjGMP4yPbeImitEmEmeChqabL8GkKO
	 Kw0Aad/vDbSFTVS9XhlyvMWzM9gXV0FPK3eTKtrpMsCYChV8gA9Wr7ztbb7D2n1xHo6P9
	 duW/eFsCoVLC/TT9Ui3yzcoeL2EebEw0ATwB/D/JN46dlyotwHr/ykmnh2sOe9pJPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5Kc7aOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BBB606A31A;
	Wed, 23 Dec 2026 04:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5Kc7aOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C517D1F000DA;
	Wed, 23 Dec 2026 04:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998929;
	bh=Z8yTHR6TNzMGtsD87SxGWarJdHF9bpzGYnrIe8JbdEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y5Kc7aOP9H2x4cP+0RTFTKrEQMPnjDhWBUHz48+8HOfj9YX6MaX7yPuoI5+b8EqoG
	 L/IN5xa/ZHb+eg7ZKPGczc8y3Nk31vhHNOpGPQJPE6uT4cf8ksVVMo0Lq18QKroeEN
	 aBteHgVlDEvukelQr4Y5GF8WOL47LLRGK/XU5chMVQzWR9/ekI/Uv65mlAQK1pOFeo
	 DwBNEs+a/Tc/DdnxpvyCllahf91xQx+d7DBbt7Bwg+uQlqMPWI7vcJCRtxxvmHofHU
	 g/Vt3IshVTmmYZJByDt2J3AnSneANjhpqBlXBnE8OxpDc8JD38Sv93YetCJWQbU41Y
	 ijd8gHqkfSaDg==
Message-ID: <sashiko-outbox-285449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 21/86] KVM: arm64: pvm: Deliver pending virtual
 SErrors at guest entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-22-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-22-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:08:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: unmarked load of vcpu_hcr() in
  kvm_arch_vcpu_ioctl_run()
- [Low] KVM: arm64: pvm: question on PSTATE.A masking EL1 SError at EL0
--

commit 67ae9608efa71be5c217c52d982925aece1b448a
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Deliver pending virtual SErrors at guest entry

This commit extracts the software SError injection helper shared with
nested KVM and uses it in kvm_pvm_inject_serror() to deliver pending
HCR_EL2.VSE exceptions on PVM guest entry once PSTATE.A is clear.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 26195955048de..1824bd4571f70 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c

[ ... ]

> @@ -1498,6 +1499,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
>  		}
> =20
>  		/* From here onwards, we are commited to entering the guest */
> +		if (is_pvm_mode() && unlikely(*vcpu_hcr(vcpu) & HCR_EL2_VSE))
> +			kvm_pvm_inject_serror(vcpu);
> +
>  		kvm_vgic_flush_hwstate(vcpu);
> =20
>  		kvm_pmu_update_vcpu_events(vcpu);

[Severity: Low]
Can this plain load of *vcpu_hcr(vcpu) trigger a KCSAN data race with
vcpu_interrupt_line()?

When a guest has no in-kernel irqchip, KVM_IRQ_LINE can run concurrently
with KVM_RUN without holding vcpu->mutex and update HCR_EL2_VI or
HCR_EL2_VF on vcpu_hcr(vcpu) via test_and_set_bit() or
test_and_clear_bit().

kvm_pvm_inject_serror() already uses clear_bit() on vcpu_hcr(vcpu); using
test_bit(__ffs(HCR_EL2_VSE), vcpu_hcr(vcpu)) or READ_ONCE(*vcpu_hcr(vcpu))
here would avoid the unmarked read.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exceptio=
n.c
> index 17b7fc677dcfc..08c90ff126de5 100644
> --- a/arch/arm64/kvm/pvm/exception.c
> +++ b/arch/arm64/kvm/pvm/exception.c

[ ... ]

> @@ -29,3 +30,15 @@ void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu)
>  	*vcpu_pc(vcpu) =3D pvm_eret_pc(&vcpu->arch.ctxt);
>  	*vcpu_cpsr(vcpu) =3D spsr;
>  }
> +
> +/* PVM has no hardware to deliver a pending HCR_EL2.VSE on entry. */
> +void kvm_pvm_inject_serror(struct kvm_vcpu *vcpu)
> +{
> +	/* Retire the previous instruction or take its synchronous exception. */
> +	__kvm_adjust_pc(vcpu);
> +	if (*vcpu_cpsr(vcpu) & PSR_A_BIT)
> +		return;
> +
> +	kvm_inject_serror_sw(vcpu, vcpu_get_vsesr(vcpu));
> +	clear_bit(__ffs(HCR_EL2_VSE), vcpu_hcr(vcpu));
> +}

[Severity: Low]
This rests on an AArch64 architectural detail that could not be confirmed
from the kernel source: when executing at EL0, is a virtual SError
targeted at EL1 unmasked regardless of PSTATE.A, or does PSTATE.A mask it?

kvm_pvm_emulate_eret() copies SPSR_EL1 directly into *vcpu_cpsr(vcpu)
when returning to PSR_MODE_EL0t without clearing PSR_A_BIT, and
kvm_pvm_inject_serror() checks PSR_A_BIT unconditionally without checking
vcpu_mode_priv(vcpu).

If EL1-targeted virtual SErrors are unmasked at EL0 regardless of
PSTATE.A, kvm_pvm_inject_serror() will return early and leave HCR_EL2.VSE
pending instead of delivering the SError while the guest runs at EL0t with
PSTATE.A set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D21
