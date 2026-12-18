Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606787;
	b=clXmk06OSiclg/+W5AaNXaNCqx9arXs0TXwxrKHOF77lWsEFiSDqbF06f7WJBZya9FxG
	 UrcpWVHOa15CaD2Y08cu72ySSqZr7Ot0tjQ9CbdsQMEHQk95uKgRzTvnrOToKsI2Np+/f
	 XNzYMz+xExgOAfMdc0OZwONtJTkj6oU6GQ33Uyw26IMlR3w+V2Wsp0NIdtA3r9SvJjLq2
	 Lq7OupZEN1WxjwBn2hzHDYNwyE9T1vZGSda5HymHp5y93K6+O0On3AwUPoqhtZJu4xNeA
	 ZF/xhQXB7VR/sb8+L8roMTa9KMBrQCKpcw7KzRhrH7jnruno2LCxDjDk40/WFpollcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=twJeMnxVxYnvxb0sV3lhBBIc3Yf+DnEmIPjF7UNyK+Y=;
	b=qS3uO1fWuEJxlriEdMZ6AGw4lDvLHkl1m8JOGYMvxicVysCRZcqVHsJYUWuEA3uolnMK
	 zRFgSQKjidZbDP6z6TAAmv+bJMYWX3RdaEVJGYs9qhi478zkE3MQGc6df4x/doadU+lJl
	 PDzYoGHyogusVBHKohQR/EaFYePlT0lWStsJ8LfadP9p1DHa1hpSF8hj6Xt2aDOliTcVK
	 j/0w4oR7PYgoYvKGeq6xA9DlGBw+Ts9ZqcH+MypJlfqdLfjzU9bGVFN5Tnvxfmvo5NU6j
	 u+6su//xjTEg5r+YsKFy2K01KsVah5/hxqg0DMJyZhFtst79YGlT29UwuxGKdME1uIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mi/WdYsc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82F360A6F44;
	Fri, 18 Dec 2026 15:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mi/WdYsc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AF31F00AFB;
	Fri, 18 Dec 2026 15:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606787;
	bh=twJeMnxVxYnvxb0sV3lhBBIc3Yf+DnEmIPjF7UNyK+Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mi/WdYscE/cuWub9tx0HXSsy9kW1g7E7iJZeDBhA40cd/+F4K4flHMOlElHvMWeh6
	 PKMhEN09dJ/nqJ5M/+5ONlWcq8c5x6fT9HFAc32QNOuRspTXkTR+7DNz4uDArJe61E
	 UxqK59oKSvIwRgUFAp2JFKvJeMMPDXUqCT8nQhIBn0g75z2lQtcCiGsc3gJQK6Eukr
	 Ab2dZvv5CzLtD6dsBx/1BiY2HcOsif8aILiQnNSoTqlO5fYKNwtFXhBTDsgdljTXEg
	 iy9O11WqgtV73pY8/V1xJHs8oDRCzvqH90+GqLyrevqHwTflBQvpJOkGajlU7PCfe4
	 9nrDkGg64RL0w==
Message-ID: <sashiko-outbox-277995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/8] KVM: arm64: vgic-v4: Drop custom tracking of
 residency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261218145455.3631025-4-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-4-maz@kernel.org>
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
Date: Fri, 18 Dec 2026 15:13:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: KVM_REQ_RELOAD_GICv4 runs unpaired
  vgic_v4_put()/load() in L2
- [High] KVM: arm64: unpaired vgic_v4_put() on concurrent
  vgic_init()/vgic_its_create()
--

commit a84f331ae510676fd32aec59c9b57aaa626f8950
Author: Marc Zyngier <maz@kernel.org>

KVM: arm64: vgic-v4: Drop custom tracking of residency

This commit removes the resident flag from struct its_vpe and drops the
residency checks in vgic_v4_put() and vgic_v4_load().

> diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
> index c978aa614a65f..2ab516a10315d 100644
> --- a/arch/arm64/kvm/vgic/vgic-v4.c
> +++ b/arch/arm64/kvm/vgic/vgic-v4.c
> @@ -359,7 +359,7 @@ int vgic_v4_put(struct kvm_vcpu *vcpu)
>  {
>  	struct its_vpe *vpe =3D &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
> =20
> -	if (!vgic_supports_direct_irqs(vcpu->kvm) || !vpe->resident)
> +	if (!vgic_supports_direct_irqs(vcpu->kvm))
>  		return 0;
> =20
>  	return its_make_vpe_non_resident(vpe, vgic_v4_want_doorbell(vcpu));

[Severity: High]
Can removing the !vpe->resident guard cause vgic_v4_put() to deschedule a
vPE that was never made resident?

When a VM initializes its vGIC without an ITS, vgic_supports_direct_irqs()
is false.  Another thread can then create an ITS device while a vCPU is
already loaded, because vgic_its_create() only holds kvm->lock and
kvm->arch.config_lock without locking vCPUs:

CPU0                              CPU1
KVM_RUN
  vcpu_load() -> vgic_v4_load()
    !vgic_supports_direct_irqs()
    return 0
                                  KVM_CREATE_DEVICE(VGIC_ITS)
                                    vgic_its_create()
                                      vgic_v4_init()
                                      its_model =3D KVM_DEV_TYPE_ARM_VGIC_V3
  kvm_vcpu_wfi()
    vgic_v4_put()
      its_make_vpe_non_resident()  <-- unpaired deschedule

On GICv4.1, its_vpe_4_1_deschedule() then read-modify-writes the current
CPU's GICR_VPENDBASER against whatever stale VPEID was last resident there
(potentially belonging to another VM) and corrupts vpe->pending_last.

On GICv4.0, its_vpe_deschedule() clobbers vpe->idai and vpe->pending_last
from stale redistributor state.  Because its_model is published with a plain
store, weak ordering can also let CPU0 observe vpe->irq =3D=3D 0 and derefe=
rence
NULL from irq_to_desc(0) in its_make_vpe_non_resident() when db is true.

> @@ -370,7 +370,7 @@ int vgic_v4_load(struct kvm_vcpu *vcpu)
>  	struct its_vpe *vpe =3D &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
>  	int err;
> =20
> -	if (!vgic_supports_direct_irqs(vcpu->kvm) || vpe->resident)
> +	if (!vgic_supports_direct_irqs(vcpu->kvm))
>  		return 0;
> =20
>  	/*

[Severity: High]
Does dropping vpe->resident break nested virtualization when
KVM_REQ_RELOAD_GICv4 fires while a vCPU is running L2?

When L1 enters L2 via kvm_emulate_nested_eret(), vgic_v4_put() makes the L1
vPE non-resident.  While vgic_state_is_nested(vcpu) is true, vgic_v3_load()
and vgic_v3_put() take the nested paths and skip vgic_v4_load()/put().

If another vCPU toggles GICD_CTLR in vgic_mmio_write_v3_misc(), it
broadcasts KVM_REQ_RELOAD_GICv4 to all vCPUs.  On the L2 vCPU,
check_vcpu_requests() calls vgic_v4_put() and vgic_v4_load() directly
without checking vgic_state_is_nested(vcpu).

Without !vpe->resident, vgic_v4_put() now deschedules the already
non-resident L1 vPE: on GICv4.1, its_vpe_4_1_deschedule() read-modify-writes
the physical CPU's GICR_VPENDBASER against whatever stale VPEID was last
resident there and forces vpe->pending_last =3D true.

vgic_v4_load() then schedules the L1 vPE while still in L2, leaving
GICR_VPENDBASER.Valid set past vcpu_put() since vgic_v3_put() skips
vgic_v4_put() while nested.  On L2-to-L1 exit via kvm_inject_nested(),
vgic_v3_load() calls its_make_vpe_resident() again without a deschedule.

Should check_vcpu_requests() skip the GICv4 reload when
vgic_state_is_nested(vcpu) is true?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145455.3631=
025-1-maz@kernel.org?part=3D3
