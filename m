Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559970;
	b=itNFvN5/HKPGSmwfhyGa8pOKr7JJfvPkvrCbP/eCe8A5yHt8nwzfFBZ13Sk8cAbod1ib
	 s/7+GljynyBmAU9YoKsanWmG48h4Z1UcY8AVxZmbCnQTA7xDEQosEMshxLEPLVXv6ZBWe
	 kN+mDRmgGIGEBJlzzYh2xC9VMm0glMH9zFMhqNhePrYVGHBVXQrgwoHyisTZW41gaG34k
	 n/TnShxTZJ2wefMxd3KPr2eFOvEwVXpP2yvmucUVkWmL1e6ThFURqMw8huRsm53/7T3Hc
	 8uJpUApZSyRZN1hBekEkL1bAeGr3EDRG7LHVdrpr0KKnJZDpX3tqZsAN6skzOxR/JRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559970;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=5ESeKNAuoSjhL5A1/CDuNsQolU7JShoEBEnPZIGcT+8=;
	b=tiQ6IYJoZcStDC5ufI5wxgEZJlqkappJY1lQIwRieJGHFa9q+ZRVSw+7irhrUCg8Y+y1
	 ZSelGJq6TQeAVk8/yBchHgfyI26kL0rBFJRWyWib9U32cogMsFGDeCb0rG6pWOejlvR7g
	 RGGGuu1F93tj2QG/vv9hPQvq4jHl6WHQvrZPNwzy/6sjtzvNVKzgyUsqTW5En4vBMbkAB
	 bWhbFqLfNtGYoKaZJIqpnnIHuXFtC7gxjeQMmnrUS8yM8T8dIB0yxg9BxCwy0uMoVrz2y
	 E7IL59lvAH9cbEpaaArbpM8c/H/YehWjSRTlcZWnhqpt3whow0j6iOaoE+tAovQk1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9kuePAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA78606A321;
	Sun,  6 Dec 2026 12:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9kuePAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01761F0092B;
	Sun,  6 Dec 2026 12:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559969;
	bh=5ESeKNAuoSjhL5A1/CDuNsQolU7JShoEBEnPZIGcT+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j9kuePAxMGILiaBkm+EMTXG3X4ed5AuSOSgaxNyT0Z1wWcgbjhERV4DjCKOHZ6eO1
	 M+W+um6X8OjAGsRw/PZSasRNVa2pFsaY15Jkd4tOepPO5P+8xmwOKT0aVFUFVRcvIT
	 cmfeaN62sR5QsioYxIjGIN13OKTXSlXIAcYgV46p33q7z2ehaqjlocTRTQfzPS+3DY
	 HOsUPwyXrE+s+GL+LKGgJ06MyZgpUJo/oSjQG+bC4Nf+KttPAVOLoy6BdxYae7/tKp
	 lDEPtYgf18nnWI9rMt4Zn2XM+fNKXpW5aX7FWTSDIls7lHzbD1gPDs/rDyL71AWOB3
	 K/CoOMDObbB0Q==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaBJf-00000007kYW-1XCz;
	Sun, 06 Dec 2026 12:26:07 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	James Clark <james.clark@linaro.org>
Subject: Re: [PATCH 0/2] KVM: arm64: Fix PMU counter overflows for non-protected guests in pKVM
Date: Sun,  6 Dec 2026 12:26:02 +0000
Message-ID: <179655995031.1548505.13534884686843688816.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204104911.2797512-1-fuad.tabba@linux.dev>
References: <20261204104911.2797512-1-fuad.tabba@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, vdonnefort@google.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, james.clark@linaro.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Fri, 04 Dec 2026 10:49:09 +0000, Fuad Tabba wrote:
> A non-protected guest in pKVM loses PMU counter overflows. When a
> counter overflows, the host sets the counter's bit in its copy of
> PMOVSSET_EL0, and the next lazy state sync overwrites that copy with the
> hyp vCPU's stale one. The guest then takes no overflow interrupt, or
> takes it with the overflow bit clear. Patch 1 leaves the PMU registers
> out of the sync.
> 
> [...]

Applied to fixes, thanks!

[1/2] KVM: arm64: Don't copy the PMU registers between the host and hyp vCPU
      commit: 97224791c1605187493b7957f3629d68b4e7d62a
[2/2] KVM: arm64: selftests: Test PMU counter overflow in vpmu_counter_access
      commit: 3c1ee63f6276423a7efb94a931faf080a6ded7df

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


