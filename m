Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512186;
	b=TgGBNrLlF94GOFhnlrVSPBJpX5eX60u2f06Ql67Bo2NtJOjG1G8qRG77fgVg1xRha2h0
	 N30E0AZb+pMVOcsSKPSKCpyWfQKN0bO/P4OGuEYeQ1O4gAYPLBnXtrU6GbnFZFUPis3k3
	 iNiYjuj9srS3mIsBQYjhTD6++Pau/m2mW3LeXOYvhQ7dHQAW8hhIcr44b3za4VUaLM2CZ
	 TM0UClFBbYyg81otFwSuJsG+y2qfFup6ZOj2u36KK8xvWDpXqkqK4ph/tKttb9a9kEPx6
	 UlvGBujHW/BTEDDE/a9YeBDLtQI+j7LCQQdjn+PvBm9Y04XP4WpOqV358tm4l81GVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512186;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GtJoOxvwA/8yogMm2thY6gjK8ITV8jRJVuvyfwyterQ=;
	b=5ZN+xvEJslKkHbFdMF2MEPDEEPPnsFrF1S/CswGHU8m0vUkee8RFQa7/xwafO4Jyal2j
	 aCFW9JuI/akkjaUdPE1sKbIRZriyIf3wtjF9LkO2wf4T2tp9+u1zOaRe3nl1HiYhFLIT/
	 MeBfDY+BOtHFzYMKFboqfE102AJjmHSaWzhDIbLfETDxSsqnNQ0C/hZuIeHSbBEUIW0VA
	 /Aa2W5McRzR1HdxVnscnO+eKm2mq/YGD8aBC/yNXUrG8menKunRsR1ux2l6JNMFu8d8VS
	 uO9ZWPZz9dd7Ee6m67eE5Pc65lXD/xUkPAdd/vmX5UtT+t7CmvPZJvkqgutG+G9618w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=GRmGXD7O;
	arc=none smtp.remote-ip=139.138.36.223
Received: from esa9.hc1455-7.c3s2.iphmx.com (esa9.hc1455-7.c3s2.iphmx.com [139.138.36.223])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50842606A31D;
	Thu, 17 Dec 2026 12:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50842606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=GRmGXD7O
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797512185; x=1829048185;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+F+EixSBAxDEIjmQNKfhh0VZkIOOK/tkKuFy44+t3GM=;
  b=GRmGXD7O2VIxer/Jdk8m7YZZzpFnIJxStG89+/XYsseJTWEiuJ9DaaZM
   zxB5oOlgODtw0ebXIYse5oZRBsQtfoERM4BjWOMjIVCdMmoy3rlBdGKc9
   SqO51nfZQzA8jOojjzKeK1U+9cjDPEuGWYI7B2wxqRwZGsJAdHG4bpZAz
   9Ycam+bJyGtGmTcI2PIvDf0aIcvUha7AMLZsNgzqxRqebZl3Lq2usIfNB
   k6pfDFVmMD3+yNBuKXXzP8zW/he/ZibhLAoQgxm+HsNTf+tvpaUY/uSKH
   2sxrBy7CKJ46nw04mxm+LJYtuZsu8KpDpmO/Y62i8dlZQocDamYyI4MtA
   w==;
X-CSE-ConnectionGUID: sdnHm5KLSdSl09JJ1E6q2Q==
X-CSE-MsgGUID: DKdTgtcpR7K6QXwB12XONA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="253367622"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="253367622"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:56:23 +0900
Received: from az2nlsmgm1.o.css.fujitsu.com (unknown [10.150.26.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id AD9C342A301;
	Thu, 17 Dec 2026 12:56:23 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id 60871C00D40;
	Thu, 17 Dec 2026 12:56:23 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id 588D9821731;
	Thu, 17 Dec 2026 12:56:20 +0000 (UTC)
Date: Thu, 17 Dec 2026 21:56:08 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Steven Price <steven.price@arm.com>, sashiko-reviews@lists.linux.dev, 
	kvm@vger.kernel.org, kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <ayPbbNw7ZxseK0xc@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
 <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
 <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>
 <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
 <9091b366-b5ba-4ded-916c-b9e2e86b176b@arm.com>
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
In-Reply-To: <9091b366-b5ba-4ded-916c-b9e2e86b176b@arm.com>

On 12/17 12:21, Suzuki K Poulose wrote:
> Hi Kohei
> [...]
> > > > 
> > > > I didn't see RMI_RTT_DATA_MAP return an error for that IPA range.
> > > > 
> > > > However, realm_map_protected() explicitly handles RMI_SUCCESS with
> > > > out_top == ipa by setting ret = -EAGAIN and jumping to err_undelegate.
> > > 
> > > There are two things here :
> > > 
> > > 1. RMM must not return out_top == ipa if there already exists a mapping, it
> > > should report the ranges that it matched.
> > > 
> > > 2. Lets say the first CPU succeeded in the Granule delegate and is in
> > > the DATA_MAP. Since we use the write lock for faults, only one should
> > > proceed with the DATA_MAP and complete it before the lock is released.
> > > So, definitely the second CPU must not see the partial progress and
> > > hit a RMI_BLOCKED or RMI_BUSY. So the second CPU must observe GRAN_DATA
> > > like you said, but the RMM must behave as (1).
> > 
> > I agree with (2).
> > 
> > On (1), I agree that out_top must advance once the RMM has matched the
> > entry. But TF-RMM checks for a pending IRQ **before** checking whether the
> > first leaf entry matches the requested PA, so it can return RMI_SUCCESS
> > with out_top == ipa even if the mapping already exists. My log doesn't
> > show out_top, so I can't confirm that this was the path taken.
> 
> Just an update on this one. We had a discussion on this w.r.t the RMM
> spec angle and confirmed that the behavior of the tf-RMM needs to be
> fixed. i.e., tf-RMM must return RMI_BUSY instead of RMI_SUCCESS, when
> it yields without making any "meaningful progress".
> 
> Section B4.2 RMI command return codes (RMM-v2.0-beta4) :
> 
> "
> The command failed to make progress, for an IMPDEF reason.
> The reason for the lack of progress may be temporary, and may be resolved
> without requiring any action to be taken by the Host.
> The command did not result in any changes of system state.
> "
> 
> Steven has addressed this in the series, but wanted to update you
> on the RMM behavioral change.

Understood. Thanks for the update!

Thanks,
Kohei
