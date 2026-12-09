Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819596;
	b=lAUGUW/dwgKiSj6RoXABsUBLuoKJBPpE3ekKLw+s9yjmrPAig1ZEfUiP14WQSOyBzz7h
	 CN72T8f+QPEYxC4VbHc6ml3gotN/jMqOhf0ksN9decO57SQsmxwoBfjbM/5B+Xhm9n94x
	 ld3VSlGEtAsc+W8yYmrT9AYVRIeFx9xKOoOh+AorcmXO3hEkgnHGsaNAHxPxiRZoxodBO
	 PIk7b/Grzsg+NWaX4P/t4KsYzPlTYsb5vT6smF3LmT140/KNKQU7P7h4mRyzzXO5kYlU2
	 Rkt532csqJRUK0DXrxvRSDyKJnU2emF2HAiRmCgS0n28MTveVYljnisxnMYtD3SAifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819596;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nHBRtFkILyLJr7NqINz3XQ8qXd8mm2jmGYo5miTQkQA=;
	b=TFzKgzpADCE510tApKn9MnBJpe/EtmSM8EbMTjr5mzsQA33r8d94Hu8EnyCp8M6sqZZp
	 /AWIPVR0SHVc9t2qfvvfSfNT2fjWtwSS2ivOSwl0H0fjNFPa5VK+7G2YDDtGiPfVBkF5l
	 Fxtd8S7/s8becN5yB+YHRR8g6AalIdrOmWbIJQQ7SSnuALBG4KRRwvlVR0cCIRusMppVH
	 XpDzA4sClG3jYjnfTtbPnaEEwY0WE6EUwW68yyrFzK2C7wwZ5r6NscR4zn7KqLFGWrG+p
	 gxviA3Efj8b0cWnWoqFzNTp2uBU0Uu+lErqBkahXvN6T+cD2YbXanL6GocCbD+A/UNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=N4GNz9YP;
	arc=none smtp.remote-ip=139.138.36.223
Received: from esa9.hc1455-7.c3s2.iphmx.com (esa9.hc1455-7.c3s2.iphmx.com [139.138.36.223])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B532606A31D;
	Wed,  9 Dec 2026 12:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B532606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=N4GNz9YP
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796819595; x=1828355595;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6MC+IprF6TLzjsqEG+R5Sq265S3FjfMQS9azYSdYvgs=;
  b=N4GNz9YPT7FLZmy2COkyq0PR9RrcmIjqVmfP4cCdoxnWNCrfnHBoMcbu
   ByLWChw9URfHc79BF6bTBrn31kzs6ySH6JhkZ1x8fVZxNk7Gy5pr+FEIc
   q9k5GKfSPtYcJamXi2t+k30e1XtzorEli0kLPEpTiRKgspgn2ClGttelq
   8iMeWWkXeYeyUaK5qcWbUo6KhrGUh7N3AuUKiC+qDJPgiyYkBD+xEO/1E
   otySy0n64TyemMblv3DmHdr00TfeKQOW0jVi1Ku8XxZ55i3Mc//kAYiat
   ksulvdahTmpKj1Wl3Z2SiFxiAb+T8dmLF58r8HYyognTOE1xI5woj/PNH
   g==;
X-CSE-ConnectionGUID: DbhChanGTymPx1p5bS4HgQ==
X-CSE-MsgGUID: hH4ZZqjFQE2A4xpWY0ikBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="252361932"
X-IronPort-AV: E=Sophos;i="6.29,87,1794841200"; 
   d="scan'208";a="252361932"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:33:07 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 99DEC8204FD;
	Wed,  9 Dec 2026 12:33:07 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 5763718002CF;
	Wed,  9 Dec 2026 12:33:07 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.226.149])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id 57A6A82309E;
	Wed,  9 Dec 2026 12:32:59 +0000 (UTC)
Date: Wed, 9 Dec 2026 21:32:51 +0900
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
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Message-ID: <axlJEd0B7noxTOX0@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-5-steven.price@arm.com>
 <axd1ixjHudReH9Pm@FCCLS0092175.localdomain>
 <18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com>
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
In-Reply-To: <18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com>

On 12/09 12:21, Steven Price wrote:
> [...]
> >> +void kvm_destroy_realm(struct kvm *kvm)
> >> +{
> >> +	struct realm *realm = &kvm->arch.realm;
> >> +	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
> >> +
> >> +	if (!kvm_realm_is_created(kvm))
> >> +		goto out_free_sro;
> >> +
> >> +	kvm_set_realm_state(kvm, REALM_STATE_DYING);
> >> +
> >> +	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
> >> +		goto out_free_sro;
> >> +
> >> +	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
> >> +		goto out_free_sro;
> >> +	rmi_free_delegated_page(realm->rd_phys);
> >> +
> >> +	if (WARN_ON(rmi_undelegate_range(kvm->arch.mmu.pgd_phys,
> >> +					 pgd_size)))
> >> +		goto out_free_sro;
> >> +
> >> +	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
> >> +
> >> +out_free_sro:
> >> +	kfree(realm->sro);
> >> +	realm->sro = NULL;
> >> +}
> > 
> > Hi Steve,
> > 
> > Maybe it's not an issue, but I don't understand the meaning of
> > REALM_STATE_DEAD here.
> > 
> > What does it mean here?
> >  1. rmi_realm_destroy() succeeded
> >  2. Both the RD and root RTT pages were undelegated (and the RD was
> >     also freed)
> 
> So it's intended to mean that the Realm (RD) will not be used by KVM.
> The comment in the enum is misleading because it implies that the data
> has been freed which isn't necessarily the case. I'll update that.

Thanks for the clarification.

> 
> > From the previous patch, I understand it means "Realm has been
> > destroyed", but I'm not sure what exactly "Realm" refers to here.
> > 
> > An RD undelegation failure still allows the transition to DEAD, while a
> > root RTT undelegation failure leaves the state in DYING. Is that
> > distinction intentional?
> 
> Not specifically, although undelegation failure means that the teardown
> hasn't completed. There isn't much functional difference between the two
> states DEAD and DYING - mostly it provides an indication of incomplete
> teardown which can be handy for debugging, but has no functional effect.

Understood. The patch looks good to me, so:

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei
