Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796592250;
	b=lcIC6r6pPeX0seA8m99JitfJyIhmBBw2dVlm1P81vKzJfr0e6fXiJHwYDftkZUzAbziL
	 wrxEjz3HrPMBDpswTQsTBkgLZl+iH36VyGiYyrqNoXlDmNdr0hOP+QjWruWVdwJZclc9r
	 QN/benH1WJA0JdCy49AC0gOukI71U+CMODKu+W99Lh0/ITYLjWRlpr6Cp/cYE9prhrIoo
	 K3NYgLL/DedSJhqrF4lzS3Y/RVaSeRBB6xPyLP2OfR8FzGIwCFDHO1xRlJHDdTSOi/pE7
	 g4CwKJmPF4aQKcU5oqYlCBpd5xEibRGUMtm3+jPbYZETVg5gLeGnCY+4yDJCizIY3vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592250;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DMNvzSj1pidvQadJjlLRrv8J2IPu+qX08SP9GfjW268=;
	b=2P6aJy0cFLdeu/5m8bFQRrgHUm+XlxOHeRSxr06KGnGvocKwQq10ZmRERyLTsvl9prz8
	 5pRq5ExunN9pMPKWIF6P7KqObF5UXeH1iXLWOZOl5wsOkZrk23fWOoglLAasu441v0MSy
	 iR0OI9h31an2+bcU1x7TjyGTk/k70YKH+zDCKeA2IxcVCmlWAs9acqDhNrts7gJY9FQUj
	 OMbFk1AJ5ViznV9bGL/+jedYLRogg6GlUQw9M5376zN7n8t3rdiTAUNpNIlIODNfTV9MH
	 w2/SQyM/0hZCcNLWAvQZpe/PV+MXrHG4Ng/KOgCrlYk6ko2YGci/BP2JsYgIs28oq1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp0b2Svg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43378606A31F;
	Sun,  6 Dec 2026 21:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp0b2Svg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796592249;
	b=fMua4PSE9AkqZokA/9peFxUMlc+OiuyHKO9FN/pTm65aKD0eWkEvc8IZ6ySwM0Y9pjGk
	 myao+/D+TQa4dY78mmN8h1qFwDQ9EZpy3uHjzjPfMCBNpUt0+LTQRsmiwBwFlR2yzeJ3/
	 xtTb4kW250dpc6prUnNUecTK8KYr8rW6rwd+V+RHJxQhCtVk1cCKOl0DWKQJIjjAQb1yG
	 LJOzQRR1yw2DV3C9u3F3ImP/xU39iAHi8P6OSW+Ohr8s/yOnhwxqmcyHMzbWl40z0K5AW
	 84BzxWBMof1Pa3mAKfg5V0W+lEa5NHtfywpyNXD0xbylqxm9EMl1L30xb6g6+5P6xuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796592249;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DMNvzSj1pidvQadJjlLRrv8J2IPu+qX08SP9GfjW268=;
	b=g5JVFJ2Zsj4VLgOMo+KTDrqSlDYVNNUG5h51IKSCWwImQY+2HNa8sQ7v/YFWKh/IwIDQ
	 1h6LJ4NEL/EtDCZ5kYpbcJHhzYJN7VQnN9dtBu8mZXxUp5VGCGF3GR12Utr8zS6lhP4pU
	 VCNP5bq9R79qlSHK/LEAN6NyZKha7S2MzMprAkMIZU+0frYV6aZGDdjDkmis8Gk/9NUFl
	 y8LgZTy9I8CfmRyd/RuYdBBhLwpeda2Q/mYCueWiCMjkGcpRsBuGJsklVMRopPTk+k2y8
	 YOR/IgMnkS3CKzDDnJVaEAHXJFYBKmVzBzpHDy+w1GHsGquKxLFPukHNA+G5dPKMZhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 659941F0092B;
	Sun,  6 Dec 2026 21:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592249;
	bh=DMNvzSj1pidvQadJjlLRrv8J2IPu+qX08SP9GfjW268=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Tp0b2SvgoM2sPR7tfK5nwuqzBnVNlrNp1i4ZacT8mp8EzB3PfgvX7l2wBOpV6h6mc
	 X91JsPn7xJXBiD8RKQSafYSToCPaic8C3n5fbUlHIpaoSukaM5mvATPL6x/qMlwc3r
	 kb9t2iLET5iQHUkStctS9ab0ZqHXd2mjB6HqmSgM+KoJikSkhk6I8xYotj3NnZgABU
	 W+Acn5OjB1/BEd/285EiIv1SQJTkUybk/fDG+tcbTiXjFy2vy5tNh2ouUZb9/8c7pu
	 1exhGKw6SfMxrB6A2n/M9yVNbuW2FxHhwKlliLmRjglPpYrMgLxkTIZ9gnngEAQpim
	 msQKsgHLN7dZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA7DD50963;
	Sun,  6 Dec 2026 21:24:08 +0000 (UTC)
From: Xuheng Li via B4 Relay <devnull+xuheng.cs.columbia.edu@kernel.org>
Subject: [PATCH v2 0/2] KVM: arm64: vgic-v3: Fix the emulated active
 priority for non-default BPRs
Date: Sun, 06 Dec 2026 21:23:49 +0000
Message-Id: <20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNSw6CQBAFr0J6bRN6+CiuvIdhAU0LnahDZmAiI
 dzdkQu4rEpevQ28OBUP12QDJ0G92ncEc0qAx/Y9CGofGUxmKjJZgWFQxpBjy7MGwcmpdTqvWOY
 Z5WXFXU0FxPXk5KGfo3xvIo/qZ+vW4yjQz/5vBkLCmqWky9mYguXGPmX7XF6dtqn0CzT7vn8B8
 0WDScQAAAA=
X-Change-ID: 20261204-vgic-v3-active-priority-5301356cb914
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Xuheng Li <xuheng@cs.columbia.edu>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796592248; l=1518;
 i=xuheng@cs.columbia.edu; s=20261028; h=from:subject:message-id;
 bh=ZR0lCDz5FlOG2i7REgR4iuTpQ/QxriDAE5z8bVp2Zbc=;
 b=LXYDuEM3YrAa38O/TOihC0Ae1UBgBxhjHPug7/Dy7BaHMwN4T1PHaGiZ+1rz5X9UDPCdYPVFM
 PrW86tzJG8aB2yX5Mghj6FxNDKXLMfJJbeYBRjmNeVDGy0ktAhSU2ZD
X-Developer-Key: i=xuheng@cs.columbia.edu; a=ed25519;
 pk=L1HVV+goqxYmEMO/OXakL6uf9isSpgk2QrLlFqyZ2Qs=
X-Endpoint-Received: by B4 Relay for xuheng@cs.columbia.edu/20261028 with
 auth_id=1349
X-Original-From: Xuheng Li <xuheng@cs.columbia.edu>
Reply-To: xuheng@cs.columbia.edu

When KVM emulates the GICv3 CPU interface, acknowledging an interrupt
with a non-default binary point sets the wrong active priority bit.
Patch 1 fixes it, and patch 2 adds a vgic_irq test for it, as Marc
asked.

Tested with vgic_irq:
- QEMU with kvm-arm.vgic_v3_group1_trap=1: the new test fails without
  patch 1 and passes with it.
- AWS c6g.metal (GIC-600) with a stock 7.0 kernel: it passes without
  the trap, and fails with kvm-arm.vgic_v3_group1_trap=1.
QEMU's GICv3 model has the same bug (since v2.9, still in v10.2), so
under QEMU the new test also fails without the trap.

The patches were drafted with an AI assistant (Claude) and reviewed by
me.

Changes in v2:
- Also fix the preemption and EOI checks, which v1 left inconsistent.
- Add a vgic_irq test (Marc).
- Move the note on AI assistance out of the commit message.
- Link to v1: https://lore.kernel.org/r/20261204-vgic-v3-active-priority-v1-1-9ce5187224ce@cs.columbia.edu

---
Xuheng Li (2):
      KVM: arm64: vgic-v3: Use the minimal BPR for the emulated active priority
      KVM: arm64: selftests: Test non-default binary points in vgic_irq

 arch/arm64/kvm/hyp/vgic-v3-sr.c              | 36 ++++++-----
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 89 ++++++++++++++++++++++++++++
 2 files changed, 111 insertions(+), 14 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-vgic-v3-active-priority-5301356cb914

Best regards,
-- 
Xuheng Li <xuheng@cs.columbia.edu>


