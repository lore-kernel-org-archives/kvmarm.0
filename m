Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237721;
	b=j9T6ys02dd1a6t+2xMnazbHe4B9AUWT2SNRjyrtzPEJCRcuoZdXl93Blgj4lJiJuh5LZ
	 Bad4y8p5TnhZz+6XR7MoX89adKbPlUbbsahJPRS3A5Dt62q5hVByl2LZ3GiE5apNY/7U4
	 ShQ1UM/hbUQlBbeDKakbN9h7jZ3pRAMb3fDOb0F7c153Qpezck2QL+U/gKjDQfAsLabsA
	 W4flI2m5F/96HG2hr7lI3oy/Q8RBrhBz2iUfHTP9kiBpuy1ePFtxOU/r4KTMa+fDiikPo
	 CK0brkVKL5axWrfEiVexUoLXaT4xAxe0KVRFSTli2rRqaxQxvvO/OTjR7k435Fm0sbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237721;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1nn9GjtxAMdxauSxDQH8d0Z+KaqmJL9HVHGoFAhuE8c=;
	b=EYI3AbQ+0hxFj0F6rEPmA6g/vC4hYyMRpYawalduHw7z/EFmCB8jl3gzSGdD7GFflXCd
	 3bZ+LtL8c+aRy4baBDbotsAMUSZ0kn335eUWzIf4RrrROPy3nwdfp9sn3nNxcwPaIITNx
	 wx6aXn6wbXLrJze8DqJ13KsekXH/A/SQj2knuNZng8d3DvzlEgjgbJB1hvYNdBIDzLsUO
	 mg7MGqCiB9K5T9E/0YY9TGqgjKZBxFlV05e3DKdoZZNtN3d4j+Pc/3Q9/VuH8vvgwRcLz
	 qoBaVoEHYsG/iUS9p6J6p8ltIhHy7MLClSucfLl7/iA3jRWdz5Oq7XSXxgVmupM6V2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=gECEyJqc;
	arc=none smtp.remote-ip=207.54.90.48
Received: from esa2.hc1455-7.c3s2.iphmx.com (esa2.hc1455-7.c3s2.iphmx.com [207.54.90.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75439606A31D;
	Mon, 14 Dec 2026 08:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75439606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=gECEyJqc
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797237722; x=1828773722;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SeQGK6RYYgTAEPlhn69W9FicEhbg/ArckrFXYR1u+j0=;
  b=gECEyJqcGXoHeZDfocL5DYkTi38UIzKoKcqnEeH8bA5xi5pafQNw3tx+
   92c1xwOboZxPcAV03pTWvohZ/CAYjED4nzTC15OF9qoudpXVAJKs58MHy
   TpKZ9AwEzdS9yLcAsxV3KBqRXGAoAXjQ9t5sh3J6Q42Zfg5ypf6O8YnBV
   anoZ3L4rDPel1cS6ZJ8KVYj6NCD9wZACm24bsAuZoQtUY3PgIyF5Qgzt0
   Eg1JrKC9uthNm9h4RNeu62ieIUF5ReiqAPupntYvc0wqWuPq1/hhE+Cgs
   ugylUuSkxn9xkPPG0L4IwYBki47k4iMQJuxF5CuBriOKWEk+tAegjTd+i
   Q==;
X-CSE-ConnectionGUID: CA9/HoFdRZeCdzMWEWj+3Q==
X-CSE-MsgGUID: b/qO5cpsQ+CjKDya42ePHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="265359519"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="265359519"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa2.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 17:41:54 +0900
Received: from az2nlsmgm1.o.css.fujitsu.com (unknown [10.150.26.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id C4EE71C00086;
	Mon, 14 Dec 2026 08:41:52 +0000 (UTC)
Received: from az2nlsmom3.fujitsu.com (unknown [10.150.26.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id 7DBDBC00FD1;
	Mon, 14 Dec 2026 08:41:52 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.131.15])
	by az2nlsmom3.fujitsu.com (Postfix) with SMTP id 44674101E512;
	Mon, 14 Dec 2026 08:41:49 +0000 (UTC)
Date: Mon, 14 Dec 2026 17:41:47 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <ax-lrHjPPhcKQ5FT@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
 <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
 <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>
 <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
 <dcf03baf-021b-4d22-9ccb-3b3d4d8c7e45@arm.com>
 <ax86K7B-ehhL0TgU@FCCLS0092175.localdomain>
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
In-Reply-To: <ax86K7B-ehhL0TgU@FCCLS0092175.localdomain>

On 12/14 09:52, Kohei Enju wrote:
> [...]
> > The upshot is I have the below patch. I don't have a good test case to 
> > trigger the problematic behaviour so it's possible I've still missed 
> > something, but the logic seems sound to me and it seems to work in the 
> > happy paths. Let me know if you spot anything or hit further bugs.
> 
> Thanks, the following diff looks reasonable to me. I'll test this series
> again with the diff report whether it fixes the issue for me.

Hello,

I tested this series with the diff you proposed, booted Realm VMs
several times, and I haven't encountered the issue so far. Given that
the diff itself looks reasonable to me, I think it's okay.

Thanks,
Kohei

> 
> Thanks,
> Kohei
> 
> > 
> > Thanks,
> > Steve
> > 
> > ---8<----
> > diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> > index 9851ae67e4a2..a0d14441e092 100644
> > --- a/arch/arm64/kvm/rmi.c
> > +++ b/arch/arm64/kvm/rmi.c
> > @@ -753,11 +753,12 @@ static int realm_map_protected(struct kvm *kvm,
> >         phys_addr_t phys = __pfn_to_phys(pfn);
> >         phys_addr_t rd = realm->rd_phys;
> >         phys_addr_t delegated_phys;
> > -       phys_addr_t phys_top;
> >         unsigned long ipa_top;
> >         unsigned int retries = 0;
> >         long ret = 0;
> >  
> > +       lockdep_assert_held_write(&kvm->mmu_lock);
> > +
> >         if (WARN_ON(!IS_ALIGNED(map_size, PAGE_SIZE) ||
> >                     !IS_ALIGNED(ipa, map_size)))
> >                 return -EINVAL;
> > @@ -836,13 +837,15 @@ static int realm_map_protected(struct kvm *kvm,
> >  
> >  err_undelegate:
> >         /*
> > -        * Keep completed mappings: unmapping them would destroy their RIPAS.
> > -        * A range which cannot be undelegated remains owned by the RMM.
> > +        * Only release unmapped granules covered by delegation progress.
> > +        * mmu_lock excludes other mappings until cleanup completes. If a
> > +        * previous fault already mapped the granule, delegation made no
> > +        * progress and there is nothing to undelegate.
> >          */
> > -       phys_top = phys + ipa_top - ipa;
> > -       if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> > +       if (phys < delegated_phys &&
> > +           WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
> >                 /* Progress is unknown, so pin the whole range. */
> > -               for (; phys < phys_top; phys += PAGE_SIZE)
> > +               for (; phys < delegated_phys; phys += PAGE_SIZE)
> >                         get_page(phys_to_page(phys));
> >         }
> >         return ret < 0 ? ret : -ENXIO;
> > 
