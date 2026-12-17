Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486477;
	b=IIlTfS6FHZKyobtjJzwMCS8eNfGkvYrsCiGHHxyhHTQlbkhdbqOxrKDjHBfRomDNijeC
	 Qdn4C7kybGbNPyLwzb08KYKTLfwhn6Sr9QteBTAq3n32SCIIJ84sLG2LUAxwm0LeDSQxQ
	 Nc2qRT5EhL0AscAD4nCut/ZAJWKRN8MdO5e77Vo47dYtPGb//DsC6Q5OMKhCGu+SiPDaW
	 qFqPZ9Zn97WnB0Qge65x6vL3dXD8LhMHyu0eqLXD3Iwbq6L9TUcPNqj/3vO+KRVsbdCqT
	 8gDIqCFMpLt3Y/MEg6npv6If1m0G425p9ZzlKTwbe0nDZCkUmUbXfDWcESkNadJU39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0DsoP6m2I9aqdAYqJXOXlHkHu8r6JmelSLHs2KYf8Nw=;
	b=IEYxhBryRX1R19f0OFZmO7l0xvssxxS+4/t7LjKZnQKMKx1bog54sYuUPC0rv5x0vnsr
	 c1XKNxZTnksT/LFmHKTZc9yGzWeRVD4NQxRe833AXrItCEM6cPvdMj8RSG3Hqkhpy3UEh
	 nCMzJSQii00Xjcc6Ee6VykeyUbl8WNQ2RvXVsMMDALDnqJSfo9/jJ8ZSt7WcklFsgbqjj
	 a9dr36NNjg+MSWrD5oPYCxsdtdKJLQDex7mPNDZXDkOZmPstfb2Cedm9wAylW1GzSD306
	 24bw29gEtwIFNAkN4k5x5v0s3xBrw+GjeiwyaDpVMdMTnYpdnVryFB9dF4IQwloMacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTOrTvgv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32308606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTOrTvgv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16EA61F0156C;
	Thu, 17 Dec 2026 05:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486476;
	bh=0DsoP6m2I9aqdAYqJXOXlHkHu8r6JmelSLHs2KYf8Nw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DTOrTvgvDgdCvGIJ7Hx/3j+iEU58oMetjMJHdqSeZMSve1ev4wi0b15Ki5X+K6RGq
	 C8jee5r9sXYREeBO4TPOCCcMsKcnw44lcFad2ZTdimr20PhrPrFuo0s3LTGQzs6MwI
	 H2YzmiPakxfwhz5LRuX19SqmkU97qO45VnrTj3Ixusewo/nPPkpWLD6P8/84mbsy6p
	 x8eRM2lRXXX8HXzC2s/4uyY3aM7VRLSQhrTjqNfLT30K3rvNLsy9uCQEcW2bBPUiwr
	 H2Ok6qIDW6xukHlJl7nvqPQx+7d085jF8wjcITFSjb69yeGzUJ3ggrJoraFlIhWIyt
	 QQNhN9MWiLe5g==
Message-ID: <sashiko-outbox-274541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 15/37] virt: tdx-guest: Allocate quote buffer with
 alloc_cc_shared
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
In-Reply-To: <20261216053807.127524-16-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-16-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:47:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virt: tdx-guest: power-of-two over-allocation in
  alloc_quote_buf()
--

commit 1f7f2500e937a19e08261db6a1442414f4f8f82a
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

virt: tdx-guest: Allocate quote buffer with alloc_cc_shared

This commit replaces alloc_pages_exact()/free_pages_exact() and manual
set_memory_decrypted()/set_memory_encrypted() calls for the TDX guest quote
buffer with alloc_cc_shared() and free_cc_shared().

> diff --git a/drivers/virt/coco/tdx-guest/tdx-guest.c b/drivers/virt/coco/=
tdx-guest/tdx-guest.c
> index 11d741da3b35f..a7c1cf71f7a6a 100644
> --- a/drivers/virt/coco/tdx-guest/tdx-guest.c
> +++ b/drivers/virt/coco/tdx-guest/tdx-guest.c

[ ... ]

>  static struct tdx_quote_buf *alloc_quote_buf(void)
>  {
> -	size_t alloc_size =3D PAGE_ALIGN(get_quote_buf_size());
> -	struct tdx_quote_buf *buf;
> -	unsigned int count;
> -
> -	count =3D alloc_size >> PAGE_SHIFT;
> -
> -	buf =3D alloc_pages_exact(alloc_size, GFP_KERNEL | __GFP_ZERO);
> -	if (!buf)
> -		return NULL;
> -
> -	if (set_memory_decrypted((unsigned long)buf, count))
> -		return NULL;
> -
> -	return buf;
> +	return alloc_cc_shared(GFP_KERNEL, get_quote_buf_size());
>  }

[Severity: Low]
Can switching from alloc_pages_exact() to alloc_cc_shared() permanently pin
nearly twice as much shared memory for the quote buffer?

When tdx_get_max_quote_size() reports a power-of-two size such as 128 KiB,
get_quote_buf_size() adds the 24-byte struct tdx_quote_buf header, pushing
the request just past a power-of-two boundary.

Unlike alloc_pages_exact(), alloc_cc_shared() rounds up to a compound order
and retains the unused tail pages until module unload.  That converts and
pins 256 KiB instead of 132 KiB, even though tdx_report_new_locked() only
passes PAGE_ALIGN(quote_buf_size) to tdx_hcall_get_quote().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D15
