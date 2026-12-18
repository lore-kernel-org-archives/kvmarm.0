Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620238;
	b=g8aQ6YGHjpBMPA0ZRILOJ7JTopAOplOEGsb6PbiXoGs5uIre7l1s1XYm2wzM6+HVTTRm
	 brASCNCV9fRK7VNM4XREM2Pb+EowXjkntosdyrmHbBs7f9uB8xD2ny02/ZPAFrJ57QBvP
	 F7H5yxDPym1NU7Hs7uDl2sq69xuI8tkTs+8Lb/Y/4pEcnE+mG5N8Mte1UDnrL0u31GpIo
	 5Q0NK5+aw1iA1WWW758bvmikrWEVC7jsOBWAPEsa8j9tG6+Yc450+o3N6rZn9JwW1+24M
	 PuvvRMStu+b7DZnKnEVQ//aLQEVPJOuXN7rIKRrbMJQqJDFiIX295Bgo1vxi9Hakclg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620238;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oHioseTxGichMvvlnUphDumrJg5pbpT9mYROp39KkH0=;
	b=nqQh+9Kw8sTQroaHcfF6gXx0+OzDn3wIyTMxZdSnqs0wZ2Dd3wv7OFhA6Q3acLPh5JD9
	 xxGTLyg4KnexQ/+WedAJVTjZ1Cvf8j8/T+OCfiFcWHXw2mRBoOJ6xL6X9eBJaYCV+T7qr
	 rgk+n98lJ3akLxnz0TbEkbUoU+y7TO7ikdv+Y8pNUUJ95g35hnGbzx9NzNYY2W+5iSk0g
	 uXqr/LXSf4acXO4xgBEvO2zqTzkr5Cqq13bPopngG+dDdIRvvN2aHuF9vlQK4hHW8UPb5
	 aAElyEtQ5m84P1UIXJEk32aNn4M7GMOT8PD40Ep5kwu58n2aWPC/u7Y4O3XYeQk+k+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ri/pQ2TY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BECA606A338;
	Fri, 18 Dec 2026 18:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ri/pQ2TY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B469D1F000DB;
	Fri, 18 Dec 2026 18:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620237;
	bh=oHioseTxGichMvvlnUphDumrJg5pbpT9mYROp39KkH0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ri/pQ2TYGeB9A56bvt1a7Xb8K5tYW4Y3rv1FihakQwmrX6TWJDKyumnczWGUiSqKl
	 Y7/jHxgg3pjDvNJvhnPOVvNEn84kDNLRMdMOTaRRZtSkxJN3xFq9V1KyscIWvnnC33
	 8J9/CGqr2/B6SU7UUt6VGpLThMErW5mobfeTkVUpJs7MJG3J0Xq/0r+RX8Nzyd4+P/
	 0wWJvqh4QhzluGj+a32PMx0YNBFejam6xrT8QuCbwnmKFwL7/9PHx2K1iVM9VI6cci
	 9bVptYLzH7XLZ5rdjl52PmezTuNZMOmEII/8gxvKZarwMDr1UM33lnkha1haUjWgAe
	 Lu7ivD0l1tvTg==
Date: Fri, 18 Dec 2026 10:57:16 -0800
From: Oliver Upton <oupton@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org
Subject: Re: [PATCH 3/8] KVM: arm64: vgic-v4: Drop custom tracking of
 residency
Message-ID: <ayWCDPihWy2Tme8U@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-4-maz@kernel.org>
 <sashiko-outbox-277995@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-277995@kernel.org>

On Fri, Dec 18, 2026 at 03:13:07PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] KVM: arm64: KVM_REQ_RELOAD_GICv4 runs unpaired
>   vgic_v4_put()/load() in L2
> - [High] KVM: arm64: unpaired vgic_v4_put() on concurrent
>   vgic_init()/vgic_its_create()
> --
> 
> commit a84f331ae510676fd32aec59c9b57aaa626f8950
> Author: Marc Zyngier <maz@kernel.org>
> 
> KVM: arm64: vgic-v4: Drop custom tracking of residency
> 
> This commit removes the resident flag from struct its_vpe and drops the
> residency checks in vgic_v4_put() and vgic_v4_load().
> 
> > diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
> > index c978aa614a65f..2ab516a10315d 100644
> > --- a/arch/arm64/kvm/vgic/vgic-v4.c
> > +++ b/arch/arm64/kvm/vgic/vgic-v4.c
> > @@ -359,7 +359,7 @@ int vgic_v4_put(struct kvm_vcpu *vcpu)
> >  {
> >  	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
> >  
> > -	if (!vgic_supports_direct_irqs(vcpu->kvm) || !vpe->resident)
> > +	if (!vgic_supports_direct_irqs(vcpu->kvm))
> >  		return 0;
> >  
> >  	return its_make_vpe_non_resident(vpe, vgic_v4_want_doorbell(vcpu));
> 
> [Severity: High]
> Can removing the !vpe->resident guard cause vgic_v4_put() to deschedule a
> vPE that was never made resident?
> 
> When a VM initializes its vGIC without an ITS, vgic_supports_direct_irqs()
> is false.  Another thread can then create an ITS device while a vCPU is
> already loaded, because vgic_its_create() only holds kvm->lock and
> kvm->arch.config_lock without locking vCPUs:
> 
> CPU0                              CPU1
> KVM_RUN
>   vcpu_load() -> vgic_v4_load()
>     !vgic_supports_direct_irqs()
>     return 0
>                                   KVM_CREATE_DEVICE(VGIC_ITS)
>                                     vgic_its_create()
>                                       vgic_v4_init()
>                                       its_model = KVM_DEV_TYPE_ARM_VGIC_V3
>   kvm_vcpu_wfi()
>     vgic_v4_put()
>       its_make_vpe_non_resident()  <-- unpaired deschedule

Grr...

The right fix here seems to be preventing the creation of an ITS after
KVM_RUN. We already enforce this on VGIC creation for obvious reasons.

> > @@ -370,7 +370,7 @@ int vgic_v4_load(struct kvm_vcpu *vcpu)
> >  	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
> >  	int err;
> >  
> > -	if (!vgic_supports_direct_irqs(vcpu->kvm) || vpe->resident)
> > +	if (!vgic_supports_direct_irqs(vcpu->kvm))
> >  		return 0;
> >  
> >  	/*
> 
> [Severity: High]
> Does dropping vpe->resident break nested virtualization when
> KVM_REQ_RELOAD_GICv4 fires while a vCPU is running L2?
> 
> When L1 enters L2 via kvm_emulate_nested_eret(), vgic_v4_put() makes the L1
> vPE non-resident.  While vgic_state_is_nested(vcpu) is true, vgic_v3_load()
> and vgic_v3_put() take the nested paths and skip vgic_v4_load()/put().
> 
> If another vCPU toggles GICD_CTLR in vgic_mmio_write_v3_misc(), it
> broadcasts KVM_REQ_RELOAD_GICv4 to all vCPUs.  On the L2 vCPU,
> check_vcpu_requests() calls vgic_v4_put() and vgic_v4_load() directly
> without checking vgic_state_is_nested(vcpu).
> 
> Without !vpe->resident, vgic_v4_put() now deschedules the already
> non-resident L1 vPE: on GICv4.1, its_vpe_4_1_deschedule() read-modify-writes
> the physical CPU's GICR_VPENDBASER against whatever stale VPEID was last
> resident there and forces vpe->pending_last = true.
> 
> vgic_v4_load() then schedules the L1 vPE while still in L2, leaving
> GICR_VPENDBASER.Valid set past vcpu_put() since vgic_v3_put() skips
> vgic_v4_put() while nested.  On L2-to-L1 exit via kvm_inject_nested(),
> vgic_v3_load() calls its_make_vpe_resident() again without a deschedule.
> 
> Should check_vcpu_requests() skip the GICv4 reload when
> vgic_state_is_nested(vcpu) is true?

I'm pretty sure this is a pre-existing issue and one worth addressing.
IOW, the residency tracking does not prevent an L2 vCPU from running
with the L1 vPE made resident.

Really we should just refuse to do vgic_v4_load() when the VGIC is in
nested state.

Thanks,
Oliver
