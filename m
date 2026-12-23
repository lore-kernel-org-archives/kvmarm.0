Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021117;
	b=iq8UIHp4tozjzdtLd7C79OAlF9dqqhIrPJifneBdTSZoRtdfdXoQnBEZjP7U2zM9QUh+
	 he15DPy+/4mD7VdPn6sG78Dl9f748prpoYOCAABAMRLKZ6G3MiLJxbLzyeqbnP0TrarhW
	 w9yb3485phZVJQxt0Kbt4SY9yCehwY70Efl0T5hdhAncfKRxrgSKIT2WR0yJyv74tPNeZ
	 CU0NWvr8JhenHrpyeRf9bMKVD9l5xamUdD+n75ol/1S8QuRAzeJOOpJViKhzqgYG0Y+Q+
	 DJTo2NraDJJenoGALfx+qvRyZELi3i023JuKL63vtbWml30AVIyfEjOFmHqHJWKTt1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021117;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=d8EI993Za5rXkM/U8Buq8LeZRUTSpYXy1Y20J9JABFY=;
	b=guYWVoliHasWl40oP1ccTvH/Zp3U75TjRUHlJP8FEEg/Ji8QtjLh/eUNEPPmjOeU0xwG
	 UlMidkQ042QzaBdS2PRQx6uArr40DykkWtT8HzSOqBMowVRJqbEfKea68CZ2YNx3HEggn
	 HM8u51k124pYWRiPaci14GfIkANmtrO8gIl+o+qwlcOxqsguVG0CEDVQQP3wSnMCIJcN7
	 YO1RjFjJFo7igp9X6q60LCa/MywdkKy2+smhtPpva6CsWDeYvRPvvLY6LuX5RNDeLvFbG
	 kBlBCVn1LQYPCxkr0enoHGcD1+X5Hbg4tqecPwgUTeKw/tf6E99O3XI6qztH8BZ6m8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V768TZZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B457606A31A;
	Wed, 23 Dec 2026 10:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V768TZZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06521F000D9;
	Wed, 23 Dec 2026 10:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021117;
	bh=d8EI993Za5rXkM/U8Buq8LeZRUTSpYXy1Y20J9JABFY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=V768TZZavxgoJnvt+jye/oRD8QoNWohY2ezOFtdAxGFbn9SqyBQ5wp95YIRJQzlkM
	 JPGYJQWwg9SD2AYMkpoNYGk8SmnyuyYqpeFXUKcjPRZSv/Rmx2HkaymU4BK+nYj3xY
	 uc7Z82qJAiu/iSyGAWB3G/rg1/4FcA8i5sn15Nyrb8I30tRWVxtUPzy/3esbzzmCMA
	 1Bev9ZdLnQVH7B3xxBvUdUlqIYPOmD+pMw3+9g4+ksf0ClWN4OvGPU+LO7Z4H48Bdv
	 +4QwRe/XFEvDvDIdJDpbbo5PJEqrhMlsKHHr+dPxNh8nJA/rmEQUBVGu7V8nKHJ2jE
	 pD5R208UKiYXw==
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
Subject: Re: [PATCH v12 21/37] dma-contiguous: Prepare allocation and free
 interfaces for shared memory
In-Reply-To: <sashiko-outbox-274547@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-22-aneesh.kumar@kernel.org>
 <sashiko-outbox-274547@kernel.org>
Date: Wed, 23 Dec 2026 15:48:22 +0530
Message-ID: <yq5azetwjo5t.fsf@kernel.org>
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

 [ ... 15 lines skipped ... ] 

>
>> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
>> index 90937dc7c627d..70fb55392e65b 100644
>> --- a/kernel/dma/contiguous.c
>> +++ b/kernel/dma/contiguous.c
>> @@ -366,7 +367,7 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
>>   * function.
>>   */
>>  struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
>> -				       unsigned int align, bool no_warn)
>> +		unsigned int align, unsigned long attrs, bool no_warn)
>>  {
>>  	if (align > CONFIG_CMA_ALIGNMENT)
>>  		align = CONFIG_CMA_ALIGNMENT;
>
> [Severity: Low]
> As reported by Jason Gunthorpe on v11 [1], does dma_alloc_from_contiguous()
> need the new attrs parameter at all?
>
> Later in this series, atomic pools in kernel/dma/pool.c move to
> dma_alloc_contiguous(), leaving no callers that pass a non-zero attrs to
> dma_alloc_from_contiguous().  The remaining call sites in
> arch/arm/mm/dma-mapping.c and kernel/kexec_file.c just pass 0.
>
> The follow-up patch also only enforces alignment and count for
> __DMA_ATTR_ALLOC_CC_SHARED here without converting pages to shared memory,
> and dma_release_from_contiguous() does not take attrs or convert them back.
> This contradicts the commit message and diverges from dma_alloc_contiguous().
>
> Dropping attrs from dma_alloc_from_contiguous() avoids the unused parameter,
> the API inconsistency, and the churn in unrelated callers.
>

I will drop the attrs argument in the next revision.

-aneesh
