Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021807;
	b=A6HDjMgung3p2ZQWJI0gcs+5rQOqzwV2GSrLtsH5AJmACo7UUCRSjkd+y4Ebk5TjyvxX
	 eAKSFfXF6hGZHWL0n++qfeqJapeXuicfBd83TT6jGv85EqytX7QEeRAwBSLe71I8tjpwj
	 aWjYcuEvVtsbSPhQhBCBS8KL5T16URfPsUrUK0xUMh/tiVEQ/iyI8tBEXMux6CmrdVyT6
	 hZJPwQ8/TiDoEI0jmrZGY3GXnp1M0rmz4sYmoagF7qsXXNzHmOy7LNCBo6RVwN9eXMgkx
	 Qm0iSvGtYbgPIAjB6pIdwrzahlKtLy3zeKR82pqab7812l7cmM7CwkHglUOD2+LDI3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021807;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=C7y/zd1aNBjIZGRDn/E6DvuELCr18stT9+fKStqHTuc=;
	b=Cr6PwBVBBsLIeSHtwhWSDqh1c7E9G60N6zbWEHNtiTnFJqQukzx4d3SwttTAxHdtab5m
	 +tj6ACjqZYII2QHjAd4Gguu4Lb/MwGoDluE8gA7AlZK6wMeOFqRvGHb1aaRbQQfne7vli
	 OkCKgzSPMCKHm31i+ZKmzQV2wuKFgpf1PzPHdUeWNcHQKCDBFiukehOUJADIwaWe0zx+V
	 KQWer7XsDaOU/HjrY+2NENG+lNdTLbeSxQZ6IYk8C0syBTZKtuM1JN40wQn4X4Y+TKbl8
	 KGFiVL8f31BKRg+wtIVW+7UfdIOfcU4NtkJS1+j9//jkqlr9o0UlUKR0ZDf3ruCanvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSdmrv4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9642F606A31A;
	Wed, 23 Dec 2026 10:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSdmrv4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2901F000DA;
	Wed, 23 Dec 2026 10:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021807;
	bh=C7y/zd1aNBjIZGRDn/E6DvuELCr18stT9+fKStqHTuc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WSdmrv4kqWvY5NB7ws4GouTZ7+Opvjrhw3xSPin6WWbnco9EB6zUHEH08a/qxhOBk
	 jmrcK92x2DVZv7BhenA1kKZllnzYELwvczubP9jS7u/0HFk2Kr4cymXIAcp2wxC6u8
	 +GgdLRYWqKz2Q+fvUgPYK5B63WnZVrTPPlMCsd2uROLufrExE8TR54gTfPzgZTqEs5
	 xjxu/PetgTNR5M98Ci23DMFh6tv9xrmXVzEPEamubBSL1Jre63TGxPJtBCgXUzQ4P4
	 Kyj2HO7nTAQ+L0V2/UbUY4AQcwBYVxrW3qN1k4y6sRbxHGapSjX18ARwqbMAxV83tW
	 mzFWbPgM/jSCQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	media-ci@linuxtv.org
Subject: Re: [PATCH v12 29/37] swiotlb: Use the shared allocator for dynamic
 pools
In-Reply-To: <sashiko-outbox-274555@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-30-aneesh.kumar@kernel.org>
 <sashiko-outbox-274555@kernel.org>
Date: Wed, 23 Dec 2026 15:59:53 +0530
Message-ID: <yq5awlp0jnmm.fsf@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:

 [ ... 89 lines skipped ... ] 

>> @@ -865,7 +883,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
>>  
>>  	tlb_size = nslabs << IO_TLB_SHIFT;
>>  	while (!(tlb = swiotlb_alloc_tlb(dev, mem, tlb_size,
>> -					 phys_limit, gfp, &tlb_vaddr))) {
>> +					 phys_limit, gfp, &tlb_vaddr, &tlb_size))) {
>>  		if (nslabs <= minslabs)
>>  			goto error_tlb;
>>  		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>> @@ -873,6 +891,8 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
>>  		tlb_size = nslabs << IO_TLB_SHIFT;
>>  	}
>>  
>> +	nslabs = tlb_size >> IO_TLB_SHIFT;
>
> [Severity: Medium]
> Can expanding nslabs to the full allocation size cause mem->total_used to
> underflow when a transient pool is unmapped?
>
> For non-cc_shared transient pools requested by swiotlb_find_slots(),
> alloc_dma_pages() rounds *alloc_size up to PAGE_SIZE << order, making
> pool->nslabs larger than nr_slots(alloc_size) whenever the bounce buffer is
> not a power-of-two multiple of PAGE_SIZE (for example, a 2 KiB mapping on
> 4 KiB pages yields pool->nslabs of 2 instead of 1).
>
> swiotlb_search_pool_area() only adds the requested nslots to
> mem->total_used via inc_used_and_hiwater(), and the extra slabs in a
> transient pool are never allocated.  On unmap, swiotlb_del_transient()
> calls dec_used(dev->dma_io_tlb_mem, pool->nslabs), subtracting the inflated
> pool->nslabs.
>
> Once mem->total_used drops below zero, inc_used_and_hiwater_real() assigns
> the negative count to unsigned long new_used, wrapping near ULONG_MAX and
> permanently corrupting mem->used_hiwater and io_tlb_used in debugfs.
> Keeping the requested nslabs for transient pools, or decrementing by
> pool->areas[0].used in swiotlb_del_transient(), would avoid the underflow.
>

Updated as 

modified    kernel/dma/swiotlb.c
@@ -1778,7 +1778,8 @@ static bool swiotlb_del_transient(struct device *dev, phys_addr_t tlb_addr,
 	if (!pool->transient)
 		return false;
 
-	dec_used(dev->dma_io_tlb_mem, pool->nslabs);
+	/* A transient pool has only one area. */
+	dec_used(dev->dma_io_tlb_mem, pool->areas[0].used);
 	swiotlb_del_pool(dev, pool);
 	dec_transient_used(dev->dma_io_tlb_mem, pool->nslabs);
 	return true;

