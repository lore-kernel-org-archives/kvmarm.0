Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486468;
	b=Jwwt/x+RZpa+rjJlbLVLRPJLcAjQ9ReBTsco2lzx1+kSuVIwRxct/XDXtsO4uuuI0JaQ
	 9NsW+FHqNuMerYzwGrjH7+0SHSYush0n6QnvvDZlBVNs+10wq/DhhSc8gjNEGgigvDBOW
	 36ErAbExNVP7QfyePp5+khjAOzwjsSJyhex/HOaT2pNv00vYI8M6grvDVPNnICj/heekO
	 NLlF0Ox3VHldlYq7yyURgtSwin87QyUb31C3L5zw5OZjyq/EpMvBndiEeVWmYmtWJdlzJ
	 Qu8D00s0AkTVb0qgKprcNHF8ZJcPHe5Q6pKoPkD/Wo64ySqiXBTngZXhoiDRG+jcJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NYZ5vW3goZo8y1MkAolq2Ssg6CmkO2dmYHfzPftfwCo=;
	b=1Zhychqjkeqs8fnBZNiaavEjsSobYdBswoQzFtIEV86cSdCC6J9C4+ou0yKNH17GvOfB
	 0XB3csXKLpkOe58zWrj+kDkE1IGgm+is3mIHbr53S0XYE4Ve04LCM4K730RekhINxRqjd
	 K2lCumKQHXm2YUzw/7av6oGj7HMHhUuaW+PwY+xTaSbI3Vz20oeyXfT04dErYvUpAYApP
	 WcemZkNUF5oetZf+lVJrK/gIePqjw0khjrl9SRxGGgeEbZsFcvA1YoVSn/K9pc9f/D7P8
	 Bz8d87uPJrA/kBPxxRSqL1R+Es9kALSHLZhsvwWgzroU8PsSBwKrHtWpTbK0hmyPZ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvWfH+cp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A734F606A320
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvWfH+cp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4C51F0156F;
	Thu, 17 Dec 2026 05:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486468;
	bh=NYZ5vW3goZo8y1MkAolq2Ssg6CmkO2dmYHfzPftfwCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IvWfH+cppK9slZ4cejarAMKAiPuaOsCW715apu6CqSnd07e7zOZ05oCV6X3VheT+4
	 uhqvwV+95mjx/IxaPK4H73Qm7BCd0hAxZhQwncT3zTQZfVJaZOrKHWIfoHWO2xZEFs
	 AbEsi22i6VTZ7EJZ4WO0iogp0MEhGdkVN4+7388sE4sqbCnAfpuZGJSBknSMIumuN/
	 4jXlQxZw2jfKtCia5VwLgY+1ahml8NCBBdbRJtldLLqpw8QAtpTSwO7spfgQWf/szg
	 bZ822sPnv3CYs1WY7YNLYCqHWLOigssyLmoLlM91ESdIq+qQL4iExzuc2PUg9imY8G
	 SIRVfXB2Jog1Q==
Message-ID: <sashiko-outbox-274535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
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
In-Reply-To: <20261216053807.127524-10-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:47:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] x86/mm: redundant zeroing in set_memory_decrypted() on
  non-CoCo x86
- [Medium] x86/mm: CoCo boot stall from up-to-1 GiB SWIOTLB clear in
  set_memory_decrypted()
- [Medium] x86/mm: redefining set_memory_decrypted() to zero ignores
  maintainer NAK
--

commit 4eba249dff11565d23644e88419e6a6952404acf
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

x86/mm: Clear memory after successful decryption transitions

This commit updates set_memory_decrypted() on x86 to zero the memory
range with memset() whenever __set_memory_enc_dec() returns 0.

> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index 2aea3c72dd75a..17379586093ef 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c
> @@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
> =20
>  int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> -	return __set_memory_enc_dec(addr, numpages, false);
> +	int ret =3D __set_memory_enc_dec(addr, numpages, false);
> +
> +	/*
> +	 * Firmware may scrub pages with nonzero values during private-to-shared
> +	 * conversion. Clear the final shared mapping after the transition so
> +	 * that callers receive zeroed memory.
> +	 */
> +	if (!ret)
> +		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
> +
> +	return ret;
>  }

[Severity: Medium]
As reported by Borislav Petkov on v11 [1], should set_memory_decrypted()
retain its existing non-zeroing semantics instead of unconditionally
zeroing the range?

Redefining set_memory_decrypted() and adding the opt-out
set_memory_decrypted_nozero() helper leaves the x86 maintainer's API
objection unaddressed and forces untouched callers such as
__vmbus_establish_gpadl() to pay for redundant zeroing.

Keeping set_memory_decrypted() unchanged and adding a separate helper
(such as cc_decrypt_memory() or arch_make_cc_shared()) for callers that
need decryption plus zeroing would avoid changing the existing interface.

[Severity: Medium]
Does this unconditionally zero the buffer even when memory encryption is
inactive?

When cc_platform_has(CC_ATTR_MEM_ENCRYPT) is false, __set_memory_enc_dec()
returns 0 without touching page tables or memory, yet this memset() still
runs.

On standard non-confidential x86 Hyper-V guests, hv_uio_probe() allocates
47 MiB of receive and send buffers with vzalloc() and passes them through
__vmbus_establish_gpadl() to set_memory_decrypted(), adding 47 MiB of
redundant vmalloc writes per device probe.

[Severity: Medium]
Can synchronously zeroing the full range here cause a boot-time latency
regression on confidential-computing x86 guests?

mem_encrypt_setup_arch() sizes the default SWIOTLB pool up to 1 GiB,
which swiotlb_memblock_alloc() already zeroes via memblock_alloc().
Calling set_memory_decrypted() in swiotlb_update_mem_attributes() during
single-threaded early boot now writes up to 1 GiB of newly shared memory.

On SEV-SNP and TDX guests, touching every newly shared page forces host
EPT/NPT page-fault VM exits across the entire bounce pool even though
bounce slots are overwritten on DMA use.

Separately, atomic_pool_expand() zeroes up to 4 MiB upfront via
set_memory_decrypted() even though __dma_alloc_from_pool() still zeroes
every sub-allocation returned from the pool.

[1] https://lore.kernel.org/r/20261209160359.GAaxl774VMtTFOAMH-@fat_crate.l=
ocal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D9
