Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583457;
	b=TuNPEk7vh93N4RWrH0XT9N2mn6dIc/YjqZJG76QRxj93lY5kDvmrGaVti9d+bM9nWRON
	 H/qbP4OG/xSWZqPND7w8NakFpqxz0OJacemJBvD3HSeEfKndvyqEjzfNsj79jqTD9Zx+q
	 tV7UyUyIjZGTfxEc32hxzF225AFfmP8NIkC+zN+miH5TLUc82WBPcwh00jh0XsNovbjnN
	 WU+9a6Y1t79lfGnjESTdv1qgNGacxCoMmmknRS/BIcsqrY2wEfJ1MHXTgpLmTUJhXVrAs
	 C0imd6ykBKZQM192vbBVkn+D7XrS/Fghu5kqsoZLWcXmMXfen00Jf+QtVEYkkcU1X7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=73x9NHNJJhVh1AfYbwn4kACTOlpvkGBHekPorQ0KXiE=;
	b=nyLC/hX6dGQTTtKXJ9Wn4lKZ+z4o5ZfY0RsQOprho7xKj/5kn0Et4kLQKXBTRyvezIhA
	 Q5F0Om4dppzWCD80Gdagj/x1u0J1tJvMaYhWJ88uPHOAgpwmd85+KPo4ith38SJ0PJs6c
	 xTSUoDgA3yfdoajsy1r29Xm67lTkr3f9momxYRMkYjFwox4wczeFicw059d49deI3LrF0
	 zrDLGVmO1GGIdIbeRLWgugqlwOci7H+IAofv0q3pN6ghnB3BM2IhCXRT4fLOm0sBxUx0K
	 xeFIWmz4y+f0Scmwq79FcYjYzIuKXa42Akg9X3J57ywVK/eDy1H50B3S2Xswt242DRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O7Im/eph";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD2060A260F
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7Im/eph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24181F000DA;
	Fri, 18 Dec 2026 08:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583457;
	bh=73x9NHNJJhVh1AfYbwn4kACTOlpvkGBHekPorQ0KXiE=;
	h=From:To:Cc:Subject:Date;
	b=O7Im/ephtqUdRt63txqWtO1hK05twMT8t2MNLULSUjkIcLNHxBFYYJSvRvOMg2PxG
	 19PnfdRpBUvy18d76PyXNp5lu/oki2GIqGGAvlL3f2ojDYwqR1Gev2XQUw49m8wMY8
	 0Y8Dd0R38/B5+nQeHlnbU/V5F5vouPYOW3KsB5ms/ra7p28KHfOZpLm57V4LwcXQ6u
	 rf3CYe+xSe/ytSWPUmYNPOZP8vZv7pXLWYjd1J3Uxx6u2nfIc7OxThI3vUIjgB3uBj
	 G3tsqX1qh5eXD5cJRJjYjAOc4HN/Lx1wZE60deU45Za9KbX7TIqE94bPjWyf1VIMYy
	 GWoCbEFSD8C9g==
From: Oliver Upton <oupton@kernel.org>
To: kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Oliver Upton <oupton@kernel.org>
Subject: [PATCH 00/11] KVM: arm64: Pile of fixes for the vPMU
Date: Fri, 18 Dec 2026 00:44:00 -0800
Message-ID: <20261218084411.1798759-1-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I've picked up a small stash of fixes for the vPMU, almost entirely
dealing with nested (no surprise)!

Biggest issue to call out here is that 'global' controls that live in
PMCR_EL0 and MDCR_EL2 are not well handled, as the implied change to
event behavior (e.g. filters, overflow) do not actually take effect and
stale perf events continue to run.

Besides that, I've grabbed some of the fixes that Akihiko had posted a
while back for correctly handling the effects of counter reservation on
guest-facing surfaces while always giving the VMM an EL2 view of the
PMU.

Applies to kvmarm-7.5, tested with a nested guest on the M2 with a local
hack to expose FEAT_PMUv3p1 on our entirely fictitious PMUv3
implementation. I also tested with some LLM generated crap for the
specific cases I've fixed.

Akihiko Odaki (4):
  KVM: arm64: Freeze counter count after first run
  KVM: arm64: Mask EL2-reserved bits on guest bitmap reads
  KVM: arm64: Keep implemented counter mask EL-independent
  KVM: arm64: PMU: Preserve EL2 bitmap state during migration

Oliver Upton (7):
  KVM: arm64: nv: Fix cycle counter filtering at EL2
  KVM: arm64: nv: Respect MDCR_EL2.HPME in kvm_pmu_counter_increment()
  KVM: arm64: Invalidate the backing perf event for PMCR_EL0.DP change
  KVM: arm64: Invalidate perf events for PMCR_EL0.LP change
  KVM: arm64: nv: Invalidate perf events for PMU fields in MDCR_EL2
  KVM: arm64: nv: Invalidate perf events on nested transitions
  KVM: arm64: Respect EL filters when manually incrementing counter

 arch/arm64/kvm/pmu-emul.c | 113 +++++++++++++++++++++++++++++---------
 arch/arm64/kvm/sys_regs.c |  27 ++++++---
 include/kvm/arm_pmu.h     |   2 +
 3 files changed, 107 insertions(+), 35 deletions(-)


base-commit: fac859ecd6fe989a322ca8c9e8dfb2a3428bf207
-- 
2.47.3

