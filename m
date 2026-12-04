Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399319;
	b=VFJArfsrnq1TzqA6DTCe2T2Ryd5hzBoLmcEN6OLDIPmC70WZPa8QNGfYmoYl5PN1zvRu
	 W6WJDDLCea09EvmRTWUw7zo7mueoU8pYXBdiNITt1sCFhY7ZNNBB3dbzI1dJ8GgFjwrGC
	 HOgN+JVx8L5v+g1udZEnRSasdwQFh+YY7M4z2ct/8295fW9Uuzaj5IkYy0B+C725kCO6k
	 KELjlJoOBYcRD6XYVKZ4lA8GpN1wNzjG14cihwkfoK1tQNiUvpYi/Ten7ddNy6b6xToB2
	 qXTDZSTtDY/knZkb3SL/PIXbEdP/Ell3DrELCSupaI6Yscn/cpmngHsbxcGclR2udMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399319;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uBj7eCGjGn4//xa74lcHI8qOMbRpdBp8T15iAtz9J1Q=;
	b=l90iELXxpVIsTpl9TwItYTLb6Yni2MtNXxgqHI0eMWwPS1JhkQvorVH+acVJFU6wnadS
	 W6piOLNwpZm6FvaLEP3lJW3b6zAw/NEWFcRjGsqNL56xk229Hz5/QPll+GxMWpLjE9pHr
	 G08FkyJfx3x/DR601J2SRXmuIIE19+yRfx2ODomp++16aOcObz2iJZ5/0SJu2qTuNApRw
	 iqB5OJN2QwylNcJyisGi19Rfrv7g3/F68hYMAFLd1yn/rmJbIRQNEcdyDzfQOMS9k4XFG
	 Sj12wjrS9hchA0bn573WjHGZ07yoZ1LzukYRW0sMrYidDYw3blqMzDy16jP6FZkj0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=pBy6ay1v;
	arc=none smtp.remote-ip=207.54.90.47
Received: from esa1.hc1455-7.c3s2.iphmx.com (esa1.hc1455-7.c3s2.iphmx.com [207.54.90.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7578D606A332;
	Fri,  4 Dec 2026 15:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7578D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=pBy6ay1v
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796399328; x=1827935328;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=x/mbMM4zy9J3i/xOWcX1iY/yojhmM5HRT8QuRTUG21U=;
  b=pBy6ay1vDqpWyCeSLEX7YMSn1Tk7yAVsJo4/9L2rorg407xKqqwfJHjy
   5NEERJK6gMHLzOGJdFDSMdHTEbSccPbSxlIVHUVZQRoodSS4p9nxcxaXB
   iJ46MNyZk8HC8g/1ZoXIkCVdTsHZbC6DlE2OcN3B2Zo6Xye5cAvYMEMfj
   ZKietDqix1UlLmMLBS3bh2b956ndomPW1vio/3hIXbSskbrhAmPOhscb4
   9FG8GhKWSYRMh6bSFq6AVJWzysC0P3jm4LhDO4qJ+HQei6ySyH7o5TwWc
   vMrfQFd+AW8UGb7KFenMyCwQj/PIJXwJ2eA1Iq5tp+cgncKsxC/3ga1X0
   w==;
X-CSE-ConnectionGUID: FKEPbQcpScGod8uV7cJSzA==
X-CSE-MsgGUID: o84lm+GDTvWozab6B2xcCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="264273849"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="264273849"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa1.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 00:48:40 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 6665682111A;
	Fri,  4 Dec 2026 15:48:31 +0000 (UTC)
Received: from az2nlsmom4.fujitsu.com (unknown [10.150.26.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 22AA618002DC;
	Fri,  4 Dec 2026 15:48:31 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.23.61])
	by az2nlsmom4.fujitsu.com (Postfix) with SMTP id DD31A202D4C8;
	Fri,  4 Dec 2026 15:48:22 +0000 (UTC)
Date: Sat, 5 Dec 2026 00:48:13 +0900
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
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
Message-ID: <axLf1Jx68TI9KPga@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-8-steven.price@arm.com>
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
In-Reply-To: <20261204115725.45272-8-steven.price@arm.com>

On 12/04 11:57, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
> ---
> Changes since v4:
> - Remove the Realm guest_memfd memslot change restriction; private
>   Realm faults now validate guest_memfd backing and attributes.
> - Split out private-memory support and drop the unused early
>   memslot validation hook.
> 
> Changes since v3:
> - Explain the arm64-wide in-place conversion effect and keep the
>   general IPA limit comment.
> 
> Changes since v1:
> - Preserve private mappings if KVM invalidates a Realm guest_memfd
>   slot before the prepare hook rejects its deletion.
> ---
>  arch/arm64/kvm/mmu.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 37adc20f0042..ce7cea447f58 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2860,11 +2860,13 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  				   enum kvm_mr_change change)
>  {
>  	hva_t hva, reg_end;
> +	gfn_t ipa_limit;
>  	int ret = 0;
>  
>  	if (kvm_vm_is_protected(kvm)) {
>  		/* Cannot modify memslots once a pVM has run. */
> -		if (pkvm_hyp_vm_is_created(kvm) &&
> +		if (kvm->arch.vm_flavor == VM_PROTECTED_PKVM &&
> +		    pkvm_hyp_vm_is_created(kvm) &&
>  		    (change == KVM_MR_DELETE || change == KVM_MR_MOVE)) {
>  			return -EPERM;
>  		}
> @@ -2881,9 +2883,14 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  
>  	/*
>  	 * Prevent userspace from creating a memory region outside of the IPA
> -	 * space addressable by the KVM guest IPA space.
> +	 * space addressable by the KVM guest IPA space. Realm shared IPAs alias
> +	 * the corresponding private IPAs, so Realm memslots must reside entirely
> +	 * in the lower half of that space.
>  	 */
> -	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
> +	ipa_limit = kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT;

Not a big deal, but if you resend this series, how about renaming
ipa_limit to gfn_limit? The current name is a bit confusing to me
because the value is GFNs rather than bytes.

Thanks,
Kohei

> +	if (kvm_vm_is_realm(kvm))
> +		ipa_limit >>= 1;
> +	if (new->base_gfn + new->npages > ipa_limit)
>  		return -EFAULT;
>  
>  	/*
> -- 
> 2.43.0
> 
