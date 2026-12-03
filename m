Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325433;
	b=0azU3x1tyKs104vxrihvsZa/BZlhrTga+awzngyg5zcs+zSoGPsSZrohPwZ8M6DdrHGL
	 nlaVJtPg+6aityffIaUJGjxGpqlP4awc9SII76KHKOqeityeujCnLOIOWODq9w7xP3ZEX
	 76r7ZO44fClOxIKxVtJVSTZ95hPNbuBN/4/QkT29bMfL56+aj7ZgO8/BVyqELhYSNi+2T
	 fCp9qhgrGmFCOC0yXWf8+Di/glhVUyLOJYvOPjS9sEaqsmkuV36pDP7ety44bXKH5tTPj
	 bJzwpCoGCmWXPDlEklGh5Qea3XFDaaAw5WDL59pgIB4e1TSZzMY/Xac1ADM0F798uDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tcd3NS26dYZl7MTwBl875bSQP0w47RiHtQHRzXXRHeE=;
	b=m/7ud/qNaGiAVQ03aVes5K1tMpam5HyzLQwnseAq8fqoah6GuXmPNjyLevoGGyvNLXVM
	 6Gmx7zv97HCFIkdfHD/QNYkoBavrYF1edk1Jqb0C0TapVLjb1ROU2UuETyCC32Igez8ux
	 9s/SnLE4sqhtC3aUW8WvjC5zIWFyMnxwpqbnL7Ya3iTpxbO1dNyngiQtkuzGy3rNjTEyt
	 PLa5BDIaDVHqfzbeY/pSMyge3CpuYZJYMBF51X+b/LIHOv2R5B7z3o1AU0zA9OpyFZWDM
	 5hJELQ1l13nDWw1XQi0wZzEjP068kfG2A30IrbsCITQ71LzGN/qkTokpjqjOA0+0jTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epAkMHi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F883606A333;
	Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epAkMHi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C221F000CE;
	Thu,  3 Dec 2026 19:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325433;
	bh=tcd3NS26dYZl7MTwBl875bSQP0w47RiHtQHRzXXRHeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=epAkMHi9gE7rt9n+wlxumjMpCHbkZTquUx80uAv85zi7Yqi5LxTXZbw2Y9u0CEiZo
	 0kSSo35uY58ByjSM+w5xfs1+xV2MmXVR1EaLetyZ1sloSmqgB5TNpVnAwzb+0rsYAM
	 l/2v/4Qwjf21THSybP4AvNPzpQqL3hGogkDC3BoTPzbINja9HsI0k99xoEQz/qlvuO
	 qSgTu5TahZZbO5/l3Qk3xXzU3UgaAIvURqYKwCp8kEaGomrf0Yt9N8TvSCngVvE8Mp
	 IWKbF13GbJIIl1LiSoYWRhWNu0kXGbJ4e+6xAMleYfh8R6NZOqVjr7C/TLC97H+1yg
	 Dz2GQl3gcO4hw==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Sebastian Ott <sebott@redhat.com>
Subject: Re: [PATCH v10 0/3] KVM: selftests: arm64: Improve diagnostics from set_id_regs
Date: Thu,  3 Dec 2026 11:17:08 -0800
Message-ID: <179632542464.3552036.15136577810911581258.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-kvm-arm64-set-id-regs-aarch64-v10-0-d5a6aba69d19@kernel.org>
References: <20261105-kvm-arm64-set-id-regs-aarch64-v10-0-d5a6aba69d19@kernel.org>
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

On Thu, 05 Nov 2026 11:47:18 +0000, Mark Brown wrote:
> While debugging issues related to aarch64 only systems I ran into
> speedbumps due to the lack of detail in the results reported when the
> guest register read and reset value preservation tests were run, they
> generated an immediately fatal assert without indicating which register
> was being tested. Update these tests to non-fatally report a standard
> kselftest result per register, making it much easier to see what the
> problem being reported is.
> 
> [...]

Applied to next, thanks!

[1/3] KVM: selftests: arm64: Report set_id_reg reads of test registers as tests
      https://git.kernel.org/kvmarm/kvmarm/c/dce6b987cd12
[2/3] KVM: selftests: arm64: Report register reset tests individually
      https://git.kernel.org/kvmarm/kvmarm/c/3ce2c97cae1d
[3/3] KVM: selftests: arm64: Make set_id_regs bitfield validity checks non-fatal
      https://git.kernel.org/kvmarm/kvmarm/c/62927ea99e33

--
Best,
Oliver
