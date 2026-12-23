Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013759;
	b=QzfFh/luXsNsJhn/co8X5u0Ywl/ZiiQyzskr6ZRrPr/rqR7KFHo7nmB7lM7iaQwl9iiO
	 G3MGszwn9YA2cIlg26rzSz91YKkjIp0BNhLksHfj5LodTY09VT+wZGBaRDjXM2VVPlgtm
	 8Af6Is+6vWDPh6HtJfa50XEmWMW1uK4/xlu5opcje7kEdhIwOPi72+607ZU+PGw2DYHYp
	 9plhsmG/vQGV0q0JYTwaG1JNmBIZwI301unb6GSroymzR6XoLgL9cShm+/6k7EnDJhmG1
	 Gz2Jh3n912PHMGn/moMY/9CyNISwHyj1dFVwNcMxhTMfQxe2g+Cb1v4HB1YMJN2MriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013759;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=/RT8KL7MOnhmlY2Stn/jWNCAMfqLGg4Mb2im9qtt/9A=;
	b=ZuRDzaXOi2H/t27RSuzTCVYS+5lUWXzHarSbsWE8431resDG9YiHhrCK4UhaqMY23r2M
	 gS6PDFrSFugirhysyJ3jINuyugRba3b7jydxyVb87IUmNctYxXp6GO+zBLnpx2mnjs+KH
	 DtbFwve+0nfv3LKo7H8LSsdZlG5p8HuegmZhIzzniY/tpf0d+vQWjouTS92Q0c9qt/l4M
	 jvt0yWYsKVM8l3LnvwvtwwvmmBPBjsCIVHjguE4vWoH4cQ2WiCrWVq6WXiWIItY5CrjaI
	 yCglNtRpn+/tuL+KcB9OQYCTQPKDJdTimRccDIDGSggk9XWZCC+OuKzKTqGA9L4Sw8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouUIkTHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF90606A31A;
	Wed, 23 Dec 2026 08:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouUIkTHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5FB1F000D9;
	Wed, 23 Dec 2026 08:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013758;
	bh=/RT8KL7MOnhmlY2Stn/jWNCAMfqLGg4Mb2im9qtt/9A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ouUIkTHY9ofdUR8B0dWXsX/ztagfjnvsXveWjiL12LtbcIzuhDXe/zuDE9RjM6SyD
	 UvEZMwiHEcdUaqQ4M5R8G2Y8PtojzU6MZ+T9+RWlsVcZFhQ8c1HSAwqqxu+08F1aln
	 NzvmKCNfFhMnAyoRRoxHWkZsQ9hY4xRMU2J41FXGw27vcO2YT5NYI9SLXVQdJiedrF
	 js4odVgO+K+pE/4FZ9BoZ8l4EIK1PxGE3Xl73wF95P2HBDZ9jaV8thE4pRmmMSRBKC
	 zyH0y3614iF8IGYpqC5mZC4va7DDJP8gpdUz1M7r4rZpuSQuX0mA0YP3mnXh64plfs
	 2+1YZTHiO1Mbw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev, Marc Zyngier <maz@kernel.org>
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
Subject: Re: [PATCH v12 20/37] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
In-Reply-To: <sashiko-outbox-274546@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org>
Date: Wed, 23 Dec 2026 13:45:45 +0530
Message-ID: <yq5acxqsl8em.fsf@kernel.org>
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


 [ ... 142 lines skipped ... ] 

>
>> @@ -2270,21 +2243,20 @@ static void gic_reset_prop_table(void *va)
>>  
>>  static struct page *its_allocate_prop_table(gfp_t gfp_flags)
>>  {
>> -	struct page *prop_page;
>> +	void *addr;
>>  
>> -	prop_page = its_alloc_pages(gfp_flags,
>> -				    get_order(LPI_PROPBASE_SZ));
>> -	if (!prop_page)
>> +	addr = its_alloc(gfp_flags, get_order(LPI_PROPBASE_SZ));
>> +	if (!addr)
>>  		return NULL;
>>  
>> -	gic_reset_prop_table(page_address(prop_page));
>> +	gic_reset_prop_table(addr);
>>  
>> -	return prop_page;
>> +	return virt_to_page(addr);
>>  }
>
> [Severity: Medium]
> Should its_setup_lpi_prop_table() and its_cpu_memreserve_lpi() pass
> cc_shared_alloc_size() to gic_reserve_range() instead of LPI_PROPBASE_SZ
> and LPI_PENDBASE_SZ?
>
> alloc_cc_shared_node() rounds up and shares a full sharing granule, which
> can exceed the 64 KiB LPI table sizes.  Across kexec in an EFI CoCo guest,
> the unreserved tail pages of those granules can be handed out as normal
> private RAM while the granule remains shared with the untrusted host.
>

I can use page_size() here so the EFI reservation covers the full
backing allocation, including any rounding by the shared-memory
allocator.

Marc, would you prefer this as a separate patch, or folded into the
patch introducing shared allocations for these tables?


modified    drivers/irqchip/irq-gic-v3-its.c
@@ -2328,7 +2328,7 @@ static int __init its_setup_lpi_prop_table(void)
 		gic_rdists->prop_table_pa = page_to_phys(page);
 		gic_rdists->prop_table_va = page_address(page);
 		WARN_ON(gic_reserve_range(gic_rdists->prop_table_pa,
-					  LPI_PROPBASE_SZ));
+					 page_size(page)));
 	}
 
 	pr_info("GICv3: using LPI property table @%pa\n",
@@ -5471,7 +5471,8 @@ static int its_cpu_memreserve_lpi(unsigned int cpu)
 		gic_data_rdist()->pend_page = NULL;
 	} else {
 		phys_addr_t paddr = page_to_phys(pend_page);
-		WARN_ON(gic_reserve_range(paddr, LPI_PENDBASE_SZ));
+
+		WARN_ON(gic_reserve_range(paddr, page_size(pend_page)));
 	}
 
 out:

