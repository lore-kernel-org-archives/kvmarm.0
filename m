Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486475;
	b=Y+tM2DbtqGnR6WQOk19MWNxNVcCOKpRsWiY1PNtyVXibV4Grqqoffd6SQhFU223nENJC
	 sIoO+4KyTet+L4khoE45MfpVCHvMC4gfKQV/57D2TcMwx5lm6A4Vtp2HyPQiXBb6YcS5D
	 L9d3uMKF6Jb/zLm2HfX/E6yH3AwYswuNNmL5Mpsnu8GFLlr5Rix50TOlH7/iY5Llhhqbk
	 2l30anbf49AAcBZQewAJPQ4jPXNVolTxweX2DLoINd8Uxq/pZTgCIX2fo7ZHdGjGZDyQE
	 81Tl2yVyyNCroSPkM8+yCZrky2h9DrTpj6JaMqkfvwrTo2zOvaMcW/of7umNTsmI3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dfbHUCUg57KNx0nfj3FFRXQ/L86KAtrKTl4SS1WUaiA=;
	b=zlNmkxECSKsAkJT8FvOpTftwuobI47wPCw4603MxUbviAwmmCSTOd0GKpLY7XyDiYrku
	 u1JVbS9j/RxGJqpyWhE9cs0GbOsbtxKpA86F6NHlYh0zV5CxJZ/6lSlG4DQRAZ116LuBX
	 9IDtMrEfxzD+TrMQ7MnHhcUHiLtqoFWoQ6SG9XvBMt3nsMcNprkAnynWFwYY9fMU7jD1T
	 YxKrjTaagIxWf3Fq+ePcXlSnXFUsDnPRbZAQb6Uvvqz4WZHarn8D0Xt7vE2lO7XV9BoLB
	 OCKYr/7gbHmf8niUjHEhZaxbH9HByrnmCFVE4kzWE21Oux7GRv/D8R0DWNJcAqJEN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4dGc3CD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F207606A320
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4dGc3CD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14A1F1F01568;
	Thu, 17 Dec 2026 05:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486474;
	bh=dfbHUCUg57KNx0nfj3FFRXQ/L86KAtrKTl4SS1WUaiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4dGc3CDuugpsvh2YajY2F6ja/s40eM1sr1dTEEA8onhthhwWI002fPVuLR2vJdkd
	 cn416yHlBhPNINcubeR05aIQgbwgF1K6OVblz8C34OMIYM7fy0lI0xfnzgwAjfiE/M
	 wxpHGmtuh7buiZSvBICIqMMNG92FK6bT2LbDoVOU+9SsbJWis5NXSUT6TYixfW/Nu7
	 k5WYFRjYB6uWeH4xc/2yL39CKzaf5CFjTkpeepnoZQyjtjU+8hNQe9ZhgNGuNcpuF3
	 irsBey/hVfgGNmz8B/vGDpQsSl7D+d9s/WmiFjINQU32tE7jH/apTK7bGYsmWeoWwW
	 g1TsXarSWo+tQ==
Message-ID: <sashiko-outbox-274540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 14/37] drivers: hv: Allocate shared VMBus chunks
 with alloc_cc_shared_node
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
In-Reply-To: <20261216053807.127524-15-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-15-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:47:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hv: vmbus_alloc_buffer() ignores cc_shared_granule_size() and
  alloc size
- [Medium] hv: vmbus_alloc_buffer() retries and leaks on
  cc_make_shared() failure
--

commit 1fa72922d07d89a335aac2c358e4897b26726d52
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

drivers: hv: Allocate shared VMBus chunks with alloc_cc_shared_node

This commit switches vmbus_alloc_buffer() and vmbus_free_buffer() to alloca=
te
and free host-visible VMBus buffer chunks via alloc_cc_shared_node() and
free_cc_shared() instead of calling alloc_pages_node() and
set_memory_decrypted()/set_memory_encrypted() directly.

> diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
> index 997e78182f8d0..9f93cfeb17b94 100644
> --- a/drivers/hv/channel.c
> +++ b/drivers/hv/channel.c

[ ... ]

> @@ -704,6 +697,7 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channe=
l,
> =20
>  	while (remaining) {
>  		struct page *page;
> +		void *chunk;
>  		gfp_t gfp;
> =20
>  		order =3D min(order, ilog2(remaining));
> @@ -712,30 +706,20 @@ void *vmbus_alloc_buffer(struct vmbus_channel *chan=
nel,
>  		 * Use __GFP_NORETRY | __GFP_NOWARN to avoid OOM-killing,
>  		 * but try harder at order 0 since that is the final
>  		 * fallback.
> -		 * __GFP_COMP stores order information in the page folio.
>  		 */
> -		gfp =3D GFP_KERNEL | __GFP_ZERO;
> +		gfp =3D GFP_KERNEL;
>  		if (order)
> -			gfp |=3D __GFP_COMP | __GFP_NORETRY | __GFP_NOWARN;
> +			gfp |=3D __GFP_NORETRY | __GFP_NOWARN;
> =20
> -		page =3D alloc_pages_node(cpu_to_node(channel->target_cpu),
> -					gfp, order);
> -		if (!page) {
> +		chunk =3D alloc_cc_shared_node(cpu_to_node(channel->target_cpu),
> +					     gfp, PAGE_SIZE << order);
> +		if (!chunk) {
>  			if (!order--)
>  				goto err;
>  			continue;
>  		}
> =20
> -		ret =3D set_memory_decrypted((unsigned long)page_address(page),
> -					   1U << order);
> -		if (ret) {
> -			/*
> -			 * set_memory_decrypted() failed; the page state is
> -			 * unknown so it must be leaked rather than freed.
> -			 */
> -			goto err;
> -		}
> -

[Severity: Medium]
Can this retry loop leak multiple chunks when cc_make_shared() fails?

Previously, set_memory_decrypted() failure jumped straight to err and leaked
only that chunk.  alloc_cc_shared_node() returns NULL on both allocation and
cc_make_shared() failures (after leaking the chunk), so vmbus_alloc_buffer()
now treats a transition error as an order fallback.

On a persistent failure, such as -EBUSY from __set_memory_enc_dec() after
set_memory_enc_stop_conversion() acquires mem_enc_lock during kexec, the lo=
op
retries down to order 0 and permanently leaks a chunk at every order.  On a
transient failure, it leaks the chunk and continues instead of aborting.

> +		page =3D virt_to_page(chunk);
>  		chunks[chunk_cnt++] =3D page;
> =20
>  		for (i =3D 0; i < (1U << order); i++)

[Severity: Medium]
Does vmbus_alloc_buffer() handle cc_shared_granule_size() larger than
PAGE_SIZE properly?

alloc_cc_shared_node() rounds len up to cc_shared_granule_size(), so its
minimum order is granule_order =3D get_order(cc_shared_granule_size()).  If
fragmentation drops order to 0, __GFP_NORETRY | __GFP_NOWARN is cleared on
a multi-page granule and order stays latched at 0 for all remaining pages.

Each remaining page then allocates, zeroes, and transitions a full granule
just to map one page (16x memory and transition amplification on a 64 KiB
granule for a netvsc receive buffer), and the inflated chunk_cnt multiplies
free_cc_shared() transitions on teardown as well.

Even without fragmentation, non-granule-aligned tails like the 255-page
netvsc transmit buffer split across every set bit in remaining and allocate
a separate granule for each piece.  During fallback, decrementing order from
granule_order - 1 to 1 also repeats the same rounded-up allocation.

Flooring the minimum order at granule_order (dropping __GFP_NORETRY |
__GFP_NOWARN there) and consuming min(remaining,
cc_shared_alloc_size(chunk) >> PAGE_SHIFT) pages per chunk would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D14
