Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999159;
	b=nja1ZWZbBnWf2Svf5XqC6dzC5u/ZupbrE/jl1eccXgl8O4fLtsfGUEkDDNef8JFI+qqX
	 FrYs9SPXCylN6BJPpzwct7baaCuxSB3dtUepKbMJ36Y/2Mro77103Mcddhi7kJ0WTuLsM
	 1Vk82YxfxI7r3Han+bcL/kTdDQWhaIxZHLFn2Zkh/4loyaMcnHG6tz15B52faX3O1GFMQ
	 Sm+asW3cXF55nhN61TYhnYl+xwrzMo+1Qxuhssev5mPNMkqQivMmnq/ojNlGisNzohX5e
	 03ogAdXo2CZSWMnJwDGHIcKnnlQIVEXaLu5KWcs47afg5O6iHcFzwmUlOeKbiiDB1RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nQZAoIaUb/RuPq4Xz+TWyhpZ2MCe18vm7cBQXaNZ5+4=;
	b=WyPlWnMjXrDPURZKBHN0j804dheY1iu3x/HL8tYLxvQdDwSeGfPEbIQKfNJ9ALd04MrT
	 4DFuH//unzEmBj6dnH6FnRuUPdu9hXxnffEHetbt2Qq4CA30/HVmUc08XPY1EQxIVn8Kp
	 1E6c5MQNMZR5kBUqDA+Iwl+oJZVSYyGjhrUItpkO8wZSt1+eXYbXunx4jbpLgN6UCXh28
	 tG28tfcUVbojbygQO/GIOJ9tfltEtmTxNB2hBa0aEYcvSq3m7BelcGADtmGLl3XpShutg
	 Q0Z+5/jpPqnoCSla/kVeMG5ZhtKlr8lMNR9/r6k5uS20bZG1shg58s2vX7EmwJsvHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+VGFS0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D28606A31A;
	Wed, 23 Dec 2026 04:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+VGFS0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E025B1F000D9;
	Wed, 23 Dec 2026 04:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999159;
	bh=nQZAoIaUb/RuPq4Xz+TWyhpZ2MCe18vm7cBQXaNZ5+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n+VGFS0Iu8C8FrBIN4cDbbX6c07npUl3xpG2NCQQbjo5gOIsP33eoNsHCYKZrgPkJ
	 NgMNvGI44CN/gULXmnShXMencbNP35UbEQN2DgMJBIPU8aXssrw4hma069vfz18jlN
	 kb4p0FQV2xEb+U+gL/uA1LtbCWaPqE6zkMXl1ChRGXbwUWnf0rjfT86Cpijxvcre/f
	 ubA6YKUfWPZYzU8Sx4gNefHsU3nSC0f9S7QkabnviUfLnM1eOjxrzVWZOm2lccoa60
	 zGpJq4RKzdl9X+BpCdxDYaLvBgGBVBe5bFW+xvu51riPLjkzwo13W0+/IWQAz/xkdo
	 1vMB5Wprx2KOA==
Message-ID: <sashiko-outbox-285454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 20/86] KVM: arm64: pvm: Emulate ERET
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-21-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-21-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:12:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pvm: unsanitized SPSR_EL1 bits in
  kvm_pvm_emulate_eret()
--

commit 368dce0aca1ada4753d1afbbc8589fbc699a3784
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate ERET

This patch emulates ERET for PVM guests by decoding it on UNKNOWN exits,
validating the target mode in SPSR_EL1, applying instruction TBI to ELR_EL1,
and reusing nested KVM's illegal exception return PSTATE handling.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exceptio=
n.c
> new file mode 100644
> index 0000000000000..17b7fc677dcfc
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/exception.c

[ ... ]

> +void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu)
> +{
> +	u64 spsr =3D ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
> +
> +	switch (pvm_eret_target(spsr)) {
> +	case PVM_ERET_LEGAL:
> +		break;
> +	case PVM_ERET_ILLEGAL:
> +		spsr =3D kvm_illegal_eret_pstate(vcpu, spsr);
> +		break;
> +	case PVM_ERET_EL1T:
> +		kvm_inject_undefined(vcpu);
> +		return;
> +	}
> +
> +	/* Let the CPU resolve PSTATE.IL and faults at the return PC. */
> +	*vcpu_pc(vcpu) =3D pvm_eret_pc(&vcpu->arch.ctxt);
> +	*vcpu_cpsr(vcpu) =3D spsr;
> +}

[Severity: Low]
Can guest-controlled reserved or extension bits in SPSR_EL1 reach hardware
SPSR_EL1 here and affect physical EL0 or host EL1 execution?

On PVM_ERET_LEGAL, kvm_pvm_emulate_eret() copies the guest's raw SPSR_EL1
(writable via MSR SPSR_EL1 in access_spsr()) into *vcpu_cpsr(vcpu).  On
entry, pvm_to_phys_pstate() only masks BTYPE, DAIF, and mode bits before
writing hardware SPSR_EL1, unlike valid_native_regs() in ptrace.c.

This rests on an architecture detail not confirmed from the kernel source:
on CPUs with FEAT_NMI (ALLINT), FEAT_EBEP (PM), FEAT_GCS (EXLOCK),
FEAT_PAuth_LR (PACM), or FEAT_UINJ (UINJ), or for RES0 bits, can setting
those bits in physical SPSR_EL1 take effect on an EL1-to-EL0t ERET?

If so, a PVM guest kernel could use MSR SPSR_EL1 and ERET to mask host
EL1 exceptions or alter physical PSTATE behavior across the guest-to-host
boundary.  Filtering pvm_to_phys_pstate() to an explicit allowlist of safe
EL0 bits (plus PSR_IL_BIT) would keep guest-controlled bits out of hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D20
