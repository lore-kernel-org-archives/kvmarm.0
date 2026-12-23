Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022315;
	b=mBXXDdWqwvkWYUQvFdW4dyuFRaqDer444PU36EMQcNAb+YBZV02I3ae3J4EOTccjcwkT
	 6wOzsAYInQ37HEkNsASv9YfFwk71cVpv/UgUuSAR1KF1CIxuJLTWt7CdHkWjBPibZQeq4
	 axIcpQBKGRvf/4NagqHkKPowlWB9mTU7MLrrFW/uyEt06RK860b9/NdsRxokfOGnZH/Tj
	 I/cxQtlBOE1Tm4pOIyDp7HYeJL/h/ohRF2zRWxgpSl9p8cvlzrSBsMrs9S/3S8DAPjbuM
	 WMkByfGZPIM4VBzzxuc+5n8imyD9NuCMGqYuih+uxSXPpXdbJY8WlnLeYDLYC+VzqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022315;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=ZhC3LTt61vIdt1YLO/Q1h/hdJzJ6U5fpZ+qtMAhqzfA=;
	b=aCkTYxHi+9vaUkytj+lEcQnP92NUFMd1hialAjGi+jd+aI0gpztmRCz5/dD8T4kkjIb0
	 UCodMbU+7foXCCvRQxRW/QnuPGXMsZccnP61a3DelgORVer6TwmSKScujC4nCIoW3hEVD
	 I8TPbVRtw787pvXtczm2Rpn4af2EKpeiRmH5Sf+pZPmSseCRyv5jnllMD7G37OxNGcIlq
	 uxOGy+2GzOHd7kNIYbIwr201YOPD+CYEBbLwlRtIO6aB36N2vLgZ5QkITY3MOVmfkCJdG
	 dtdfQ8Skg4xdeHyfx7IOf58oQhRqLfOVq8Ud65ftZYTDLVVopuyejaQpkki1+IVuUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjyCBlSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CC7606A31A;
	Wed, 23 Dec 2026 10:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjyCBlSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417C01F000D9;
	Wed, 23 Dec 2026 10:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022315;
	bh=ZhC3LTt61vIdt1YLO/Q1h/hdJzJ6U5fpZ+qtMAhqzfA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=GjyCBlSrN4vBjVFU5bkn9TyS9rTjPjpG2b6uILU+qLTw5e4X9x/w0BoCK4NoZs9nZ
	 RkIASv2+JTtar68yvA76bCqSNRjnugCwloQLyY1zJKYZc/DefzRoY4zA08KRwwhhss
	 57a7+UA2Py7ptOVHczyD4KoR4ZFvkUJyn3pqa+3AgefQBeFELGCYghW2ifeenoCUYA
	 fnyYtfNh1YW4YYLY+iZEGUdhwKKttBmudSY/hNw44Wh1pMLWEOJjfhukCLFgYDw8FU
	 mysRKf3Z6CWD4N38Jqcd1m7gMmO8zvgpQf++rgKjnqb80zhON7Z6GYgJHlFgGJcXM/
	 UofAklboqY27Q==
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
Subject: Re: [PATCH v12 37/37] swiotlb: Make rounded early pool capacity
 allocatable
In-Reply-To: <sashiko-outbox-274563@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-38-aneesh.kumar@kernel.org>
 <sashiko-outbox-274563@kernel.org>
Date: Wed, 23 Dec 2026 16:08:21 +0530
Message-ID: <yq5aqzf8jn8i.fsf@kernel.org>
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
>> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
>> index 9df16ac47c44c..32908a559bcfc 100644
>> --- a/kernel/dma/swiotlb.c
>> +++ b/kernel/dma/swiotlb.c
>> @@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
>>  	return DIV_ROUND_UP(val, IO_TLB_SIZE);
>>  }
>>  
>> +static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
>> +{
>> +	unsigned long bytes = nslabs << IO_TLB_SHIFT;
>> +
>> +	bytes = ALIGN(bytes, cc_shared_granule_size());
>> +
>> +	return bytes >> IO_TLB_SHIFT;
>> +}
>
> [Severity: Medium]
> Can swiotlb_align_nslabs() overflow and wrap to 0, leading to a
> divide-by-zero panic during early boot?
>
> Neither the left shift nor ALIGN() checks for overflow.  On 32-bit
> kernels, passing swiotlb=2097024 on the command line causes
> swiotlb_adjust_nareas() to round default_nslabs up to 0x200000
> (1UL << 21), which wraps bytes and the returned slab count to 0.
>
> swiotlb_memblock_alloc() then passes 0 to memblock_alloc() or
> memblock_alloc_low(), which returns a non-NULL pointer because
> memblock_add_range() succeeds immediately when size is 0.
>
> swiotlb_init_remap() propagates alloc_nslabs = 0 into nslabs and gets
> nareas = 0 from limit_nareas().  swiotlb_init_io_tlb_pool() then
> triggers a divide-by-zero in nslabs / mem->nareas.
>
> Checking for overflow (or rejecting aligned_nslabs == 0 in
> swiotlb_memblock_alloc()) would prevent this.
>

Updated as

modified    kernel/dma/swiotlb.c
@@ -37,6 +37,7 @@
 #include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/pfn.h>
 #include <linux/rculist.h>
 #include <linux/scatterlist.h>
@@ -332,9 +333,13 @@ static inline unsigned long nr_slots(u64 val)
 
 static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
 {
-	unsigned long bytes = nslabs << IO_TLB_SHIFT;
-
-	bytes = ALIGN(bytes, cc_shared_granule_size());
+	size_t bytes;
+
+	if (check_shl_overflow(nslabs, IO_TLB_SHIFT, &bytes))
+		return 0;
+
+	if (cc_shared_round_size(bytes, &bytes))
+		return 0;
 
 	return bytes >> IO_TLB_SHIFT;
 }
@@ -450,6 +455,9 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	size_t bytes = aligned_nslabs << IO_TLB_SHIFT;
 	void *tlb;
 
+	if (!aligned_nslabs)
+		return NULL;
+
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
 	 * allow to pick a location everywhere for hypervisors with guest


