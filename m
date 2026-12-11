Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952893;
	b=gNn/CEWOZA9Uea3zejvbU2a98TwkDa58auOp6EsGbpy3Xwfk1H0vQE7p3H+iLSBH4ZoQ
	 owsOZBV3h6z7KzOi9gk7pyXYTidCoH0I/Cy9fLOFDVbFMHd3YhHUJVueU48DkqYiFt3zV
	 QAGL6UImuXwcRZ0v1PPLQWJSn/lFz/hhqH7gCfLIpabpTG21bepqMqJf7bs02bCJKwpuj
	 S4DUiK/09JsuIv+uGNHtHQiGcKCtSIRi18RAYG3hs2R17mDMeihqtx0Ijc8y1Em8Jt4wQ
	 k+B1gfrg2xnN8BYUVxWUIWHyUmD9FQF+XzG/jsab/RUJ6hOHPulIXbpu3tiqt6hCRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952893;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=j8srhYi1ZOdH9BhSqHu0vOu1uUrsKQgFPcW3qgnxd1U=;
	b=PLj2ezPgd6ogNIAGO0JSKZ5dHvwG+ybbyFfjT03UM8QpL7xa7MpxNm6nlUplWDfV0s/h
	 9I353CF0etYLSdPezGBDzSKrdTue5gNOVcuIJxTNjA5aM4hlLIw8AQTba0M8yTpdp/Sso
	 Ay3ezFBRHCz9XZ6y3U44pMhS1qCPqByp7FC2k3/OfBbYe8LwXgMOMu2WVF/yIpyvLj5Hu
	 TGPT5JV16MLwUm7dZnvGF2x2Bhvjgs/+bYGBYbMiGLC+++dUTEg0kBesyZt6Qm/n/ifOw
	 00cCT8JpSLGAs/oxLl+c4KXPpQesh5A9VkXc+bGfqqUPoKP1tMGTwedlQmr9/neyWYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b="b5/IU6BW";
	arc=none smtp.remote-ip=139.138.61.253
Received: from esa8.hc1455-7.c3s2.iphmx.com (esa8.hc1455-7.c3s2.iphmx.com [139.138.61.253])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB26A606A31D;
	Fri, 11 Dec 2026 01:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB26A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=b5/IU6BW
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796952902; x=1828488902;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gVISFk9mZlFRcfrHVpjmk2OkBo+INTWSNpTHAWM7arU=;
  b=b5/IU6BWRrAY6MsncGiLp3nnJAM5LTjpW6Zs7Hue+OUzJWDsEyX0Bfrs
   9XHOSzoIqFxYc6j3nuVaFJzB7qwOmtVlDfSFelLxuTpayr4OzUfRbLHsR
   JQe5K6Y77Qz9iErSQivZRuQl0JccO511nB/0cyiLjLErzyzUVOHMNdlwN
   bbE5N1wsK4G6meAxyyCDMZz+lkarMto2+0l2Bv+QTOQIU545Lj19XAxiY
   5ngKHL3XQyKLlc2d1hkbzDF9yKRBVHF3Z/ZXtFW0RReJrVCymbJS6pDoQ
   Uy5mAwn1Eg1aFEsOVQe6QGSfd5BKnnz9DV92SxkvOot2z4M8wfwWqLD5s
   A==;
X-CSE-ConnectionGUID: 73Droh/OTmW7AigFCqSKYA==
X-CSE-MsgGUID: fwtONxbETdKX85F3i6jiRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="252981692"
X-IronPort-AV: E=Sophos;i="6.29,91,1794841200"; 
   d="scan'208";a="252981692"
Received: from gmgwnl01.global.fujitsu.com (HELO mgmgwnl01.global.fujitsu.com) ([52.143.17.124])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:35:00 +0900
Received: from az2nlsmgm2.o.css.fujitsu.com (unknown [10.150.26.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mgmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 5CC861728D;
	Fri, 11 Dec 2026 01:34:51 +0000 (UTC)
Received: from az2uksmom2.o.css.fujitsu.com (unknown [10.151.22.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 130DE1C00963;
	Fri, 11 Dec 2026 01:34:51 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom2.o.css.fujitsu.com (Postfix) with SMTP id 0A09314076A3;
	Fri, 11 Dec 2026 01:34:47 +0000 (UTC)
Date: Fri, 11 Dec 2026 10:34:44 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Steven Price <steven.price@arm.com>, sashiko-reviews@lists.linux.dev, 
	kvm@vger.kernel.org, kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>

On 12/10 15:34, Suzuki K Poulose wrote:
> On 10/12/2026 13:28, Kohei Enju wrote:
> > On 12/10 11:39, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 3 potential
> > > issues to consider:
> > > - [High] KVM: arm64: realm_map_protected() undelegates granules it did
> > >    not delegate
> > 
> > Hi Steve,
> > 
> > I tested this series on our hardware and believe this issue reported by
> > sashiko is valid.
> > 
> > Please see the details below.
> > 
> > > [ ... ]
> > > > +err_undelegate:
> > > > +	/*
> > > > +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
> > > > +	 * A range which cannot be undelegated remains owned by the RMM.
> > > > +	 */
> > > > +	phys_top = phys + ipa_top - ipa;
> > > > +	if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> > > > +		/* Progress is unknown, so pin the whole range. */
> > > > +		for (; phys < phys_top; phys += PAGE_SIZE)
> > > > +			get_page(phys_to_page(phys));
> > > > +	}
> > > > +	return ret < 0 ? ret : -ENXIO;
> > > > +}
> > > 
> > > [Severity: High]
> > > Can err_undelegate try to undelegate a live granule that this call did not
> > > delegate, firing a guest-drivable WARN_ON and leaking a folio reference?
> > 
> > [Linux/KVM]
> >    [  563.866697] ------------[ cut here ]------------
> >    [  563.866726] WARNING: arch/arm64/kvm/rmi.c:838 at realm_map_ipa+0x464/0x598, CPU#49: CPU 35/KVM/5009
> >    [...]
> >    [  563.866965] pstate: 61402009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
> >    [  563.866970] pc : realm_map_ipa+0x464/0x598
> >    [  563.866975] lr : realm_map_ipa+0x1dc/0x598
> >    [  563.866979] sp : ffff8000f4ddb550
> >    [  563.866982] x29: ffff8000f4ddb590 x28: fffffffffffffff5 x27: 0000086057fd8000
> >    [  563.866989] x26: ffff082f95330ec8 x25: 0000000000000000 x24: ffff082f95330000
> >    [  563.866995] x23: 0000000000000000 x22: 0000000107204000 x21: ffff8000f4ddb5f8
> >    [  563.867001] x20: 0000086057fd9000 x19: 0000000107205000 x18: ffff8000a4b69060
> >    [  563.867007] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
> >    [  563.867012] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
> >    [  563.867018] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
> >    [  563.867024] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
> >    [  563.867029] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
> >    [  563.867035] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000001
> >    [  563.867042] Call trace:
> >    [  563.867046]  realm_map_ipa+0x464/0x598 (P)
> >    [  563.867052]  realm_mem_abort+0x284/0x3e0
> >    [  563.867080]  kvm_handle_guest_abort+0x484/0x708
> >    [  563.867085]  handle_exit+0xb8/0x208
> >    [  563.867095]  kvm_arch_vcpu_ioctl_run+0x274/0xcc8
> >    [  563.867100]  kvm_vcpu_ioctl+0x304/0x9d8
> >    [  563.867128]  __arm64_sys_ioctl+0xd4/0x168
> >    [  563.867146]  invoke_syscall+0xa8/0x130
> >    [  563.867160]  el0_svc_common.constprop.0+0x4c/0x140
> >    [  563.867164]  do_el0_svc+0x28/0x58
> >    [  563.867168]  el0_svc+0x48/0x310
> >    [  563.867186]  el0t_64_sync_handler+0xc0/0x108
> >    [  563.867191]  el0t_64_sync+0x1b8/0x1c0
> >    [  563.867199] ---[ end trace 0000000000000000 ]---
> > 
> > [RMM]
> >    SMC_RMI_GRANULE_RANGE_DELEGATE    86057fd8000 86057fd9000 > RMI_ERROR_INPUT
> >    SMC_RMI_GRANULE_RANGE_UNDELEGATE  86057fd8000 86057fd9000 > RMI_ERROR_INPUT
> 
> No, this is an RMM bug. RMI_GRANULE_RANGE_DELEGATE is supposed to skip
> granules in the UNDELEGATED state. See Failure condition `state`, which
> says:
> 
> "While processing the target range, the RMM encountered a Granule whose
> state is neither GRAN_DELEGATED nor GRAN_UNDELEGATED."

I'm not sure why we would expect the granule state to be in the
GRAN_UNDELEGATED (or GRAN_DELEGATED) here.

If another vCPU has already completed RMI_RTT_DATA_MAP for the same IPA
using the same PA, wouldn't the granule be in GRAN_DATA state, in which
case RMI_ERROR_INPUT from RMI_GRANULE_RANGE_DELEGATE is expected?

> 
> The interesting question is, did RMI_RTT_DATA_MAP also fail ? 

I didn't see RMI_RTT_DATA_MAP return an error for that IPA range.

However, realm_map_protected() explicitly handles RMI_SUCCESS with
out_top == ipa by setting ret = -EAGAIN and jumping to err_undelegate.
So reaching err_undelegate doesn't necessarily mean RMI_RTT_DATA_MAP
returned an error. The log doesn't show out_top, so I can't confirm
whether that was the path taken.

Please let me know if I'm missing something.

Thanks,
Kohei

> If so, that is again an RMM bug. i.e., RMM must skip if the RTTE entry
> matches the oaddr the command is requesting (a race with multiple
> vcpus faulting on the same address)
> 
> (walk.rtte.state == RTTE_DATA
> && walk.rtte.addr != oaddr_first)
> 
> Otherwise, we hae a serious problem with the KVM RMM driver, trying to
> map two different PAs to the same IPA.
> 
> Suzuki
> 
> 
> > 
> > These logs appear to confirm the issue reported by sashiko.
> > 
> > How about limiting the undelegation range to [phys, delegated_phys) in
> > err_undelegate, as shown in the following diff?
> > 
> > Thanks,
> > Kohei
> > 
> > -----8<-----
> > diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> > index 8987f5058b55..2750ee38b32e 100644
> > --- a/arch/arm64/kvm/rmi.c
> > +++ b/arch/arm64/kvm/rmi.c
> > @@ -748,7 +748,6 @@ static int realm_map_protected(struct kvm *kvm,
> >          phys_addr_t phys = __pfn_to_phys(pfn);
> >          phys_addr_t rd = realm->rd_phys;
> >          phys_addr_t delegated_phys;
> > -       phys_addr_t phys_top;
> >          unsigned long ipa_top;
> >          unsigned int retries = 0;
> >          long ret = 0;
> > @@ -830,14 +829,10 @@ static int realm_map_protected(struct kvm *kvm,
> >          return 0;
> > 
> >   err_undelegate:
> > -       /*
> > -        * Keep completed mappings: unmapping them would destroy their RIPAS.
> > -        * A range which cannot be undelegated remains owned by the RMM.
> > -        */
> > -       phys_top = phys + ipa_top - ipa;
> > -       if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> > +       /* Only undelegate granules covered by this call's delegation progress. */
> > +       if (WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
> >                  /* Progress is unknown, so pin the whole range. */
> > -               for (; phys < phys_top; phys += PAGE_SIZE)
> > +               for (; phys < delegated_phys; phys += PAGE_SIZE)
> >                          get_page(phys_to_page(phys));
> >          }
> >          return ret < 0 ? ret : -ENXIO;
> > 
> > > 
> > > In realm_gmem_abort(), two vCPUs faulting on the same unmapped private IPA
> > > read the same mmu_invalidate_seq and serialize on kvm_fault_lock()
> > > (write_lock(&kvm->mmu_lock), which leaves IRQs enabled):
> > > 
> > > CPU0                              CPU1
> > > realm_gmem_abort()                realm_gmem_abort()
> > >    read mmu_invalidate_seq           read mmu_invalidate_seq
> > >    kvm_gmem_get_pfn(..., &pfn)       kvm_gmem_get_pfn(..., &pfn)
> > >    kvm_fault_lock(kvm)
> > >      realm_map_protected()
> > >        rmi_delegate_range()
> > >        rmi_rtt_data_map()
> > >    kvm_fault_unlock(kvm)
> > >                                    kvm_fault_lock(kvm)
> > >                                      realm_map_protected()
> > >                                        rmi_delegate_range() fails
> > >                                        rmi_rtt_data_map() -> out_top == ipa
> > >                                        err_undelegate:
> > >                                          rmi_undelegate_range() <-- WARN_ON
> > >                                          get_page()             <-- leak
> > > 
> > > Because CPU0's mapping does not increment mmu_invalidate_seq, CPU1 enters
> > > realm_map_protected() for the already-mapped page and hits
> > > delegated_phys == phys.  If an IRQ stops RMM before the first entry
> > > (out_top == ipa), err_undelegate calls rmi_undelegate_range() on CPU0's live
> > > granule.  That fails, triggers WARN_ON, and pins the page with get_page()
> > > with no matching put_page(), leaking the page permanently and causing
> > > __folio_has_outstanding_references() to fail later shared-to-private
> > > conversions with -EAGAIN.
> > > 
> > > In the recovery case noted in the comment (a granule left delegated after an
> > > earlier err_undelegate failure), that earlier failure already pinned the
> > > page, so a later retry either leaks that pin on success or pins it a second
> > > time on failure.
> > > 
> > > Tracking the range actually delegated by this call (or skipping
> > > err_undelegate when delegated_phys == phys) avoids undelegating or pinning
> > > granules that this invocation did not delegate.
> 
