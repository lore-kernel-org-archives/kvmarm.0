Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999396;
	b=fAD4FMl/ifRe4zTJl8tisIXgeVCNS2Ur3zLDpK5TJPkg8v8kmdQwmO7GF9bw7j22Ewya
	 4eGQhcp7cmYJYQ/S5mbzk0ZVMfgNygI0RmeDOMdRouTHCcHFb0EixRdeM7a+Pr8EKJTgw
	 HNa6adxAXzYzVakhCV3U1z+eShfnm1spN8GaZ9PjJrpGJocSEeyHv0GArxX+uscG59uqV
	 SQVNeIlixVfokY3/pHk0+/JFvJef3/2qyXo/g4Tt5xPe+49FgBXiiieNbJa8y9X6+AHxM
	 RvhO5U66SAkHdmF0FVJU2RFg35Sxuhr5YEBydq6csrnF0bSjj6G4uLE+URRLiEO709g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HUAmYO3mLgV3qhZjJn85Wjj3xoZV0uoVGSrC+8RyjqA=;
	b=1KWL+AP3Si/QuM+BEf67mIf4JY+7sdXotJ2gmlhjHD44y1haLNsvjLHaum4vvwFgxSrc
	 DS6rdzahu5hY98xVkEzxy/NxAWuxxFkOmESwjnxckdFQdG/1uYHzgwMQu6dvDftNfKzA+
	 1/ocU1fvDkX+OMm8GOt0Z38QDbs16zhhs4F0ybcuJqYsRgvkh09TZIwOYYQhH+UrBHv9y
	 AiLfkcCgTPDiDrLou754UpnkK/dWXJrakqBbT7GRblXoQaQaSsOmwXWGVCXGscNpz2CdX
	 o4qTrlbutJ7n7/QpSSENUnX3lYBCQXTkTq4AR+wdUhLENo8aeq6lVZ2s1lVwN3+XSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUVCLoB9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DC7606A31A;
	Wed, 23 Dec 2026 04:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUVCLoB9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A07B1F000D9;
	Wed, 23 Dec 2026 04:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999396;
	bh=HUAmYO3mLgV3qhZjJn85Wjj3xoZV0uoVGSrC+8RyjqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WUVCLoB9z/J7ecDwGN4dk9M8OePXEjcLhWfoEX7ADG55JB1iNdMYGXlgxIY82pvIL
	 rFflGosa9n7kyVmX2elBdJiCrxGqRH9i18vEpT6nMpatmcq8R2fOlv//hD1Oil9qqz
	 LuttfF21vemKwivDL8hkPJL3IITwDbvzFyWDP+L6Nzelx/iZ9xZL+VbSZQM1CSrNxN
	 vkv91e7bIxylD8ic82lcfcceCELY6iw7eXwY0WtLrltueVRYgqjGz6fWsZojdyit1s
	 MDvNKMVN6uFzAMx5L7G/dbbj87YOpDgonXRlExhEZSOufxc0VVVDnzopMPQhz045jM
	 iz+Nomx48AUyQ==
Message-ID: <sashiko-outbox-285463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 37/86] KVM: arm64: pvm: Emulate ISR_EL1 accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-38-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-38-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:16:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: pvm_vgic_peek_iar1() scans full ap_list_head
  without early exit
--

commit 8f6c1dc4920ec9647dc3ef23648fe2cebb8ad6b9
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate ISR_EL1 accesses

This commit adds a PVM access handler for ISR_EL1 that reports pending
SErrors from HCR_EL2.VSE and pending IRQs from
kvm_vgic_vcpu_pending_irq().

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 605a8373cbb7c..90e99ccbd97a5 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -3238,6 +3238,25 @@ static bool access_spsr(struct kvm_vcpu *vcpu,
>  	return true;
>  }
> =20
> +static bool pvm_access_isr(struct kvm_vcpu *vcpu,
> +			   struct sys_reg_params *p,
> +			   const struct sys_reg_desc *r)
> +{
> +	u64 isr =3D 0;
> +
> +	if (p->is_write)
> +		return write_to_read_only(vcpu, p, r);
> +
> +	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE)
> +		isr |=3D ISR_EL1_A;
> +
> +	if (kvm_vgic_vcpu_pending_irq(vcpu))
> +		isr |=3D ISR_EL1_I;

[Severity: Medium]
Can kvm_pvm_vgic_vcpu_pending_irq() stop at the first deliverable IRQ
instead of scanning the entire ap_list_head?

pvm_access_isr() calls kvm_vgic_vcpu_pending_irq() ->
kvm_pvm_vgic_vcpu_pending_irq(), which discards the INTID from
pvm_vgic_peek_iar1() and only tests against ICC_IAR1_EL1_SPURIOUS.
pvm_vgic_peek_iar1() still runs the full scan in pvm_vgic_pick_irq():

arch/arm64/kvm/pvm/vgic.c:pvm_vgic_pick_irq() {
    ...
	list_for_each_entry(irq, &vgic_cpu->ap_list_head, ap_list) {
		raw_spin_lock(&irq->irq_lock);
		if (pvm_vgic_irq_deliverable(vcpu, irq, vmcr,
					     running_priority) &&
		    (irq->priority < best_priority ||
		     (irq->priority =3D=3D best_priority && irq->intid < best_intid))) {
			best =3D irq;
    ...
}

With multiple interrupts queued on a vCPU (or vmcr.grpen1 clear), this
holds ap_list_lock with IRQs disabled and acquires irq->irq_lock on
every entry, extending IRQ-off latency and lock contention against
remote interrupt injectors.

Since pvm_vgic_peek_iar1() has no other callers, it could check
!vmcr.grpen1 up front and break on the first deliverable IRQ, matching
the non-PVM path in kvm_vgic_vcpu_pending_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D37
