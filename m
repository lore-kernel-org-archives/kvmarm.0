Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.37.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212386;
	b=ywSDCHjVrq5J4lNFuqc0hU1hfQg/snAxTj4DNvMFTdEIOcew+KiVv+lXZZ5tjzL9P31x
	 a3BKLU7DMyTEGkwkVt740FRd12/rnbvtumicGz3csF8Zq1DnohMZ+bnta2x7u0wU75p42
	 5oe9MnhhkpLukTcIdce8EjDYEKLvEIr4hd+J0KNYpC9dlR8pJRr7TVxDHEUmu+o5DG5lt
	 +VNsfNlrrNglsepXcYV9NW2Al1CyOhKo/kHP0k7a3v5Pjapxe7aSNtaO+/c55XEpzD1kh
	 fkjz4oPLSVSbTAB/i2ocEqWUd8nAct1CTdCvhDcEpCBz+tpNqw7jazMRMuIbLfnZM+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212386;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=W49o+96P19EiYet+f2PwtfIz9e/qLPXcNQUSZk49qxg=;
	b=roY1IUqQLdP8RU6GL+Wn6qpt5zVfEoYZHBOLjTWgVsaL2aV/nwFuL1u5/l9hMhMJ25Vl
	 G1ErJhN0M6mHaSveQhBcidvp8Vk8n8bkUf3lpWubTsBnPvuDsxSzUMooj/IvJAPunb9fG
	 e6PuXLc8UZg4uMGbBdtG+I40pmBTWaZRdF+mAPsJOaluqT1uDwWdUaCMbSheqwyK3vhjm
	 dUvWJdme6MuevY1TytHCGlhA2x2z0UZYooVHG8Ks9EBjwBTDqfvY+DC/gRzgcrjQMRhCX
	 Im9NJIOpyOli0+QtaUAcjT2WoTHv6vzV4PV2yoD9lWZercUnyH+76bXixbqrcW96m2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=mw50OEwC;
	arc=none smtp.remote-ip=139.138.37.100
Received: from esa12.hc1455-7.c3s2.iphmx.com (esa12.hc1455-7.c3s2.iphmx.com [139.138.37.100])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314B3606A327;
	Mon, 14 Dec 2026 01:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314B3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=mw50OEwC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797212385; x=1828748385;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mE7xz5cqYltyIo2cCsD3jsXakRsSopNBkP/Di3sDGIU=;
  b=mw50OEwCkmf9XmL3xhMEnhyeKPOmFfNFIrpGZgj0p4z6iVlw6sFTvNG+
   kXf5zsezK5TWfRvD8EGKEtLpCJXeb1Y6bYO1HdT/8riwNiiacFq4U0O+b
   1Kl9F+ZNRkxyFoBbyBDKF7IJGxpX5noewfcX0xkFzYPe6ar2wIeE6C2VH
   9+YXHHdOlTKAGd5OPac6tu2mp5e64kXMPkLxBINXYoa7j1LWB9A1YilGi
   ecmkExEqu0MF/oyVwENsmQHFQ7gGK+F4slz6Lu6Btbtu7FjrEifctlP+L
   VkLmitHlUToKB7FMHbKjVEpT8/QR9wyyBUdLnO+ZsVN7brjkyXmI6FaNs
   w==;
X-CSE-ConnectionGUID: N17dvBqsTIiTqPz3Dp1Tdw==
X-CSE-MsgGUID: QW6jPbIkRoOYSjUun7FFsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="243024062"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="243024062"
Received: from gmgwnl01.global.fujitsu.com (HELO mgmgwnl01.global.fujitsu.com) ([52.143.17.124])
  by esa12.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:39:43 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mgmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id A772083AC;
	Mon, 14 Dec 2026 01:39:43 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 612A810001C2;
	Mon, 14 Dec 2026 01:39:43 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id A8A174041F3;
	Mon, 14 Dec 2026 01:39:35 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:39:36 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Message-ID: <ax9GfB2FzFtkRe9h@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-12-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Register the Realm stage-2 MMU operations now that the RMM mapping
> and unmapping helpers are available. Route unmapping through the
> RMM, and use the Realm-specific fault handler for Realm memory faults.
> 
> The RMM handles TLB invalidation when stage-2 mappings change, so
> the host has no separate TLB flush to perform. Realm stage-2 does
> not support access flags, including for shared IPAs.
> 
> Realm teardown destroys non-root RTTs through RMI, so the Realm
> stage-2 destruction callback frees only the root RTT pages.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

I have a few questions and comments below, but this looks good to me either way.
Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> [...]
> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>  
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {

How about adding a short comment above the WARN_ON_ONCE() explaining why
a stage-2 access flag fault is unexpected for Realms? That detail is
already in the commit message, so this might be considered redundant, but
it would be helpful for readers.

> +			ret = -EINVAL;

This is very minor, but is there any particular reason to return -EINVAL
here? If not, I think -EFAULT would be more consistent with the earlier
unsupported FSC handling.

> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;
