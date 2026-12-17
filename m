Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486473;
	b=sxHl27BFa+KiFvZ9vThWmvjBRE1Zy1djv4Pws4YFWEkuTPO+gNIA41WvcPepbtJtiCov
	 xOyCyGfkTRBmIR/h4I7GFvFwYXv1FbVuT50MXoB9Ms1FVwNSkH4BykGGU2JO3NQwUtuJa
	 3k5iqMNU/8xzP5qsmwn1AoIw6iBNZ+3ibNaPn0YtcuwuwQUEDTY4YkH2JZDTAnnaw4DU4
	 6w/GmvQ4isjKeqZ+OZ+v8sbE+RqBSl/qbB79UAGgbPET4kOW5oWn6rldP2dj5zWQgVEfz
	 7ePPPtjsJSi/mK/vy0DLoflrEAIFrpdhJl3pYOW7D8Ie2Uhg8lhupYkOCu9i6SFfOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nocDb/ob7NhjBZS0gAKUt/+c/TClHbxCDw887Qh34hM=;
	b=Sp2iKvBbj7poHugA5Gbzvx6qO2E9HcBL2QaRZoEhSGi96cndKvnfQrLazbP2yqeBh98T
	 GKAyVX/Vo+24ims/cNd7CfHsV3A6f/CpS6B9f13JhEm7X9GrU3MA2SkwEvpt5iNQKn5Am
	 XrzImPreGrRqMRZcSIYm+xPiq/b4tVL6U2vove9LuIkdyFvSMdIDXGu9vb3H2FFPekrCs
	 hVSixOqGpSOLiLvyih1ImyPEechYw6O7QDkd8Pb8TX6vLPdwKm7xii6NaSTNfAHfGZp5P
	 1oG+QIB2R+1+zn7u/ZYWUVHSgozyruxaYTD6G4ditTkHrFwnZjgH17LWVG2DBZOC2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g133kvno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2E5606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g133kvno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EAD1F0156C;
	Thu, 17 Dec 2026 05:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486472;
	bh=nocDb/ob7NhjBZS0gAKUt/+c/TClHbxCDw887Qh34hM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g133kvnohXkPffQZRkvU1jehLryOTrQYEbJspyPWdH4pGRA5o+alQtuYrYUlQPK0F
	 D9jMJMFTJgHT/KVKUlPIFUFHsRXWxu3T3yqPH2nyKg+uvskcmK7ApL5/VtPs5RMycL
	 1A7EkjgVoP736EnuOop4+cO5NRI7YtNyKT6f+PLbdtyPb0D89BqQhnpwt+YObHrAJ0
	 cRKbP8nWNiegLv0q4mB+KUMddOXT5ZKoL3IjJpo7KF9uMdBE+8ZJkn4U+cLe2aFbz+
	 WO2QG/OmD7m89FGSK9VNC9bcnwyfhHdsWORw77kZavi1ktvL2aQlEcZ88zzp8bLZeM
	 Bh2drpm32djaQ==
Message-ID: <sashiko-outbox-274537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/37] drivers: hv: Remove redundant clearing after
 decryption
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
In-Reply-To: <20261216053807.127524-12-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-12-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:47:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drivers: hv: redundant zeroing on VMBus ring and UIO GPADL
  buffers
--

commit 89e7794305dd99801d100d4deb41feaf5d247594
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

drivers: hv: Remove redundant clearing after decryption

This commit removes redundant memset() calls after set_memory_decrypted() in
Hyper-V page allocation paths, while keeping explicit zeroing when decrypti=
on
is not performed.

> Successful set_memory_decrypted() calls now return zeroed memory. Remove
> redundant post-transition clears from the Hyper-V allocation paths. Keep
> explicit clearing when a path does not call the transition helper.

[Severity: Medium]
Should this cleanup also drop the redundant zeroing on VMBus ring buffers a=
nd
UIO GPADL buffers?

Earlier in this series, commit "x86/mm: Clear memory after successful
decryption transitions" changed set_memory_decrypted() to zero memory
unconditionally on success, including on non-confidential VMs.

In drivers/hv/channel.c:vmbus_alloc_ring(), the ring buffer is allocated wi=
th
GFP_KERNEL | __GFP_ZERO, and then __vmbus_open() -> __vmbus_establish_gpadl=
()
calls set_memory_decrypted() whenever !channel->co_ring_buffer.  This zeroes
the entire ring buffer twice on every primary and sub-channel open.

Similarly, drivers/uio/uio_hv_generic.c:hv_uio_probe() uses vzalloc() for
RECV_BUFFER_SIZE (31 MB) and SEND_BUFFER_SIZE (16 MB) before
vmbus_establish_gpadl() calls set_memory_decrypted() when
!channel->co_external_memory, doubling zeroing from 47 MB to 94 MB per prob=
e.

Passing __GFP_ZERO only when newchannel->co_ring_buffer is set, and using
vmalloc() when !channel->co_external_memory, would avoid the extra zeroing
on Hyper-V guests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D11
