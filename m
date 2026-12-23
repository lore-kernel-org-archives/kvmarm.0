Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015617;
	b=N5WWkbZSJpcAtNpWjkBWOk9S7Bzlo8UvWA2NQ+/NpnLTMkrBjuN8/c7H5P+eJ+cuX9R/
	 s2fUKZ3tIZ3qvgK0Nw31A3tu9Yo6YtC9Fk3JWGrK1D9Exkr+UMRY5wAB0bFi4r1Ra4R2d
	 Sd1mm5g7pzXfUQ2tICQF7Y9Y7PXL/Sm1RZBWiIS1Ehebk3G5rnGKwWrT3YiXOc79QL5+C
	 VpThe0LclfwhbEfOILilZcR+B7mOZAU7pGRZVcoh4WAhzb+E5mlxQazNYBzcZrVIWLZ8n
	 rPmoPWD/HNsDagLFSIewbC2TKrwhn1MjHEnq9qzLnZ+sDOKTXVMNF8F/MEiHYYOY/Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015617;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=6fYCuELcnK1+6GIwXnL8M/b6XE77oe9ZR/lWKTG26ww=;
	b=x8uvu+UZApWSCHqmcVYbpINvy722qKxx2EOpq9ARmkIkqK7jDwI1FNsKotsWAG7q7O6S
	 dej7zq2/O9+P/DZR8WcbRgdqFcK6v3NeUoGgfCzcU1OXpDps+pqgmNyhBpkqIhxAqwAkw
	 cvtnYNTaK50HZ7qQ7m0qQ4UN9Cfj5bpP0q14JYHyjHLDSJSAfeXh2seG7py/WrkRZRR3v
	 R5jS+Glw6thQhjdUILvc+u8Ej7UJ1BzVS9sSD34DEE1oh5L7UjHC5JfJ06wSYsXVRWJVY
	 FyouvVTf3rLyYlkUJR1ZvWXREZG7yRa2WTc/MX2r0wcVmKmziQyhOa8gwMGMoP53+5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1F2Xm2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB99606A31A;
	Wed, 23 Dec 2026 08:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1F2Xm2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32821F000D9;
	Wed, 23 Dec 2026 08:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015617;
	bh=6fYCuELcnK1+6GIwXnL8M/b6XE77oe9ZR/lWKTG26ww=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=F1F2Xm2bZR6bkI7U7iYFlW2rC72W8NDGmto4i4Hy0zKnQjr0jYvYAfjxeBEasRB5z
	 YEAbQhYBwUyS0proFB7fog9vKBDElxfG7yoO8EcniNNyyRNnebQ4XDRwqBQK11uram
	 zvb3f9W+T2xuv2CZIduusho+ux+RfJxPjyz+3mhpCGG9j37HR5uJbMvbojbqeOQLs8
	 LTj1cUMaVHYGwkdPhrwyagx6g+NvGcGCfF6f6eUAhMcfJ91sUU0JBwnewiP8OQM/4f
	 MGMgjVnbhn9FxvXz+5/zbAAAHKIGVWsBcDLlA7jvsocKll9Nmd2N8U4Oe5Hyw4/kYI
	 DQhI9XXqUaeeg==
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
Subject: Re: [PATCH v12 02/37] mm: Add an allocator for CoCo shared memory
In-Reply-To: <sashiko-outbox-274528@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-3-aneesh.kumar@kernel.org>
 <sashiko-outbox-274528@kernel.org>
Date: Wed, 23 Dec 2026 14:16:43 +0530
Message-ID: <yq5a5wwkl6z0.fsf@kernel.org>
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

 [ ... 41 lines skipped ... ] 

>> +int cc_make_shared(void *addr, size_t size)
>> +{
>> +	int ret = cc_validate_transition(addr, size);
>> +
>> +	if (ret)
>> +		return ret;
>> +
>> +	return set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT);
>> +}
>
> [Severity: Medium]
> Does passing a KASAN-tagged addr to set_memory_decrypted() and
> set_memory_encrypted() fail and leak memory on arm64 CCA Realm guests?
>
> Under CONFIG_KASAN_SW_TAGS or CONFIG_KASAN_HW_TAGS, page_address(page)
> returns a linear-map pointer with a non-0xff top-byte tag.  On arm64,
> cc_validate_transition() succeeds because virt_addr_valid() and
> virt_to_page() strip the tag, but __set_memory_enc_dec() checks
> __is_lm_address(addr) without stripping it and returns -EINVAL.
> alloc_cc_shared_node() and free_cc_shared() then permanently leak the
> compound allocation.
>
> Under CONFIG_KASAN_HW_TAGS, hardware MTE tags written during alloc_pages()
> are also not preserved across a destructive private-to-shared transition,
> risking tag check faults on subsequent accesses.  Passing
> (unsigned long)kasan_reset_tag(addr) in cc_make_shared() and
> cc_make_private(), and accounting for MTE tags under CONFIG_KASAN_HW_TAGS,
> would avoid both issues.
>

TF-RMM currently hides MTE from Realm guests, so hardware-tag KASAN is
not enabled in that configuration. However, I have not found a statement
in the RMM specification that rules out MTE support for Realm guests.

For an implementation that supports MTE, would we need to restore
allocation tags after a private/shared transition?

@@ -284,6 +285,9 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 	if (!is_realm_world())
 		return 0;
 
+	/* Callers may supply a KASAN-tagged linear-map address. */
+	addr = (unsigned long)kasan_reset_tag((void *)addr);
+
 	if (!__is_lm_address(addr))
 		return -EINVAL;
 
@@ -314,9 +318,22 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 	if (ret)
 		return ret;
 
-	return __change_memory_common(addr, PAGE_SIZE * numpages,
-				      __pgprot(PTE_PRESENT_VALID_KERNEL),
-				      __pgprot(PTE_PRESENT_INVALID));
+	ret = __change_memory_common(addr, PAGE_SIZE * numpages,
+				     __pgprot(PTE_PRESENT_VALID_KERNEL),
+				     __pgprot(PTE_PRESENT_INVALID));
+	if (ret)
+		return ret;
+
+	/* The transition may have destroyed the allocation tags. */
+	if (kasan_hw_tags_enabled()) {
+		struct page *page = virt_to_page((void *)addr);
+		int i;
+
+		for (i = 0; i < numpages; i++)
+			kasan_unpoison_range(page_address(page + i), PAGE_SIZE);
+	}
+
+	return 0;
 }
 
 #ifdef CONFIG_DEBUG_PAGEALLOC

