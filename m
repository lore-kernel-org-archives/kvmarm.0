Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486484;
	b=wTaTEbmeaP3FOPuBb+ZzsUWCGfB0ug0bFjmDulkBqHB++UBLicbcjHeyCMMU83WYCanP
	 0jAo2FV3D0J0OeBTrwaMJTRgwPGsb7HOkeHLQtZJaJE7X6OSslx2V1bh9Jnsedv4f1kru
	 Wf+pqfl4P6Ua+MHhFxF/lSbSiGSOy4klft3jsToMHvDooX4Tkjss5ZFU4uFKqU18xPO9b
	 ArAPRTegFp/375+RKhfyiBsehLL9K0Ube95Zy1uDUZ3uEV8mWVXMF37VXSZ+AjIJRN6NH
	 pLSo3OS82xAezxtkaUBaYznJ7GNwpnqGE+jAVvVhooXta1ed+bCb2UVOVFvTlPBPAXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SskrEHyIjj77ys+43ZsbseflKaDbL4Kq3vxwjJaFpfE=;
	b=AnzcO6iCNMvTDAfNPqDf8gOuG63TWUF2ifGyp549DSaw5wAEkCPSaG26XrVwYgC3wHfA
	 X2t36mNj+6p725oKqcHhIQCuPO/LyUum6JabD67eHPW9Af6ECXRU6ZmEeBJ+c3bMJJLbG
	 df7ZN7+Zbfkgsz3ZOtDraGRWA0mT/Y90LHBllcF+rz3x2OhSF+uDxmSYCCrZLz7+JkFW6
	 vHae/8ni1VlWV3tNQ7esV8C73NBXiKaCujkg17bSmRlW6x/k7sTZ6UogyIuLzOCiaYRGa
	 DOXl7Mp5DvEQG2YpAKt6MNcYwrsK+dRWwSeDpEGaSyegNM7ee/CZOUfvvQ4g+Touzlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URH1Z3Ld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF686606A320
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URH1Z3Ld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1809C1F01567;
	Thu, 17 Dec 2026 05:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486484;
	bh=SskrEHyIjj77ys+43ZsbseflKaDbL4Kq3vxwjJaFpfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=URH1Z3LdvxHY1kDNdd1dt+LXSPjF5WrSmqcO0qvIEGBK2upKkMdvHYzvADn4ZpHP+
	 MIVStded0l2IAbW4G48EBuPcSHU8knkXVAofus5c3HsCZPxxq19RH/DAvquuVrItGt
	 TWBhZyt15e0nCJ9wCRF002UPLOjbl9SMv9pKaboKlfGVxnE1JMltTy5OuMRe9vxJH3
	 GUGhY/2eO5QcFtFEw1uYtvHA8D3ZIOrD72gcUyxourzwik2w6ke8mriAknyeMg+Au/
	 ++CFUco9NC5Ni/HF+uOI83iO9zzJYctjL3VhVgCRjXBhJdFOHah3/TZreeqXN1VvFY
	 AIOa3Bs6CV45Q==
Message-ID: <sashiko-outbox-274551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 25/37] dma-pool: Use CoCo shared allocation helpers
 for atomic pools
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
In-Reply-To: <20261216053807.127524-26-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-26-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:48:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dma-pool: atomic_pool_expand() cascades leaks on
  cc_make_shared() failure
- [Medium] dma-pool: redundant granule-rounded retries in
  atomic_pool_expand()
--

commit 06fd4509eeca05c7aa9c59eb01fcc011bc49674b
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-pool: Use CoCo shared allocation helpers for atomic pools

This commit switches atomic DMA pool expansion to use dma_alloc_contiguous()
with __DMA_ATTR_ALLOC_CC_SHARED and alloc_cc_shared() for shared pools,
tracking the actual allocated size for remapping, pool registration, and
accounting.

> diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
> index 088149b991035..372183bde4451 100644
> --- a/kernel/dma/pool.c
> +++ b/kernel/dma/pool.c

[ ... ]

> @@ -82,46 +82,68 @@ static bool cma_in_zone(gfp_t gfp)
>  	return true;
>  }
> =20
> +static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_po=
ol,
> +		unsigned int order, gfp_t gfp, bool *from_cma, size_t *alloc_size)
> +{
> +	size_t size =3D PAGE_SIZE << order;
> +	unsigned long attrs =3D 0;
> +	struct page *page;
> +	void *addr;
> +
> +	*from_cma =3D false;
> +
> +	if (dma_pool->cc_shared)
> +		attrs =3D __DMA_ATTR_ALLOC_CC_SHARED;
> +
> +	if (cma_in_zone(gfp)) {
> +		page =3D dma_alloc_contiguous(NULL, size, gfp, attrs, &size);
> +		if (page) {
> +			*from_cma =3D true;
> +			*alloc_size =3D size;
> +			return page;
> +		}
> +	}
> +
> +	if (dma_pool->cc_shared) {
> +		addr =3D alloc_cc_shared(gfp | __GFP_NOWARN, size);
> +		if (!addr)
> +			return NULL;
> +
> +		*alloc_size =3D cc_shared_alloc_size(addr);
> +		return virt_to_page(addr);
> +	}

[Severity: Medium]
Can this cascade into leaking multiple CMA and buddy blocks when
cc_make_shared() fails?

Both __dma_alloc_shared_contiguous() and alloc_cc_shared_node() leak
pages and return NULL on cc_make_shared() failure, making it look like
allocation failure.  A failed CMA conversion falls through to
alloc_cc_shared(), and atomic_pool_expand() retries both down to order 0.

That leaks up to 2 * (order + 1) blocks per expansion instead of one,
and __dma_alloc_from_pool() keeps re-scheduling atomic_pool_work while
gen_pool_avail(pool) < atomic_pool_size.  Distinguishing conversion
failure from allocation failure would let the loop stop after the first.

[ ... ]

>  	/* Cannot allocate larger than MAX_PAGE_ORDER */
>  	order =3D min(get_order(pool_size), MAX_PAGE_ORDER);
> =20
>  	do {
> -		pool_size =3D 1 << (PAGE_SHIFT + order);
> -		if (cma_in_zone(gfp))
> -			page =3D dma_alloc_from_contiguous(NULL, 1 << order,
> -							 order, 0, false);
> -		if (!page)
> -			page =3D alloc_pages(gfp | __GFP_NOWARN, order);
> +		page =3D atomic_pool_alloc_single(dma_pool, order, gfp, &from_cma,
> +						&pool_size);
>  	} while (!page && order-- > 0);

[Severity: Medium]
Should this loop stop at get_order(cc_shared_granule_size()) when
dma_pool->cc_shared is set?

When cc_shared_granule_size() exceeds PAGE_SIZE, cc_shared_round_size()
in both __dma_alloc_shared_contiguous() and alloc_cc_shared_node()
rounds smaller sizes back up to a full granule.  Every iteration below
the granule order then repeats the exact same failing allocation.

Under memory pressure, each extra retry re-runs CMA isolation under
cma->alloc_mutex and buddy direct reclaim on system_wq.  Clamping the
starting order and loop lower bound to get_order(cc_shared_granule_size())
for shared pools avoids these redundant retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D25
