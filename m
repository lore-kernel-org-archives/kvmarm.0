Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447346;
	b=JKG5WPzTXLTqPXBHndRfw8TQCcvSxSihNxMJqf7KbX4R7+WygmNUEouZhU/esLI11Vi+
	 Zy4caodppxjTDRs7LBqiLQKy3l4YXGiumVw/RPM1DG1wzxaW36Sb2n4ztCyxan5E4fx9c
	 I0vvBpDMOMmveaFcvlPyRvm7R4wR7VOGUF2xWQV7unRy7+I1rqBuU30CYAg+G6E8NHBUT
	 4he88clc0R1sOvxoqyJdl4myHmqeok1mFinDGEC4pL2SBbf0nlL3nvjDMKNGmVxF1fkm7
	 2Y4zwItM2XRWqGX1VIWhAfjdM0met/DJxDaSuvZjI+oXQU9U0mQ60UTgwbAnRffyoKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m6Q7JZpi4LaWTX96lRn/vhK47QhYZVN6oyXycidq/2Q=;
	b=Xaj+DjcKD3lnjGoirMvkp6T+e705n73CWs8dAwtLbNJL3IPlUlwTeUgBKkSMgZuWLscE
	 yJwBWn11ZWf/bpQ6cL+t0Jgj7iPFHONsk7jzMwj1N49YrXOcum6NzFDdcSuC3h9/K2BRk
	 tOm9pGwvyT9INkctcDd6rEtewWLLnCnjk7MHkeIiyejhrtxxte70licKNHgaIiPWpaPYu
	 6e81rRlRwf513yywdGVRcjggS4AVWNeVqtGdFuon67S2yXw6rNK+dyxkJjgVjdunotfpU
	 v6Zf4/vD7nZm7gyJITG54i7/ndf3zWJJ8CuwCC1EZt464k/7r+Fme9T2NMWYkBh65rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnVepNvB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BD0606A321;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnVepNvB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3D61F01566;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447346;
	bh=m6Q7JZpi4LaWTX96lRn/vhK47QhYZVN6oyXycidq/2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HnVepNvBfwEhBipNtIXgW/0362HCTYHu32HVJkGYsIT4hX68sp3fZ448NHs2xJuzX
	 8EqeVpDhifSvLOQU7G8/WbJ+Rub7cqsessI+WgaMRmZe842FkPfBY/jZGK2hxmdH0G
	 xHBX+2/xUoOZk2fhIb7WYky6ImkzvDn2NjZVfIbXwNPIG1SxOo6v+RYDOPBeJr7zoQ
	 7y/5pUJyoAbCzAmcz6yfDnqLb9XLJUsgLnKSE3H2nV/2SEy8Lyo/Q6f3bxyhJ0dUSc
	 t6RPt2q7pWNNVcg04gWN61gSiF3bEBUUbrTAYKQQR2n86zHB529OiYTAmSY5xIOOXN
	 z6XmlLQjlmHQw==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Jintack Lim <jintack.lim@linaro.org>,
	Leonardo Bras <leo.bras@arm.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Yanan Wang <wangyanan55@huawei.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Unconditionally top up the mmu memcache on user fault
Date: Wed, 16 Dec 2026 10:55:36 -0800
Message-ID: <179744729921.1095271.10214711771392426474.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
References: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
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

On Thu, 03 Dec 2026 18:45:24 +0000, Lorenzo Stoakes (ARM) wrote:
> The S2 user fault path tops up the MMU memcache (used for page table
> pre-allocation as the point at which page tables are installed may not
> allocate) except when:
> 
> * It's a permission fault AND
> * dirty page logging is disabled AND
> * pKVM is disabled
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: Unconditionally top up the mmu memcache on user fault
      https://git.kernel.org/kvmarm/kvmarm/c/26b03dc17fbf

--
Best,
Oliver
