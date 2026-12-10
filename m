Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909332;
	b=DzA354NKdB3qEV5sdEGZ9UV+4TzH1GqXlDcPq4Q575iGYi8/73Qc1Lxfr2oQl8s8SrIE
	 3qCC2WlfiXUFjM0QLnfxpvS3D5hBIeJxS8BU5bg1E1mXHraO5NH6DpuIQOBrww0pYHz+9
	 cbHg/aRa88CI3hNW808cTp0W+CXGfdiWkHwqoIt3280ue5LQN9DWjbbtdyaZXrVWP1Izt
	 7ym4wsNhLPpWagpe2tTTlwJxTxR4a/3KSX+h/wrd4z9NnElOu+t49VPfDleSEoE3NQtge
	 tj/pjiEZ1e7GB3jSD2Z9LLuysxr7M23gmCgmPCSZgHVJG1jm7wXNpo8s6/e+45BfHLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909332;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LAXeG5mu0z6AacpGKA4CIPQnFWPMeFeY6M1XGfwDjqY=;
	b=weieF30ku89kCZv3m05sZ5w81cikMDDvNIlanEC/MwgoGevpvHJo965SocvL8PrAYG+l
	 qG251r2fX53+HV22s2u7opA+UH/0LRPzzcGrfzmMiT/x+egVXwQIKBWk7q08cFertoWHV
	 WGQgCfHuGVSL0DSq3qVSZjPkDzukPEwAsRL6uWES6FMePjPGvahS/Brs1H+qL3IpLP7pW
	 9yL4Zm+bdLZ1oGUUZdCvr9rS5OObD9qjLCVL8PTzgL/MWSpZu4OdYef9m54DESjVPwQVF
	 2cjNFFMPjR9THVorGJVFn8BJv26GxO5D3Iy7jaKSeSCzio036mvlWmRUQJMZhuUef2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=fulSkOXa;
	arc=none smtp.remote-ip=207.54.90.47
Received: from esa1.hc1455-7.c3s2.iphmx.com (esa1.hc1455-7.c3s2.iphmx.com [207.54.90.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64797606A31D;
	Thu, 10 Dec 2026 13:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64797606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=fulSkOXa
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796909331; x=1828445331;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CCE8iZioSw9sFqcAG5YcHvX5KSWRizzRb+NeNOspbJ0=;
  b=fulSkOXa9vZM0bMTqTr63CqSWx3xd2vsu1r9mlWvrJhh8cftBi+vgGNm
   BUQcmw1+qqRRJRIXuC2j8OFM9JxGJFVAXWzhi3vgF25aYyseKOQi100Qe
   Fm7IkmGwvRVvnTqPxwL1O+WvW4z6Z97iHiXiVSZSTbmBomDrhr/xay1AD
   Ex1EG1OJ1Py8S6gmFNA1HOoOK4PVRvbWg6pbEvsuTMzJGy0MPyRESlEpI
   gJvWqwwbFS8/CXsTEFEIr2uMYBrUZRCw9lCAv9GsEbHnwzGI2fdOwqHY+
   eyPsbmvq8fh5Y0wNm3P06la9WDTedaNbHePM5RcLPENkhG32rBUhQI69j
   Q==;
X-CSE-ConnectionGUID: KNMJ3r3SRhii6Exl1wNkTg==
X-CSE-MsgGUID: pt0W7YBjQHqZkFYz9+30ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="264963375"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="264963375"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa1.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:28:44 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 2665C1C000F5;
	Thu, 10 Dec 2026 13:28:44 +0000 (UTC)
Received: from az2uksmom2.o.css.fujitsu.com (unknown [10.151.22.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id D27211003BC2;
	Thu, 10 Dec 2026 13:28:43 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2uksmom2.o.css.fujitsu.com (Postfix) with SMTP id D5F7814063B0;
	Thu, 10 Dec 2026 13:28:40 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:28:39 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>, sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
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
In-Reply-To: <sashiko-outbox-260928@kernel.org>

On 12/10 11:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] KVM: arm64: realm_map_protected() undelegates granules it did
>   not delegate

Hi Steve,

I tested this series on our hardware and believe this issue reported by
sashiko is valid.

Please see the details below.

> [ ... ]
> > +err_undelegate:
> > +	/*
> > +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
> > +	 * A range which cannot be undelegated remains owned by the RMM.
> > +	 */
> > +	phys_top = phys + ipa_top - ipa;
> > +	if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> > +		/* Progress is unknown, so pin the whole range. */
> > +		for (; phys < phys_top; phys += PAGE_SIZE)
> > +			get_page(phys_to_page(phys));
> > +	}
> > +	return ret < 0 ? ret : -ENXIO;
> > +}
> 
> [Severity: High]
> Can err_undelegate try to undelegate a live granule that this call did not
> delegate, firing a guest-drivable WARN_ON and leaking a folio reference?

[Linux/KVM]
  [  563.866697] ------------[ cut here ]------------
  [  563.866726] WARNING: arch/arm64/kvm/rmi.c:838 at realm_map_ipa+0x464/0x598, CPU#49: CPU 35/KVM/5009
  [...]
  [  563.866965] pstate: 61402009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
  [  563.866970] pc : realm_map_ipa+0x464/0x598
  [  563.866975] lr : realm_map_ipa+0x1dc/0x598
  [  563.866979] sp : ffff8000f4ddb550
  [  563.866982] x29: ffff8000f4ddb590 x28: fffffffffffffff5 x27: 0000086057fd8000
  [  563.866989] x26: ffff082f95330ec8 x25: 0000000000000000 x24: ffff082f95330000
  [  563.866995] x23: 0000000000000000 x22: 0000000107204000 x21: ffff8000f4ddb5f8
  [  563.867001] x20: 0000086057fd9000 x19: 0000000107205000 x18: ffff8000a4b69060
  [  563.867007] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
  [  563.867012] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
  [  563.867018] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
  [  563.867024] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
  [  563.867029] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
  [  563.867035] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000001
  [  563.867042] Call trace:
  [  563.867046]  realm_map_ipa+0x464/0x598 (P)
  [  563.867052]  realm_mem_abort+0x284/0x3e0
  [  563.867080]  kvm_handle_guest_abort+0x484/0x708
  [  563.867085]  handle_exit+0xb8/0x208
  [  563.867095]  kvm_arch_vcpu_ioctl_run+0x274/0xcc8
  [  563.867100]  kvm_vcpu_ioctl+0x304/0x9d8
  [  563.867128]  __arm64_sys_ioctl+0xd4/0x168
  [  563.867146]  invoke_syscall+0xa8/0x130
  [  563.867160]  el0_svc_common.constprop.0+0x4c/0x140
  [  563.867164]  do_el0_svc+0x28/0x58
  [  563.867168]  el0_svc+0x48/0x310
  [  563.867186]  el0t_64_sync_handler+0xc0/0x108
  [  563.867191]  el0t_64_sync+0x1b8/0x1c0
  [  563.867199] ---[ end trace 0000000000000000 ]---

[RMM]
  SMC_RMI_GRANULE_RANGE_DELEGATE    86057fd8000 86057fd9000 > RMI_ERROR_INPUT
  SMC_RMI_GRANULE_RANGE_UNDELEGATE  86057fd8000 86057fd9000 > RMI_ERROR_INPUT

These logs appear to confirm the issue reported by sashiko.

How about limiting the undelegation range to [phys, delegated_phys) in
err_undelegate, as shown in the following diff?

Thanks,
Kohei

-----8<-----
diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
index 8987f5058b55..2750ee38b32e 100644
--- a/arch/arm64/kvm/rmi.c
+++ b/arch/arm64/kvm/rmi.c
@@ -748,7 +748,6 @@ static int realm_map_protected(struct kvm *kvm,
        phys_addr_t phys = __pfn_to_phys(pfn);
        phys_addr_t rd = realm->rd_phys;
        phys_addr_t delegated_phys;
-       phys_addr_t phys_top;
        unsigned long ipa_top;
        unsigned int retries = 0;
        long ret = 0;
@@ -830,14 +829,10 @@ static int realm_map_protected(struct kvm *kvm,
        return 0;

 err_undelegate:
-       /*
-        * Keep completed mappings: unmapping them would destroy their RIPAS.
-        * A range which cannot be undelegated remains owned by the RMM.
-        */
-       phys_top = phys + ipa_top - ipa;
-       if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
+       /* Only undelegate granules covered by this call's delegation progress. */
+       if (WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
                /* Progress is unknown, so pin the whole range. */
-               for (; phys < phys_top; phys += PAGE_SIZE)
+               for (; phys < delegated_phys; phys += PAGE_SIZE)
                        get_page(phys_to_page(phys));
        }
        return ret < 0 ? ret : -ENXIO;

> 
> In realm_gmem_abort(), two vCPUs faulting on the same unmapped private IPA
> read the same mmu_invalidate_seq and serialize on kvm_fault_lock()
> (write_lock(&kvm->mmu_lock), which leaves IRQs enabled):
> 
> CPU0                              CPU1
> realm_gmem_abort()                realm_gmem_abort()
>   read mmu_invalidate_seq           read mmu_invalidate_seq
>   kvm_gmem_get_pfn(..., &pfn)       kvm_gmem_get_pfn(..., &pfn)
>   kvm_fault_lock(kvm)
>     realm_map_protected()
>       rmi_delegate_range()
>       rmi_rtt_data_map()
>   kvm_fault_unlock(kvm)
>                                   kvm_fault_lock(kvm)
>                                     realm_map_protected()
>                                       rmi_delegate_range() fails
>                                       rmi_rtt_data_map() -> out_top == ipa
>                                       err_undelegate:
>                                         rmi_undelegate_range() <-- WARN_ON
>                                         get_page()             <-- leak
> 
> Because CPU0's mapping does not increment mmu_invalidate_seq, CPU1 enters
> realm_map_protected() for the already-mapped page and hits
> delegated_phys == phys.  If an IRQ stops RMM before the first entry
> (out_top == ipa), err_undelegate calls rmi_undelegate_range() on CPU0's live
> granule.  That fails, triggers WARN_ON, and pins the page with get_page()
> with no matching put_page(), leaking the page permanently and causing
> __folio_has_outstanding_references() to fail later shared-to-private
> conversions with -EAGAIN.
> 
> In the recovery case noted in the comment (a granule left delegated after an
> earlier err_undelegate failure), that earlier failure already pinned the
> page, so a later retry either leaks that pin on success or pins it a second
> time on failure.
> 
> Tracking the range actually delegated by this call (or skipping
> err_undelegate when delegated_phys == phys) avoids undelegating or pinning
> granules that this invocation did not delegate.
