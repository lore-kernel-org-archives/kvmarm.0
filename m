Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218372;
	b=sqFbbjKMGe51hXF6HaptslC2ahEiljbrWxB4EFXhyGPv3skAQw4voqCxh3kAXUktj7cW
	 4IJpu875AHkwYgofZBWO5x28N786nyaTugv1nN2/WdiDlHyrcGZdWE3HekxmVAXKwKNr5
	 1/+jTXH6w+8xcurBheO/iQexLg7ozqNriIJaJyhYNhjsaXqMrk8PK4x6DIWqwPQqdbbsG
	 GpZ2bBTcZNONevDJM+TKMw0rbKjurvmOM7bprrPX6L+srQ1Nj7T7AooqbdsLYeKREiU5W
	 5qQQRK/Bi49W/WTyRojODIE5tJ8uspZAAQeIntV09HIsiFNCTK+Ra4hTNdpFec4UWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TvCqPkqJ0CNdjACTHpGpKmcuAqDOtaE8xk/EX4Hvzgo=;
	b=jhq0e6xMuuvtVYArVIDdbJ7wdpeyBHEoHKNQv4bP5JsPCEqKibX3aq1qVU4s+h0yZiwL
	 Kw9vo1JvgCWk8fP3blkAZlvxQ6WWLvB3kwjbEejP9SvMsDqH6B0Ewf9lCIW997XveMKby
	 VuDp0qYauyJP4CMaB52XZRx9jAXc4ew5G8QEVf4zpt+Z1OGFLSVvnun+tMTbdVV6+XqBd
	 Th+PCZzbeOnv09Zwr9iC3UNP5SuVU2u6zvXCdvTySKlxEVwELt2Qg80KvC8F7tKOoRpNG
	 dSkjgfzcCmuMMDyqmAbEr4KPGqQKS6U4gr2yBbeg4bqoD7IKUSa4OedhErUxd5qkT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=I3NFq3sZ;
	arc=none smtp.remote-ip=207.54.90.49
Received: from esa3.hc1455-7.c3s2.iphmx.com (esa3.hc1455-7.c3s2.iphmx.com [207.54.90.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACB5606A327;
	Mon, 14 Dec 2026 03:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACB5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=I3NFq3sZ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797218381; x=1828754381;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=EfjCI/n4ZgnR93k+V6Rpf9ThMhRLg4SAVazfnfqh1iE=;
  b=I3NFq3sZSYo067qR+193c3xuBPBwhSNuVJlC4kTxfV777wERgiggio/y
   0efn2nMbUXdK4blKqASRF5/1T7cP7VpCPt0UDyxeBsJDRwDlTzOm4xZ1A
   n8w0QCDfV8PT/S02X56OAaUSx3e+6qiNeONg9HX0BO9PewxFRH41PYA2H
   9HxeOMyCNfjMrRV6I/c8IsSGO+wuwkK+Mihu5P9ncDsoPxpO1BxjA5ZY0
   pJKpJkdbOpO01HcZofX723KMXo/MYKvB5l45lPcxTABuxF32ZwoPfsJeQ
   K/DFnLmUK9OAdzsDvIYcKwp4R/1KwkunSNYS9pOoE0s7kf48zvodcIk5J
   g==;
X-CSE-ConnectionGUID: /8e3sv9fTIiojGVBCjfJ1w==
X-CSE-MsgGUID: evKRT6pUTG6apdMAgU8r8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="265234797"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="265234797"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:19:34 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 71BDF1C00086;
	Mon, 14 Dec 2026 03:19:24 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 2A59E1000082;
	Mon, 14 Dec 2026 03:19:24 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id A9A5C40433D;
	Mon, 14 Dec 2026 03:19:16 +0000 (UTC)
Date: Mon, 14 Dec 2026 12:19:17 +0900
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
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <ax9J7bMhlX_y8Mn8@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-7-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-7-steven.price@arm.com>

Hi Steve,

I have some questions on realm_destroy_rtt_level(). I'm still getting
familiar with this series, so apologies if I've misunderstood anything.

On 12/10 11:07, Steven Price wrote:
> [...]
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (unsigned long addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {

Can either of these conditions ever be true?

The initial call covers the entire IPA space, and both start and end are
aligned to kvm_granule_size(realm->start_level). Recursive calls also
cover an entire parent entry, and the top address returned by
RMI_RTT_DESTROY should preserve the required alignment.

Could we check that end is aligned as well as start on entry and drop
this partial-range handling?

> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			if (next_addr >= end)
> +				break;
> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;
> +		case RMI_ERROR_RTT:
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA space,
> +			 * after everything is unmapped. Also we descend down
> +			 * only if we cannot destroy a top level RTT. Thus RMM
> +			 * must be able to walk to the requested level. e.g., a
> +			 * block mapping exists at L1 or L2.
> +			 */
> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
> +				return -EBUSY;

Can a shared block mapping still be present here?
kvm_realm_unmap_stage2_all() only unmaps private mappings.

Consider an L2 RTT with an RTTE_MAPPED_NS block entry followed by an
RTTE_TABLE pointing to an L3 RTT. The table entry keeps the L2 RTT live,
so we recurse to level 3. When we call RMI_RTT_DESTROY at the IPA of the
block, the walk finds a block rather than a table at L2.

As I read A5.6.8, RTTE_MAPPED_NS is a live RTTE even though it does
not keep the containing RTT live. I would therefore expect RMI_ERROR_RTT
with level 2 and top == addr, causing the WARN_ON() above.

Does it make sense to skip such shared block mappings here and continue
looking for child RTTs?

Thanks,
Kohei

> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr = ALIGN(addr + 1, map_size);
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      next_addr);
> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed, retry at this
> +			 * level.
> +			 */
> +			next_addr = addr;
> +			break;
> +		default:
> +			WARN_ON(1);
> +			return -ENXIO;
> +		}
> +	}
> +
> +	return 0;
> +}
