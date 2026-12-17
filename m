Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486488;
	b=ID5UZDgP8DHgPJEjuuW6Iz34Kj7fKmzP1oU3alwKRDDi5PMqvs+id4PXcKkzPmzd/fiF
	 lJwW0Om1lw6irUAUWj5EwLk/lhVIKllkLKmxLNDlw2j55lbOVRrztMD7Sf5FXayIXBfO9
	 31zHj+tshPzUPfYd7zWWBjVx8gy77+W63xg0WRFYmqlU9IDIfkKGC/tPDbc74xXwgiP6L
	 0aE4/KlnF/L4vP8LWCLFLgbmX0MXsmY9cKMB8A7/qDhMQFy09R4SIFl6LcdiNatE+iy4N
	 ZHYAfIYaxJwPIx1umQHAVUMoqOrLBvtZu4/YYL+JKpbAL2SdQUwJhjN5xuxwcfk+DQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y6rN/RPO+5wrye+lVpslbWz5WEiMUq2R+XHkY/a3zWI=;
	b=nLDT5bHrEfOWBLKl3U3jU4uyW3fP6VIQ/ppKsjyQOi2zQDgeC6PsSIobnHhbvQlwCu65
	 9AVqVDO8lSrKGxqXbdfYmB/uD1Ccx7C5UvjSFoDkwKAvxBoiYSVGn+8epL7EpXBCuB7f3
	 It6Gg3JwCJKQLeRm7yp23YCwzlNfGVBHgSxHHr9izqaRK/1XP1GLB1Cu4s3UY/EBuoD3I
	 UG4466HbGZeNujQXE8IdQJgN4wI3OzWFeuPRTnxH7AUIlWrgT6EOET9jtD6J2Cmq4hSbG
	 hIfKokMHG1cTSIDZrjS7yOsmT+De7xYdQw2hdDCqx/o7dK7RP2TIjqXASVDqJkpVt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKlIJ18Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9274606A320
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKlIJ18Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F8071F01567;
	Thu, 17 Dec 2026 05:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486488;
	bh=y6rN/RPO+5wrye+lVpslbWz5WEiMUq2R+XHkY/a3zWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JKlIJ18YDHYoduL8+qC5171Lyr4Ev0waIMTwAfduR4bUHzX8JzKuMPDOmY1Wza9PD
	 Os5IY7RP4/P3erNhFJ2Ov3zP58OV5aRGcJtR8gZPH2Jc19PADXG74jh7egoZrY7ESZ
	 HpeL0gKJZxYSGOJoiGR9YS0yr1RIyhTKV1dL2090jIgkT1bdBmnOGcuHSRMwWRe2cW
	 PdC6nMtx0egSJPXa9XylYj+SLbVCzbYc8ok1tOXfFUOstryKsdNDvhH7DbmgKc3RFj
	 0+/s3e8xmB1H4yYyBmTUg7JjTdu4xsqvQ+asgqTMcMMCDon0WkPhQzxJcJUxlwlHTR
	 0XGgh4N5Vo22Q==
Message-ID: <sashiko-outbox-274555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 29/37] swiotlb: Use the shared allocator for dynamic
 pools
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-30-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-30-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] swiotlb: total_used underflow on transient pool unmap after
  slab rounding
- [Medium] swiotlb: CoCo shared transition and leak risk before
  phys_limit check
- [Medium] swiotlb: wasted memset and slot init on expanded transient
  pools
--

commit 243fda3a03a223a9e4f8e1a92f9d7a491d456708
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Use the shared allocator for dynamic pools

This commit switches dynamic SWIOTLB pool allocations to use
alloc_cc_shared() and free_cc_shared() for shared memory, and returns the
actual allocation size from swiotlb_alloc_tlb() so swiotlb_alloc_pool() can
use the rounded-up capacity.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 786954bc5e6a6..14c5ecfad1dc2 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c

[ ... ]

>  static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
> -		u64 phys_limit, unsigned long attrs)
> +		u64 phys_limit, unsigned long attrs, size_t *alloc_size)
>  {
> -	unsigned int order =3D get_order(bytes);
>  	bool cc_shared =3D attrs & __DMA_ATTR_ALLOC_CC_SHARED;
> +	unsigned int order =3D get_order(bytes);
>  	struct page *page;
>  	phys_addr_t paddr;
>  	void *vaddr;
> =20
> -	page =3D alloc_pages(gfp, order);
> -	if (!page)
> -		return NULL;
> +	if (cc_shared) {
> +		vaddr =3D alloc_cc_shared(gfp, bytes);
> +		if (!vaddr)
> +			return NULL;
> +
> +		page =3D virt_to_page(vaddr);
> +		bytes =3D cc_shared_alloc_size(vaddr);
> +	} else {
> +		page =3D alloc_pages(gfp, order);
> +		if (!page)
> +			return NULL;
> +
> +		bytes =3D PAGE_SIZE << order;
> +	}
> =20
>  	paddr =3D page_to_phys(page);
> -	if (paddr + bytes - 1 > phys_limit) {
> -		__free_pages(page, order);
> +	if (paddr > phys_limit || bytes - 1 > phys_limit - paddr) {
> +		if (cc_shared)
> +			free_cc_shared(vaddr);
> +		else
> +			__free_pages(page, order);
> +
>  		return ERR_PTR(-EAGAIN);
>  	}

[Severity: Medium]
Does calling alloc_cc_shared() before checking phys_limit cause wasted
shared/private transitions and risk leaking pages on retry?

Previously, alloc_dma_pages() checked phys_limit on private pages and freed
out-of-range allocations directly with __free_pages(), only calling
set_memory_decrypted() once a valid range was obtained.

When swiotlb_alloc_tlb() retries across zones on a confidential computing
guest (for example when CONFIG_ZONE_DMA32 is disabled or phys_limit falls
between zone boundaries), alloc_cc_shared() now transitions the multi-MB
buffer to shared memory (incurring hypercalls, direct-map splits, broadcast
TLB shootdowns, and zeroing) before checking phys_limit.

If the allocation lands above phys_limit, free_cc_shared() has to convert
the pages back via cc_make_private(), and if that conversion fails,
free_cc_shared() permanently leaks the rejected buffer.

[ ... ]

> @@ -865,7 +883,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct =
device *dev,
> =20
>  	tlb_size =3D nslabs << IO_TLB_SHIFT;
>  	while (!(tlb =3D swiotlb_alloc_tlb(dev, mem, tlb_size,
> -					 phys_limit, gfp, &tlb_vaddr))) {
> +					 phys_limit, gfp, &tlb_vaddr, &tlb_size))) {
>  		if (nslabs <=3D minslabs)
>  			goto error_tlb;
>  		nslabs =3D ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
> @@ -873,6 +891,8 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct =
device *dev,
>  		tlb_size =3D nslabs << IO_TLB_SHIFT;
>  	}
> =20
> +	nslabs =3D tlb_size >> IO_TLB_SHIFT;

[Severity: Medium]
Can expanding nslabs to the full allocation size cause mem->total_used to
underflow when a transient pool is unmapped?

For non-cc_shared transient pools requested by swiotlb_find_slots(),
alloc_dma_pages() rounds *alloc_size up to PAGE_SIZE << order, making
pool->nslabs larger than nr_slots(alloc_size) whenever the bounce buffer is
not a power-of-two multiple of PAGE_SIZE (for example, a 2 KiB mapping on
4 KiB pages yields pool->nslabs of 2 instead of 1).

swiotlb_search_pool_area() only adds the requested nslots to
mem->total_used via inc_used_and_hiwater(), and the extra slabs in a
transient pool are never allocated.  On unmap, swiotlb_del_transient()
calls dec_used(dev->dma_io_tlb_mem, pool->nslabs), subtracting the inflated
pool->nslabs.

Once mem->total_used drops below zero, inc_used_and_hiwater_real() assigns
the negative count to unsigned long new_used, wrapping near ULONG_MAX and
permanently corrupting mem->used_hiwater and io_tlb_used in debugfs.
Keeping the requested nslabs for transient pools, or decrementing by
pool->areas[0].used in swiotlb_del_transient(), would avoid the underflow.

> +
>  	slot_order =3D get_order(array_size(sizeof(*pool->slots), nslabs));
>  	pool->slots =3D (struct io_tlb_slot *)
>  		__get_free_pages(gfp, slot_order);

[Severity: Medium]
Will expanding nslabs for single-use transient pools add unnecessary slot
initialization and memset() overhead on the GFP_NOWAIT fallback path?

When swiotlb_find_slots() falls back to a transient pool for a
non-cc_shared mapping whose size is not a power-of-two multiple of
PAGE_SIZE, swiotlb_init_io_tlb_pool() now initializes all rounded-up
pool->slots entries and synchronously zeroes the full nslabs << IO_TLB_SHIFT
buffer with memset() in GFP_NOWAIT DMA mapping context (up to 64 KiB
instead of 2 KiB on 64 KiB page kernels).

Because transient pools are attached only to dev->dma_io_tlb_pools for that
single bounce buffer and freed on unmap, none of the extra slabs can ever
be reused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D29
