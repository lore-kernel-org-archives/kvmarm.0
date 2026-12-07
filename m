Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.139.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632665;
	b=IFubSkvrHtGxIYSqIWRNBPheakdpzFaehV6ASfRs7CNR/s3owO9/bVsVm8VMXP0VGbo1
	 aWWGEp1Ez/IdtuIEv+mYncXzmv7q5lRtoWusW4xPl3d5G7zWEiIXJIYrll2nha670FxXf
	 4trd/x4QlupHAA7t7+1SH/SLvQX5p7vDZz2x3NaQ1sXdLpM3oZIADFzwVhQpMdMjfWFV7
	 XAnEhJ6d06GBaetFUUExXzKbwC7cMxWpO1YRxR6zON5CGp9UH2npT4xpQR0Krv9TyPhdI
	 6GUKUfjO1C6AytPGoFBs4t+vYyJpx89xv96mLu0i9E86zZ9bgW3V7e32DSdXmla9ZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632665;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=t/Y4T5YBUwNpbFJyPWBCLAHzlVsDNoHKkCF3kkj7xQ0=;
	b=ElukvfFzdFcgJN3MJDRlYukMcj9wAYQsTaV2uxizFW8wsOYG/uoTKl5cWJDJWpEgnINQ
	 m2AVko5fAzeH+Wo3Q7RAO3zVZuV4dNcPomILkOEDPKEZiyYo1Nn9JPpKk+aD7s/LizcuT
	 1Y/4gMDQ7X5hw74mC3BhvnwmLVTPZDrRgFO/9waytuvkUXSXg2NP84L9nVgZvz5Csc2gi
	 WYhwBUoD7ZBDN73i/39Ap197XPkcjs7B9pR+JkxFaQAsSqeDUPAW4hhbRnqkYWP0q3ard
	 DRW7iX5aPl40amU131CKKwDEGgpsyJypYKxFLrc+yhGGX8DomOx+VMu+qvkGRR3h9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=UubWCpaB;
	arc=none smtp.remote-ip=68.232.139.130
Received: from esa5.hc1455-7.c3s2.iphmx.com (esa5.hc1455-7.c3s2.iphmx.com [68.232.139.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A766606A330;
	Mon,  7 Dec 2026 08:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A766606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=UubWCpaB
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796632664; x=1828168664;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BLJHLYGNxwp+S5P4gNONcClfhpRGuy7s1o7YTgjnvHg=;
  b=UubWCpaBr7ozq17RA2G+nv+8uecDnw8hDoxZ49IC4zA4RpW9E+MFLH3d
   E2msWGuNYND0kOWZmn9UB4xL1Y1nyHgL900wbMGhXPJqKIK0VVfUn9bqg
   Fmvu+61D/tW0FRnHn2j6mfE+M81e9j8uOfYPRcdYCvFA1DfM5mNDjwR+X
   zPws+CUay7vSkDgVkg80Dd9j2QZX+oVl2REUrl/CYrwHGEIx2utqAmFjc
   iFfDo+axc1+v8qAwky6dAi5VyENpRGcEu4nUtTNCH8gLw9RO6Hw1DQ4Jw
   ebFXHd2wvdronxZmFYhvHQRPYaj/GKdcMUowo79CKLahHWXGufLXYBd3+
   g==;
X-CSE-ConnectionGUID: 61YmjvTzSFW9a4wmq8E2Pw==
X-CSE-MsgGUID: 7/M3MFm6RCqzomTq98q3tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="262700901"
X-IronPort-AV: E=Sophos;i="6.29,83,1794841200"; 
   d="scan'208";a="262700901"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa5.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:37:36 +0900
Received: from az2uksmgm1.o.css.fujitsu.com (unknown [10.151.22.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id DD4B91002B98;
	Mon,  7 Dec 2026 08:37:35 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id 8D75A8D65FB;
	Mon,  7 Dec 2026 08:37:35 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.119.68])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id 1A4E282B553;
	Mon,  7 Dec 2026 08:37:26 +0000 (UTC)
Date: Mon, 7 Dec 2026 17:37:24 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <axZqlVJi7peWdzhs@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-11-steven.price@arm.com>
 <axLa231LNq3xPN1Z@FCCLS0092175.localdomain>
 <43120ed4-55de-459d-b860-7e57ac0c3fd5@arm.com>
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
In-Reply-To: <43120ed4-55de-459d-b860-7e57ac0c3fd5@arm.com>

On 12/04 16:27, Steven Price wrote:
> [...]
> >> Realm faults may need to create RTTs, including when updating a
> >> mapping after a permission fault. Take the write side of mmu_lock
> >> and top up the MMU cache for these faults. Do not pre-fault Realm
> >> memory.
> > 
> > Hello Steve,
> > 
> > Not a review comment, but just a question for clarification.
> > 
> > My understanding is that this series and the following ones aim to
> > provide basic CCA/KVM functionality, leaving out optional features for
> > the initial upstream support.
> > 
> > I've been looking into supporting pre-faulting for CCA/KVM in the
> > future, and I'm not aware of any architectural blockers.
> > 
> > Are you aware of any potential blockers or limitations that might
> > prevent us from supporting pre-faulting in the future, or is it simply
> > being left out for now as an *optional* feature, as I assume?
> 
> (I assume you mean stage-2 pre-faulting - i.e. populating the guest's
> IPA-to-PA translations with KVM_PRE_FAULT_MEMORY, pre-faulting the
> guest_memfd itself isn't specific to CCA.)

Yes, exactly. Sorry for the ambiguity.

> 
> There's nothing architectural preventing pre-faulting. The host is free
> to proactively map the protected memory into the guest before the first
> fault.

Thanks for the clarification.

> 
> My reasons for leaving it out now are:
> 
>  * It's obviously an "optional" feature - and I'm trying to focus on
> getting enough support to boot a guest before looking at more features.
> 
>  * As a feature it could hide bugs - faulting is the more complex path,
> so I've wanted to focus testing on that path rather than the pre-fault
> path which is naturally less racy.
> 
>  * It's a performance feature and I'm currently doing most of my testing
> on a model. So I've no way of meaningfully telling whether it's actually
> useful in reality. Although my suspicion is that it could turn out to be
> important.

I agree with all the reasons above.

> 
> Note that KVM_PRE_FAULT_MEMORY is a VCPU ioctl, but the RMI API executes
> it on the realm descriptor - so I'm not sure how much benefit there
> would be to running multiple in parallel.

Yes, pre-faulting itself might not provide much benefit. However, I
think we could batch realm_map_ipa() calls for contiguous IPA ranges
when implementing pre-faulting, which could improve performance. (Of
course I understand that this is obviously an *optional* feature.)

> 
> My assumption is that KVM_PRE_FAULT_MEMORY would be treated as a "first
> VCPU run" and would trigger the realm setup (kvm_activate_realm()), but
> that's certainly an area of uAPI that needs nailing down.

Yes, that's exactly my concern. Currently, Realm activation and the
first vCPU run are tightly coupled, leaving no opportunity to pre-fault
memory after activation but before the first vCPU run. I think we may
need to decouple them to support pre-faulting.

One possible approach would be to provide an explicit Realm activation
uAPI, allowing VMMs to perform pre-faulting before the first vCPU run.
This might offer more flexibility.

> 
> Let me know if you do come up with an implementation - hopefully it
> won't be too long before we move on past the basic functionality.

Sure, I'd like to continue exploring this feature.

Thanks for the clarification and detailed explanation!

Thanks,
Kohei
