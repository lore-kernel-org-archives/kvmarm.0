Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022215;
	b=KQfybM9AYNDvPn140Mv59LAuW9ocZYAx1JqlmaNMhqCK9nMrWuGbqVtPxVUdjP8c984a
	 2Oy2YnKvM9DEwqvYQhSYnugmjnZ22gmrxeI6e0uyDKn1iWlj8fiHnwpCpCMen2pAauHtj
	 83wClCavPIP9QAVmWqhHHR0UKSlL6bl8F4w7tEtcCXdUM4lq7unftKL3KjWNb1XDFIF+I
	 p5aKTUVbeOK9EEgFK3eQDk56rldwaV2G2cp2paIjZ89tkfTAH5aIGBxJDwBa4d/1t1sEi
	 QBlYjFtlOwAuy4ro3lvsBr7bPiDeCPI8XaDX96emhG5YzuPWosU/a+a4GxYwmcporRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022215;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=kcGwJz8g0kMUrOHSs5YupJiKKkdy/QZ1H0U3B1h93nY=;
	b=zGHEAXaIvNrFwEE8EV/xPRoXIgmmk+MlVmTgoc6gQlWNAIijglLX+lV8PIFjYhnqI3qW
	 uar5tZ2lSBzzVGFrw8CM7dGJKU9TeHjHjOz8lfF2BiFuRE7qmtsafH2Cn+qZuXM3FA2Ff
	 o/1tRa3I3loZKpkFrLruSjB0zc4yoCVFfFU0oZKKZN6NZuchCwB1ISY1VyDsDZDr2DFpe
	 nROy4DQRVyIWDYwuzhM57KQwh2cTHIryUjh71BemC904yYA+8p6x30lDQ4VC9h/nU97nB
	 ptEEUUbDGij+UG53A2KJTvVqO8mzqJFQn4COMwAlZJYxriOc9aP9G6yuiaqfcsl7pEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwxO9XqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DEB606A31A;
	Wed, 23 Dec 2026 10:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwxO9XqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DA951F000D9;
	Wed, 23 Dec 2026 10:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022215;
	bh=kcGwJz8g0kMUrOHSs5YupJiKKkdy/QZ1H0U3B1h93nY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FwxO9XqXjQeuZiFMaakYrzqfD0pID7qqZ3sBnau5gnJiE87CJUprW3oGQ7vnKtQ6c
	 /b3XmZGtvxxKYMECIslFy2od01YwF+Dg48+GeocwWI+RC+O2yQ1kjTjI1spncn63ec
	 SKbtyzQwTR+5EAdNzCSvsGl3SjsxTExFlb0/i7GK2IEAS0FX2/gIPxQW/2neMVNycq
	 7NCn6sSlNlF+8CkQhDoEXb9FGBFdTUHWKvka6frS/gW5wwOe/PCmcti4Zg3dHL8qwk
	 Qq3zu1tA2k+SC0a5UlT6UkU4EDu7agAwEo0qzXLLQ0gCn7QDb0YddypyR36oSPzUMF
	 2YSCoFmVM8HPA==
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
Subject: Re: [PATCH v12 36/37] dma-buf: system_heap: Allocate shared buffers
 using CoCo shared memory allocator
In-Reply-To: <sashiko-outbox-274562@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-37-aneesh.kumar@kernel.org>
 <sashiko-outbox-274562@kernel.org>
Date: Wed, 23 Dec 2026 16:06:41 +0530
Message-ID: <yq5atsk4jnba.fsf@kernel.org>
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


 [ ... 65 lines skipped ... ] 

>
>> @@ -439,12 +429,14 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>>  			goto free_buffer;
>>  		}
>>  
>> -		page = alloc_largest_available(size_remaining, max_order);
>> +		page = alloc_largest_available(size_remaining, max_order,
>> +					       cc_shared);
>>  		if (!page)
>>  			goto free_buffer;
>>  
>>  		list_add_tail(&page->lru, &pages);
>> -		size_remaining -= page_size(page);
>> +		/* Sharing-granule rounding can exceed the remaining buffer length. */
>> +		size_remaining -= min(size_remaining, page_size(page));
>>  		max_order = compound_order(page);
>>  		i++;
>>  	}
>
> [Severity: Low]
> Does setting max_order from compound_order(page) defeat the order-fallback
> latch when the sharing granule is larger than PAGE_SIZE?
>
> On a 64 KiB sharing-granule system with 4 KiB pages, when orders 8 and 4
> fail under fragmentation with HIGH_ORDER_GFP and order 0 succeeds with
> LOW_ORDER_GFP, alloc_cc_shared() returns an order-4 compound page.  That
> leaves max_order at 4 instead of 0, so every remaining chunk retries the
> failing HIGH_ORDER_GFP order-4 attempt before falling back to
> LOW_ORDER_GFP.  On a platform with a sharing granule of 1 MiB or larger,
> orders[0] and orders[1] also round to the same order with identical
> HIGH_ORDER_GFP flags and repeat on every chunk, contradicting the comment
> in alloc_largest_available().
>
> Latching max_order to the orders[] entry that succeeded rather than
> compound_order(page) would preserve the fallback behavior.
>

Updated as

 static struct page *alloc_largest_available(unsigned long size,
-		unsigned int max_order, bool cc_shared)
+		unsigned int *max_order, bool cc_shared)
 {
 	struct page *page;
 	int i;
@@ -368,7 +371,7 @@ static struct page *alloc_largest_available(unsigned long size,
 	for (i = 0; i < NUM_ORDERS; i++) {
 		if (size <  (PAGE_SIZE << orders[i]))
 			continue;
-		if (max_order < orders[i])
+		if (*max_order < orders[i])
 			continue;
 		flags = order_flags[i];
 		if (mem_accounting)
@@ -381,8 +384,14 @@ static struct page *alloc_largest_available(unsigned long size,
 		 * does not set __GFP_NORETRY.
 		 */
 		page = system_heap_alloc_order(orders[i], flags, cc_shared);
+		if (IS_ERR(page))
+			return page;
+
 		if (!page)
 			continue;
+
+		/* Keep the requested order, independent of allocator rounding. */
+		*max_order = orders[i];
 		return page;
 	}
 	return NULL;
@@ -429,15 +438,19 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 			goto free_buffer;
 		}
 
-		page = alloc_largest_available(size_remaining, max_order,
+		page = alloc_largest_available(size_remaining, &max_order,
 					       cc_shared);
+		if (IS_ERR(page)) {
+			ret = PTR_ERR(page);
+			goto free_buffer;
+		}
+
 		if (!page)
 			goto free_buffer;
 
 		list_add_tail(&page->lru, &pages);
 		/* Sharing-granule rounding can exceed the remaining buffer length. */
 		size_remaining -= min(size_remaining, page_size(page));
-		max_order = compound_order(page);
 		i++;
 	}
 


