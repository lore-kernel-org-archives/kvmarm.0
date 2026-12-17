Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486486;
	b=ukdqGsgLwCPVTSgrN8zt9IHOJuSMr8ifXMKJTsH4FK1pZAXSk4V+2kwFvDKsj9U0hUtN
	 oczRkP7NcAPFljvogezEdmw7BN/fhuIRfL7J+qgZv/4scOmCFaVSc9nP5lqjhuVv1qy9H
	 wiWdjtV7LMWFdLoJNPnLUTpS0SB2FDhtXdsZ8UPdhq2I3WnqRCUhgRuSuqqxPHRSxlBgg
	 seolpvh+Tcocv2zAUwV7a6ZH8Jj608FeSNl144Yej5ykyHCnov2ei4Ta2eMMVapHll0lM
	 RHHBfeRs/4sYMD8cZQ0tmUJ6t0V6tBDzf7m/vpvkJ4GLJ6pGqsno94rvwxu+U5fD2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PhOPVvNe74w3ywKW6M3A1qHRtygLbs426PlKXWohBa8=;
	b=ALeS50AtW7Djk/J2WThI0rXkTzqpM/cYMtLyzhDWKN7/ptkMidu5fcW4+aWgQscvUTbN
	 y1FVv3UYWnP7RtsKct0JdlXJD6k2r5wREJwPhhnTF1AvV0+0eNn9LMRWySLL5SP3wRKmB
	 M9Y5QLmFBehVcAyCuvVDesYjRvbnB4ODXXPZMSKPbqPUsBWTompKQ5pPGoT9Zc4+6Ug9Y
	 oh7CXQv4Cs74agDWMAzv/lOIB5T5msmC60SZfa+9ck3gnZ6j9PZjWj83+f0uI47dhFUhE
	 jnipxcR7PYY3N0b6JASkutLhaijtTAvG2LVZ7Vgnbe6d7D2qVSmWBIGmLJK+4G3gpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3pDbojm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B963F606A320
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3pDbojm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 162FC1F01567;
	Thu, 17 Dec 2026 05:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486486;
	bh=PhOPVvNe74w3ywKW6M3A1qHRtygLbs426PlKXWohBa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A3pDbojmX+F9BVMlTSDXp+QW0qB5LKCBwLrMB1Hsr9AFCyRTdM979djmA4b0IPNF1
	 KGPBnTM1ljZKDXi60WbhL9yRP54qdcLFVHjnMKfXmP473fAaYE8NTfU+DnV4XZWEHv
	 Fb38xUaH7TqPt7t4EeIslHwzDN8V4Ig3zZFXtV21VInLFkTnwnlYhi/oDsaiGMmy75
	 pY1WR2BlujnDzqDaOPDAnCXJtMQaGJq3brfWwVm5yb7azzJc+S4Rd+pmfDiGD4OSNz
	 ZnEydDccUNu4aDskNuavs8WV84RgPddolTUvOL6kc7ZEcHghbY1YW62Yt/fu9weKNP
	 zZxrmfpPk5MEQ==
Message-ID: <sashiko-outbox-274554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 28/37] dma-direct: Use CoCo shared allocation and
 release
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
In-Reply-To: <20261216053807.127524-29-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-29-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:48:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dma-direct: speculative CoCo conversions in
  __dma_direct_alloc_pages()
- [Medium] dma-direct: power-of-two rounding waste in
  __dma_direct_alloc_pages()
--

commit d5fc37d4320c0b42953550b222362a93d77a5e4a
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-direct: Use CoCo shared allocation and release

This commit switches dma-direct shared page allocations and frees to use
dma_alloc_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED and
alloc_cc_shared_node() / free_cc_shared(), removing the explicit
set_memory_decrypted() and set_memory_encrypted() calls from direct.c.

> diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
> index 16c3144004ad5..eb8612fa5b1cd 100644
> --- a/kernel/dma/direct.c
> +++ b/kernel/dma/direct.c

[ ... ]

> @@ -132,18 +117,28 @@ static struct page *__dma_direct_alloc_pages(struct=
 device *dev, size_t size,
>  	WARN_ON_ONCE(!PAGE_ALIGNED(size));
> =20
>  	gfp |=3D dma_direct_optimal_gfp_mask(dev, &phys_limit);
> -	page =3D dma_alloc_contiguous(dev, size, gfp, 0, NULL);
> +	page =3D dma_alloc_contiguous(dev, size, gfp, attrs, NULL);
>  	if (page) {
>  		if (dma_coherent_ok(dev, page_to_phys(page), size) &&
>  		    (allow_highmem || !PageHighMem(page)))
>  			return page;
> =20
> -		__dma_direct_free_pages(dev, page, size, 0);
> +		__dma_direct_free_pages(dev, page, size, attrs);
>  	}

[Severity: Medium]
Can passing __DMA_ATTR_ALLOC_CC_SHARED to dma_alloc_contiguous() here (and
calling alloc_cc_shared_node() in the retry loop below) trigger wasted
private/shared conversions before dma_coherent_ok() validates the address?

__dma_alloc_contiguous() tries dma_contiguous_default_area even when gfp
has GFP_DMA32 or GFP_DMA set.  When default CMA sits above 4 GB on x86_64,
a 32-bit or mask-restricted device with force_dma_unencrypted() converts
the CMA block to shared, rejects it, and converts it right back to private.

Each discarded attempt still runs vm_unmap_aliases(), cross-CPU
cpa_flush() IPIs, direct-map splits, and hypervisor calls, turning a
single conversion into three or more.

> -	while ((va =3D alloc_pages_exact_nid(node, size, gfp)) &&
> -	       !dma_coherent_ok(dev, virt_to_phys(va), size)) {
> -		free_pages_exact(va, size);
> +	for (;;) {
> +		if (shared)
> +			va =3D alloc_cc_shared_node(node, gfp, size);
> +		else
> +			va =3D alloc_pages_exact_nid(node, size, gfp);

[Severity: Medium]
Does switching the shared buddy fallback to alloc_cc_shared_node() regress
commit 641a9b9cc697 ("dma-mapping: use exact allocation for DMA pages")
for non-power-of-two allocations?

alloc_cc_shared_node() allocates a compound block of PAGE_SIZE <<
get_order(size) without returning unused tail pages, and converts and
zeroes the full power-of-two range (with free_cc_shared() converting the
same range back).

For non-power-of-two allocations hitting the buddy fallback (such as with
CONFIG_DMA_CMA disabled), this wastes up to nearly 2x memory and
conversion work.  On x86, rounding a 33-page request to 64 pages also
crosses tlb_single_page_flush_ceiling into a full flush_tlb_all().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D28
