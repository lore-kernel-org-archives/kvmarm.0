Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209560;
	b=ZeC5hGUU/NOnOxQiC2ZH9ylu7paislZG6v1Iog76g9EtQ6WcHWEl6pBceH/jIiLeqIWf
	 RPFWw4muhfRDPDtEliB9w4uTQqqEaTqsXLIHGI06rqIS2MuubAELDPBXwv6AVIoHKEZm5
	 d4apxWKyuKHEgla2foOICoeAkizYeRgpUgr0EZFpASqKaBcX0TxeTGfc7ll6bPgHvgCk3
	 Xue+8EUgHHHQPjnXGoA3KUJk2MgHbofnQ1gMeKTkTweLP8kmP/g3UOQEyjfKibF2oPcxB
	 DawcVferdnckXtI2W3TmsyYlDW1u+KQdv3xO3zvEmNJVj6T+ZymSXVRhcQ2Tg7Kfg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209560;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=23L+Q8R7+Znq1OsTesIHM/UWQtvGzPubTIvqSzajvGk=;
	b=dF+4S+dX790qfalo8/SUw8mSFAf8QlsOHj9a8ObhKtePUegQgSkKCtCIPNvjicx7LhgG
	 HK7weIWvWnN2kjNaSqeMeRVqgPgfrNPDwWHY5SffzMbQP41IR9eb5vMm5bECe7+butiQi
	 cLOFmxayqc0dSq2SN0F6KN5PAOl52dhWC0nffZJFQtib4aLjkMS1tJ9VhvIxjLvlmrFtf
	 aMqO+x4FAaQftqxTVioDXtNyN2buqS+W7EYCOqWCpqEnM8SEKqFuc3WcV7MRD7yrhCUjz
	 6a4e5NYX5QA3sEAfGImmTAeLj0o2qEVu9CVNZ1JGYT3HS1qvSldg9cI/pOhlU8MkYHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=cx8kGOfP;
	arc=none smtp.remote-ip=139.138.61.253
Received: from esa8.hc1455-7.c3s2.iphmx.com (esa8.hc1455-7.c3s2.iphmx.com [139.138.61.253])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886A4606A327;
	Mon, 14 Dec 2026 00:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=cx8kGOfP
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797209559; x=1828745559;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ItxzqPE5jW1tsZwmV4RJQB2AausvU4wBUO8XoCGl95Y=;
  b=cx8kGOfPk4q4SgEryhqWOli/NtcOwJbtczQyILkF3+f4H1wEZpbcpfBB
   /0dWqHur6+aA15f0YmQSdPBNlUtqwx1E7utzLHfkEsSDZ2yTuSQmXJPlU
   CWd7+B2N4CzRo2VWzH2P+k/v2qGc+CWMZFP+7VBya+hE83GxKTcfUM4x3
   k3y44yM38DnXuGZLVsacGTgzVrwvyrbRnRGn/gW8vJFAg0GkQQo59H231
   3DufjHHGn57XYhtdEcYQ2BH3H2bO2aB3LCgUkPmBwiZot8x+KS3j5QVFq
   MPRLatgA57ZybTmEehnnB2F7Nzq/Jm4TJLj0YqAFDgeK5y77NPwOo9XkQ
   g==;
X-CSE-ConnectionGUID: u0veH8UoSEy+wza5+IslhQ==
X-CSE-MsgGUID: 3JzwsV8AQe2gX8Rh1VMCVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="253253384"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="253253384"
Received: from gmgwnl01.global.fujitsu.com (HELO mgmgwnl01.global.fujitsu.com) ([52.143.17.124])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 09:52:31 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mgmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 278654DCA;
	Mon, 14 Dec 2026 00:52:32 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id D7D051000084;
	Mon, 14 Dec 2026 00:52:31 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 8D76610001EC;
	Mon, 14 Dec 2026 00:52:28 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:52:29 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <ax86K7B-ehhL0TgU@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
 <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
 <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>
 <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
 <dcf03baf-021b-4d22-9ccb-3b3d4d8c7e45@arm.com>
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
In-Reply-To: <dcf03baf-021b-4d22-9ccb-3b3d4d8c7e45@arm.com>

Hi Steve,

On 12/11 16:11, Steven Price wrote:
> [...]
> >>>>
> >>>> No, this is an RMM bug. RMI_GRANULE_RANGE_DELEGATE is supposed to skip
> >>>> granules in the UNDELEGATED state. See Failure condition `state`, which
> >>>> says:
> >>>>
> >>>> "While processing the target range, the RMM encountered a Granule whose
> >>>> state is neither GRAN_DELEGATED nor GRAN_UNDELEGATED."
> >>>
> >>> I'm not sure why we would expect the granule state to be in the
> >>> GRAN_UNDELEGATED (or GRAN_DELEGATED) here.
> >>>
> >>> If another vCPU has already completed RMI_RTT_DATA_MAP for the same IPA
> >>> using the same PA, wouldn't the granule be in GRAN_DATA state, in which
> >>> case RMI_ERROR_INPUT from RMI_GRANULE_RANGE_DELEGATE is expected?
> >>>
> >>>>
> >>>> The interesting question is, did RMI_RTT_DATA_MAP also fail ?
> >>>
> >>> I didn't see RMI_RTT_DATA_MAP return an error for that IPA range.
> >>>
> >>> However, realm_map_protected() explicitly handles RMI_SUCCESS with
> >>> out_top == ipa by setting ret = -EAGAIN and jumping to err_undelegate.
> >>
> >> There are two things here :
> >>
> >> 1. RMM must not return out_top == ipa if there already exists a mapping, it
> >> should report the ranges that it matched.
> >>
> >> 2. Lets say the first CPU succeeded in the Granule delegate and is in
> >> the DATA_MAP. Since we use the write lock for faults, only one should
> >> proceed with the DATA_MAP and complete it before the lock is released.
> >> So, definitely the second CPU must not see the partial progress and
> >> hit a RMI_BLOCKED or RMI_BUSY. So the second CPU must observe GRAN_DATA
> >> like you said, but the RMM must behave as (1).
> > 
> > I agree with (2).
> > 
> > On (1), I agree that out_top must advance once the RMM has matched the
> > entry. But TF-RMM checks for a pending IRQ **before** checking whether the
> > first leaf entry matches the requested PA, so it can return RMI_SUCCESS
> > with out_top == ipa even if the mapping already exists. My log doesn't
> > show out_top, so I can't confirm that this was the path taken.
> > 
> > Does this make sense to you?
> 
> I've taken a look at this - and I think you're right there's a real 
> issue here. Ultimately it comes from the loosening of the behaviour when 
> the delegate fails - previously this code just returned assuming another 
> CPU was handling it. Now we continue and try the map and get things in a 
> twist if the map returns early.
> 
> Ultimately we should be holding a write_lock on mmu_lock so we can't 
> actually race within the sequence (but we can have a pending fault from 
> before the mapping, so we still have a minor race). Based on that we 
> know that we only need to undelegate if we delegated in the first place. 
> So we can use delegated_phys to decide whether to do the undelegate in 
> the error path.

Thanks for the explanation. This makes sense to me.

> 
> The upshot is I have the below patch. I don't have a good test case to 
> trigger the problematic behaviour so it's possible I've still missed 
> something, but the logic seems sound to me and it seems to work in the 
> happy paths. Let me know if you spot anything or hit further bugs.

Thanks, the following diff looks reasonable to me. I'll test this series
again with the diff report whether it fixes the issue for me.

Thanks,
Kohei

> 
> Thanks,
> Steve
> 
> ---8<----
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 9851ae67e4a2..a0d14441e092 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -753,11 +753,12 @@ static int realm_map_protected(struct kvm *kvm,
>         phys_addr_t phys = __pfn_to_phys(pfn);
>         phys_addr_t rd = realm->rd_phys;
>         phys_addr_t delegated_phys;
> -       phys_addr_t phys_top;
>         unsigned long ipa_top;
>         unsigned int retries = 0;
>         long ret = 0;
>  
> +       lockdep_assert_held_write(&kvm->mmu_lock);
> +
>         if (WARN_ON(!IS_ALIGNED(map_size, PAGE_SIZE) ||
>                     !IS_ALIGNED(ipa, map_size)))
>                 return -EINVAL;
> @@ -836,13 +837,15 @@ static int realm_map_protected(struct kvm *kvm,
>  
>  err_undelegate:
>         /*
> -        * Keep completed mappings: unmapping them would destroy their RIPAS.
> -        * A range which cannot be undelegated remains owned by the RMM.
> +        * Only release unmapped granules covered by delegation progress.
> +        * mmu_lock excludes other mappings until cleanup completes. If a
> +        * previous fault already mapped the granule, delegation made no
> +        * progress and there is nothing to undelegate.
>          */
> -       phys_top = phys + ipa_top - ipa;
> -       if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> +       if (phys < delegated_phys &&
> +           WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
>                 /* Progress is unknown, so pin the whole range. */
> -               for (; phys < phys_top; phys += PAGE_SIZE)
> +               for (; phys < delegated_phys; phys += PAGE_SIZE)
>                         get_page(phys_to_page(phys));
>         }
>         return ret < 0 ? ret : -ENXIO;
> 
