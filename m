Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656296;
	b=PHHxq+rqCouDxAfWlM0s3slbtFRphJR7ZN2bMqLCtIbQBZix0fRVYxiLtU70aWFu8G4T
	 nTit9pIOM9TX3oKKwrBEbpCal4YKhloGc1WkgXvLL9DI37P7RV8AswEDYpLTSB17eG9PT
	 ngBDXblaQCNpPqjMLFaGmLWqwmoLvBB82E0pOxJFDKa2+ly01+zc4jHXrrgvqWX/cau1T
	 S/YVPgWHgrAtGBfozcZLA64MT6sQ32+L1okhl9U/VWMslh3dBWgpE844SBzjILZC7/LdZ
	 8rFMNlffiMLfYaELRTos6SYNDAguymu04nHkRALhXpWvWoPJK6+8wUjU8gdtR3YWsgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656296;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/f7J3Fb142FPeZy1tbov9GIhLU2jsntjkx0BtDiY+jM=;
	b=zIz5kNnTqETzv/EXd3Lv1A4yLe8865rk1jIZqzQaT6YQqJY9wE+hYuz9OQGD/dy64nVZ
	 6R9ho5MJjE4smBukGF3o8cKa6utNONby2KhWRsnKZ6RpThRiZYCKSSYJY47YNZk0YfdRV
	 xd1sYjAb2ysjKJeKzb2BeZXyz/foB+7i1of0KAuspzmzb/s58iVl+CKO183t2vsOKseip
	 VE1vNe/0MKQlVKEEhBAacRtpNjm/aROGlQ28phUBIsVOepNX2xOk7nW0eVfTlZb7snECT
	 oINQ5T3mdzTQZpJezTyGO4ARY/vbiEWVsUEfTJFJgFZnyRYEqjTmcISqsmBdu673TSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhT7NOTz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BED606A32D;
	Sat, 19 Dec 2026 04:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhT7NOTz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36A61F000D9;
	Sat, 19 Dec 2026 04:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656296;
	bh=/f7J3Fb142FPeZy1tbov9GIhLU2jsntjkx0BtDiY+jM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VhT7NOTzz5q4xgHwgFVVvAhLHETBHTuhm7hPVeR9LCvYPnCUgw6Fb6Le6hrNYJ0Um
	 twJ1/HpfgJqJHvsecjxgRQsWwZWkm/BLk9ie2JaSfWlV6D3IlWCFZUBU2GL8dJsaqK
	 MFQwR92X12+UgL4ZQsEEN80Jbvu72SobJygxzLNO0mPcz5nftxVKpFIKhZnggOx93u
	 LtTE86Hbn6WiCMHyzdmcgOhsL1a/wnWSwZ971Al0qRLYpCwSMTeDEripqb3cZBU5Vq
	 uN3hH+19CLtxZ6asBwxZ7tNM/9K9Nd4rPrIFdn5A0lROFzBlkjyZLB3dOevaoaMoMt
	 1BsgUK34C/5Lg==
Date: Fri, 18 Dec 2026 20:58:15 -0800
From: Kees Cook <kees@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Marco Elver <elver@google.com>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nicolas Schier <nsc@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
	linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] ubsan: Allow sanitizers to warn when UBSAN_TRAP is
 enabled
Message-ID: <202612182056.5CE37FA56@keescook>
References: <20261217110524.2799846-1-kees@kernel.org>
 <20261219000602.GB1622007@ax162>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219000602.GB1622007@ax162>

On Fri, Dec 18, 2026 at 05:06:02PM -0700, Nathan Chancellor wrote:
> Because then you could just recommend people turn on
> CONFIG_UBSAN_BOUNDS_TRAP than having to turn on CONFIG_UBSAN_TRAP then
> enable all the other WARN options for whatever other sanitizers they
> have enabled. I see it more like the global CONFIG_WERROR vs.
> CONFIG_DRM_WERROR. CONFIG_DRM_I915_WERROR, CONFIG_DRM_AMDGPU_WERROR,
> etc.

Yeah, that is much more idiomatic. I was thinking about it from the
perspective of "maximal enforcement with opt out" but "opt in until
everything is at full" works just as well. (v2 sent)

Thanks!

-Kees

-- 
Kees Cook
