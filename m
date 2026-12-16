Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447345;
	b=Ut+B1FCEy6Sx8bjAop7jCFWsCYXqrR7Ru/K/1dJZX9I9ih/q9Ygr4RzPsuPcTOonIjj1
	 72pJE4DFXG9SA0c3IlP63baN1crU6Hm669KyOrkJNZkKC1S5FuI5HqO/qv29MMK64Le4j
	 oHXfX39pQxK2lLeEcAri98Vlc+m3znhA5JSAa5KShQJGciDb26wnEjHJgd5U/HZQzVpC9
	 /Xi321h416MyNh2ZRU+DW/3j74OsYWhmuAOljQJWUIzHoNuQsZ8d55xQgWYf0CtF4qft6
	 1+NxWIzysON5VVx9o7W28lKAmeWyC93XRtq0HqN6ovW/1dG5wgeIZJ+RZ0Wk6PNr6Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IhgQ0RJD/sGk+kAyLhN5xqHe2qxQxAUu2K1VujY3oXk=;
	b=lDWf0v8rTe9ZGsEB7sn5QgXlJ5a7Es6J6ThTeSUtAdLdpgVz2hv77EQ07FT3XtQ3y0xh
	 LXFDWDHKsLxcLHRpLGuj/I1F7wRdtQoQ74GzJHrX3fQ2FfIQQEqGi3PzkJbdYWpWv7rD4
	 RuzQe2Vfh3lt42RP47USQtB73XJhe/rSdzTC35hQSdsaJUdxkgMN9Oti7XimE/SqS2IMc
	 O8+JlqF7ilqadQ8AUrVQl2B+IduYGN0wFOssbeT+cCHLRymx+1PC/FDMFpWR14vY2nNzM
	 x4oknannEXiOaiofaRXsFvJHfegZhKbO54Y8nHSvSbJtpzO11qJ8xREExkingT1vCig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9GjkBqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBA5606A324;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9GjkBqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A516C1F01562;
	Wed, 16 Dec 2026 18:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447344;
	bh=IhgQ0RJD/sGk+kAyLhN5xqHe2qxQxAUu2K1VujY3oXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E9GjkBqJSsQBJw5qrqDEMTTcw9GU8CbrFok5Jv66TDYROYXXb8SOVGPxj40J1veno
	 xktkgxItJutNyx5qDrTDfcJun+0UsuEYuGuemNI0iueY57baDbA5fPl5FZV8NpQJP4
	 EvOpozy4rUOrPCX2NprBQYBhgi2Tb53TXQajazjEzEZoziJJ7ECBeUpkm5JhTImhKo
	 VNImKMvk0b59onnuByfjojnStbl2OywunbjygfD7sUEZakWXlDibQDk6I508mkDkWA
	 LsScxfOORrQQru8/9ljbSGYQHLZ4BMJbR3wNpIe2otLh+YIVxVAsUzT6HKCu/tbacY
	 P1HTpH7EMatiQ==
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
	Raghavendra Rao Ananta <rananta@google.com>,
	Atish Patra <atish.patra@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Atish Patra <atishp@meta.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Skip deferred TLB invalidation for empty unmaps
Date: Wed, 16 Dec 2026 10:55:32 -0800
Message-ID: <179744729926.1095271.11925617373057608312.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v2-1-ff10d6b582f3@meta.com>
References: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v2-1-ff10d6b582f3@meta.com>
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

On Thu, 10 Dec 2026 13:45:29 -0800, Atish Patra wrote:
> Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
> for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
> stage-2 FWB defers the invalidation to one range TLBI after the walk.
> But it gets issued even if the walk did not find a valid PTE.
> Before that commit and CPUs without the above features doesn't issue
> a TLBI if PTE is not cleared.
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: Skip deferred TLB invalidation for empty unmaps
      https://git.kernel.org/kvmarm/kvmarm/c/33f28a6b28a7

--
Best,
Oliver
