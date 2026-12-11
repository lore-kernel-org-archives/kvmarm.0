Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985623;
	b=lRHbBj8phX5Gw9EmcgN2nDfi9y9OleKX0LPBWhDhfqnzmSLzBbJWoFbKqhB5b8bPkvF3
	 FrQ0wq6FGRZqIz1Ogtjh9tGAtkaUDn2MNluitavSQeYOy0tpmjJ3qCZ7hH1jBz3RyrEDB
	 kOkWzjlDFVjLitzofgmrIDZaqzJmFzhRo/A06d8X6FTzS9xtyBzm7pMBDpMUGZx4PS9eU
	 GppOGRfnBdARjt6gP+tvkHJWeZJsZ1Ng7TtJ/eD9zsjtqyLVwfQ74pZ1MLrjnKdJrcAyB
	 io7FNVa9udn5VaPoHAUPp8UUXdOWmvA2TkbE90U6wdbZGPuqEydS7QPmEurYPkpNo2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985623;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HkB8V+ETkYRYnxlfIhFoIwSDa94/TUGUrPsRmdOzSIs=;
	b=QSi4BT9z+4ujNYRsd1M3oByP6Y/AOrTYshIdD3m3WmWcG57yY1sqTYIm9O9iHnRJE18T
	 rXXtqazuRtwtRw7Uj1ZdidQQxqPTEte+iSgwoGB7/b7xkzkc+VyFOCzrh5T0NfAdVswwn
	 p/etnhp9tWWyiB6jO6pJBVMKWPZCJXoP+NMOLelw1UsjFEeTCzOMXPDoLN0wfb/l/xNug
	 mlnJ4C6PAMb+xFbYxOui6OeFJIiK8NKfEa+Dirm1X5w6zrk2uYngkjCmJTXfYPIx3vr5g
	 4dy0NeSsSapqjpPi7QWXYQ3KxBTS4dbOdXieXLwMGpXYw8x1vXnXvw2k5F8EqyOxbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=l+BsbMTz;
	arc=none smtp.remote-ip=139.138.61.253
Received: from esa8.hc1455-7.c3s2.iphmx.com (esa8.hc1455-7.c3s2.iphmx.com [139.138.61.253])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E8E606A31D;
	Fri, 11 Dec 2026 10:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=l+BsbMTz
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796985623; x=1828521623;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LCGJC5jXjlZm8k4lunLfWrgU3uRdenjhaqgkUjJBICI=;
  b=l+BsbMTzL/7ZnvLTiNgVhXhkyLa3iWsi9ckcH0WI4yoLYQjet2Zlh3TQ
   fbPYC4UKU1p2XWrzKMQdDXN4zZbypyGfvl+4lN//AJs0jUUnPZcW1+B+h
   06EYSfMxvGBEB20YZ01ySidNkLqq8/Uje+3Nwc6SpDZc1ap+gidxWcamu
   YDbImNjBa4WZjZqA3w+e8VAHVGPu4liAakCzeCqx4ofiIQ7vmnmuWy+H7
   Ynjnq8s801mbCVHUr4d2PQVjqVUlaimrDQc8oplrZ1hgX3wya4u+y+w4M
   aypuzHRJdQ2xkCvKQHFNbt0Ke8QDfwJynFk+Nhj1qwYeKJKwo9ZK/XAMk
   w==;
X-CSE-ConnectionGUID: JH/wEU3/Qmi89UpUYWBFLQ==
X-CSE-MsgGUID: F7nVBN/hQUiyhAqdo1qccA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="253053406"
X-IronPort-AV: E=Sophos;i="6.29,91,1794841200"; 
   d="scan'208";a="253053406"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 19:40:21 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 258221002805;
	Fri, 11 Dec 2026 10:40:21 +0000 (UTC)
Received: from az2nlsmom3.fujitsu.com (unknown [10.150.26.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id D7BB7140063C;
	Fri, 11 Dec 2026 10:40:20 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2nlsmom3.fujitsu.com (Postfix) with SMTP id 584901000161;
	Fri, 11 Dec 2026 10:40:17 +0000 (UTC)
Date: Fri, 11 Dec 2026 19:40:15 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Steven Price <steven.price@arm.com>, sashiko-reviews@lists.linux.dev, 
	kvm@vger.kernel.org, kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
 <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
 <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>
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
In-Reply-To: <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>

On 12/11 10:19, Suzuki K Poulose wrote:
> On 11/12/2026 01:34, Kohei Enju wrote:
> > On 12/10 15:34, Suzuki K Poulose wrote:
> > > On 10/12/2026 13:28, Kohei Enju wrote:
> > > > On 12/10 11:39, sashiko-bot@kernel.org wrote:
> > > > > Thank you for your contribution! Sashiko AI review found 3 potential
> > > > > issues to consider:
> > > > > - [High] KVM: arm64: realm_map_protected() undelegates granules it did
> > > > >     not delegate
> > > > 
> > > > Hi Steve,
> > > > 
> > > > I tested this series on our hardware and believe this issue reported by
> > > > sashiko is valid.
> > > > 
> > > > Please see the details below.
> > > > 
> > > > > [ ... ]
> > > > > > +err_undelegate:
> > > > > > +	/*
> > > > > > +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
> > > > > > +	 * A range which cannot be undelegated remains owned by the RMM.
> > > > > > +	 */
> > > > > > +	phys_top = phys + ipa_top - ipa;
> > > > > > +	if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> > > > > > +		/* Progress is unknown, so pin the whole range. */
> > > > > > +		for (; phys < phys_top; phys += PAGE_SIZE)
> > > > > > +			get_page(phys_to_page(phys));
> > > > > > +	}
> > > > > > +	return ret < 0 ? ret : -ENXIO;
> > > > > > +}
> > > > > 
> > > > > [Severity: High]
> > > > > Can err_undelegate try to undelegate a live granule that this call did not
> > > > > delegate, firing a guest-drivable WARN_ON and leaking a folio reference?
> > > > 
> > > > [Linux/KVM]
> > > >     [  563.866697] ------------[ cut here ]------------
> > > >     [  563.866726] WARNING: arch/arm64/kvm/rmi.c:838 at realm_map_ipa+0x464/0x598, CPU#49: CPU 35/KVM/5009
> > > >     [...]
> > > >     [  563.866965] pstate: 61402009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
> > > >     [  563.866970] pc : realm_map_ipa+0x464/0x598
> > > >     [  563.866975] lr : realm_map_ipa+0x1dc/0x598
> > > >     [  563.866979] sp : ffff8000f4ddb550
> > > >     [  563.866982] x29: ffff8000f4ddb590 x28: fffffffffffffff5 x27: 0000086057fd8000
> > > >     [  563.866989] x26: ffff082f95330ec8 x25: 0000000000000000 x24: ffff082f95330000
> > > >     [  563.866995] x23: 0000000000000000 x22: 0000000107204000 x21: ffff8000f4ddb5f8
> > > >     [  563.867001] x20: 0000086057fd9000 x19: 0000000107205000 x18: ffff8000a4b69060
> > > >     [  563.867007] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
> > > >     [  563.867012] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
> > > >     [  563.867018] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
> > > >     [  563.867024] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
> > > >     [  563.867029] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
> > > >     [  563.867035] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000001
> > > >     [  563.867042] Call trace:
> > > >     [  563.867046]  realm_map_ipa+0x464/0x598 (P)
> > > >     [  563.867052]  realm_mem_abort+0x284/0x3e0
> > > >     [  563.867080]  kvm_handle_guest_abort+0x484/0x708
> > > >     [  563.867085]  handle_exit+0xb8/0x208
> > > >     [  563.867095]  kvm_arch_vcpu_ioctl_run+0x274/0xcc8
> > > >     [  563.867100]  kvm_vcpu_ioctl+0x304/0x9d8
> > > >     [  563.867128]  __arm64_sys_ioctl+0xd4/0x168
> > > >     [  563.867146]  invoke_syscall+0xa8/0x130
> > > >     [  563.867160]  el0_svc_common.constprop.0+0x4c/0x140
> > > >     [  563.867164]  do_el0_svc+0x28/0x58
> > > >     [  563.867168]  el0_svc+0x48/0x310
> > > >     [  563.867186]  el0t_64_sync_handler+0xc0/0x108
> > > >     [  563.867191]  el0t_64_sync+0x1b8/0x1c0
> > > >     [  563.867199] ---[ end trace 0000000000000000 ]---
> > > > 
> > > > [RMM]
> > > >     SMC_RMI_GRANULE_RANGE_DELEGATE    86057fd8000 86057fd9000 > RMI_ERROR_INPUT
> > > >     SMC_RMI_GRANULE_RANGE_UNDELEGATE  86057fd8000 86057fd9000 > RMI_ERROR_INPUT
> > > 
> > > No, this is an RMM bug. RMI_GRANULE_RANGE_DELEGATE is supposed to skip
> > > granules in the UNDELEGATED state. See Failure condition `state`, which
> > > says:
> > > 
> > > "While processing the target range, the RMM encountered a Granule whose
> > > state is neither GRAN_DELEGATED nor GRAN_UNDELEGATED."
> > 
> > I'm not sure why we would expect the granule state to be in the
> > GRAN_UNDELEGATED (or GRAN_DELEGATED) here.
> > 
> > If another vCPU has already completed RMI_RTT_DATA_MAP for the same IPA
> > using the same PA, wouldn't the granule be in GRAN_DATA state, in which
> > case RMI_ERROR_INPUT from RMI_GRANULE_RANGE_DELEGATE is expected?
> > 
> > > 
> > > The interesting question is, did RMI_RTT_DATA_MAP also fail ?
> > 
> > I didn't see RMI_RTT_DATA_MAP return an error for that IPA range.
> > 
> > However, realm_map_protected() explicitly handles RMI_SUCCESS with
> > out_top == ipa by setting ret = -EAGAIN and jumping to err_undelegate.
> 
> There are two things here :
> 
> 1. RMM must not return out_top == ipa if there already exists a mapping, it
> should report the ranges that it matched.
> 
> 2. Lets say the first CPU succeeded in the Granule delegate and is in
> the DATA_MAP. Since we use the write lock for faults, only one should
> proceed with the DATA_MAP and complete it before the lock is released.
> So, definitely the second CPU must not see the partial progress and
> hit a RMI_BLOCKED or RMI_BUSY. So the second CPU must observe GRAN_DATA
> like you said, but the RMM must behave as (1).

I agree with (2).

On (1), I agree that out_top must advance once the RMM has matched the
entry. But TF-RMM checks for a pending IRQ **before** checking whether the
first leaf entry matches the requested PA, so it can return RMI_SUCCESS
with out_top == ipa even if the mapping already exists. My log doesn't
show out_top, so I can't confirm that this was the path taken.

Does this make sense to you?

Thanks,
Kohei

> 
> 
> > So reaching err_undelegate doesn't necessarily mean RMI_RTT_DATA_MAP
> > returned an error. The log doesn't show out_top, so I can't confirm
> > whether that was the path taken.
> 
> 
> 
> Suzuki
> 
> > 
> > Please let me know if I'm missing something.
> > 
> > Thanks,
> > Kohei
> > 
> > > If so, that is again an RMM bug. i.e., RMM must skip if the RTTE entry
> > > matches the oaddr the command is requesting (a race with multiple
> > > vcpus faulting on the same address)
> > > 
> > > (walk.rtte.state == RTTE_DATA
> > > && walk.rtte.addr != oaddr_first)
> > > 
> > > Otherwise, we hae a serious problem with the KVM RMM driver, trying to
> > > map two different PAs to the same IPA.
> > > 
> > > Suzuki
