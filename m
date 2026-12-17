Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486471;
	b=q1Y0nPESPh8lUERrL+Od56HZIHAeBJsIBTITP4ZFQaSN1+W03Efr1f6vgaaoqSkGlTFs
	 pvEWtXn7hL5yUqNm3LRssHp0DwU1kiezh0jaZDM5VimmjrnXoQ3Y8g5kE2zJlNIVGUXaE
	 JsRAqW7i0MYRsmyxAYMB0PBBIDdGsNK0oIj0G1bTh1RXmQhbB1otG/NjUDzMv8aw1E4mq
	 uDA2HkqTw1soSkH1d0fxFKmulDeT6SfcGdaUVT/JZbawftWlPLmMCuSFzG5/vuKm7VyFw
	 mB9t7X4AEYfqudqukoPSs75mqCgx/9sQEQyN3AzJFczlICmJMxFVwpa2WjC9cSLZ/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oNaI+SuETvGkGa8VGu6LvdW9FKIaQewLpIuh6JO6G0A=;
	b=NFB0aWMB+CDhPnQwiGh//2wfBYUoxI3w174uKnMv81yIVVH/nzi4AnU3cAo5oC33Bip2
	 i2WasNWUxHOQIkTPY0rr2WIKi990hT3drXTRBVaduDQZZjZEX9gIhulvYR7HeAmslh/98
	 i4FbRrNOekg/tuHtGk3aGi0JWG48R5L5zAPcQwkuUeHLH3utJ3hCkpeGOPBMfG3b+kI5s
	 aCm9HrvzYoDj+zgtplLDj6ONc15GjO8MwxLCOIdDHr0NXqFgROmOIRVzqbhcvsZR0+fC1
	 QybfoUKCm+1I8JCsGuKlE+NHlYMsx53CZ6IElsCNYzUkwebL0o8w8w2qhY8e5uL7WnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROEaDOFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D5E606A320
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROEaDOFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23D01F01568;
	Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486470;
	bh=oNaI+SuETvGkGa8VGu6LvdW9FKIaQewLpIuh6JO6G0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ROEaDOFQiXKpACUHeJa7oXYLdqD1jUCvrhcwFD8knOmOgybgm5xULfAyemzChtEKD
	 AXm3PWcJuoB8Wea82zPVDzr+Zk1WJeCYBoVK+ajiIg/WDvAA6q3VwAsSIzLqGJHbJI
	 Ny8UEQbRQQeZSXFQKiax/myB9QSgSABFUh5ipEvURfNhxjxhXIeE/+YCKFLQ2sBRPX
	 k16b7Lklwpr2AFvNE4lFQsBUDwt6IwND6Cc6zJAU0XbBrLMwgc0qqryXm4sWqEVyjH
	 Tk0wLpEhTscYvWEsCnuWrWlGBiaQ2dlVfRF2Bh4RnPcwe/56lm6p7+0IcMNoiRLa1R
	 IEj4bByOl3rMg==
Message-ID: <sashiko-outbox-274536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/37] mm: Document zeroing by
 set_memory_decrypted() and update the fallback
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
In-Reply-To: <20261216053807.127524-11-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-11-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:47:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: stale no-op and arm64 notes in kernel-page-tables.rst
--

commit 5f3f82d7eb675de7408ad0c1862ea41635d549de
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

mm: Document zeroing by set_memory_decrypted() and update the fallback

This commit updates the kernel-doc comment in include/linux/set_memory.h to
state that set_memory_decrypted() clears the range even when no encryption
change is needed, and makes the generic fallback zero the memory with
memset().

> diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
> index 27c32fbabfec9..43ab0d62b87e4 100644
> --- a/include/linux/set_memory.h
> +++ b/include/linux/set_memory.h

[ ... ]

> @@ -21,7 +25,8 @@
>   *
>   * When an architecture does not implement these APIs they succeed witho=
ut
>   * doing anything, so a return value of 0 does not mean that the permiss=
ions
> - * were actually changed.
> + * were actually changed. set_memory_decrypted() also clears the range,
> + * including when no encryption change is needed.
>   *
>   * Callers that depend on the permissions being applied must ensure that=
 the
>   * architecture supports the required operation for the target addresses=
. The

[ ... ]

> @@ -186,6 +191,7 @@ static inline int set_memory_encrypted(unsigned long =
addr, int numpages)
> =20
>  static inline int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> +	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
>  	return 0;
>  }
>  #endif /* CONFIG_ARCH_HAS_MEM_ENCRYPT */

[Severity: Low]
Should Documentation/mm/kernel-page-tables.rst be updated alongside
include/linux/set_memory.h?

The "Unimplemented APIs silently succeed" section still states that the
generic stubs in include/linux/set_memory.h return 0 without doing any work,
which now contradicts set_memory_decrypted() zeroing the range.

Its arm64 section also still states that the memory encryption helpers are
effective only when the kernel runs as a confidential guest, whereas
set_memory_decrypted() in arch/arm64/mm/mem_encrypt.c (updated in commit
"arm64: Zero memory during private-to-shared transitions") now clears the
range even when crypt_ops is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D10
