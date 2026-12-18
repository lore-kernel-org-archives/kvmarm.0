Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583458;
	b=SaXLjXkvzDz/2GZo7RvO7gn7hDnYD4zDD2mECJn8t+C1KCzWCCx3XSfR6k4gHfm8MlMm
	 bScJ1Uues8/GPi2r5CLLp0na3tK/GLY3CYgTmtTop6yeMhBEk412zfxCyYqM4ZVDts1GC
	 PQj0cF2t79r7ZB6Xzjqfp6hXWmvfjCQttlIHrRHkZ4vDoEUYniJnxY+rAR5eMKg/Cvcw4
	 O7XVyAeUB2kHUf7KhlytUTGuFnA5R7dbuA2S7lTRl+mcI2Y4d0vRhkLe4TxdSWc8OQrxW
	 5G94r0aH7mxwpqukFUGF2SLDaZoxzEPTsYpaz2FtaoY7yh7icgr/zguycXCjVuto4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jCRDLFYKbCqlnFt9XrO/0QhdNnd7HnSTRBMBOHY2zT0=;
	b=Aji3WTTxcoBbq0POwMG+uCW74NJJsxJW2m0MYHVtwuv8bRK3cmwnqvXTAISwAqWq/GQc
	 YpVRfa+Y1aJ9rMY/QOc3wWhasR5JOOEolfM7eRHN0QM/5dUCRzuITuU72V1SpOsRVZ46X
	 OoBQIUzvvNKVB+YySZWiEXpmp8DU62CexAfIV5+xJ4Q+uMzGIgTytlXsinjGx8FiFhJfJ
	 JuuVFphYbrzzJ1hv8GPF5WfPT0peJuE6eRR9cCJW48IJW3u9rd+w3Atfox69Hue/uMUT0
	 hu7WLzmyi5P63c4R8sNlGoQ4QvxRAYLPZ8eO8rEJ97Oz6tduNUQNyaLtoY0H0Oeikeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0Oe4nIY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E981460A2619
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0Oe4nIY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB28C1F000D9;
	Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583457;
	bh=jCRDLFYKbCqlnFt9XrO/0QhdNnd7HnSTRBMBOHY2zT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g0Oe4nIYST1zMP9keicMCxXMX/ifrp8hHGAcDs/WIQar/jhnAxHYKDJoyPZAJjfnX
	 Q4aHP0Fw+xuMfkmV3+8eWsId+czKKiFeinl0pdLpDfkJgCJQoRiR8EkEvsGo7FrrC7
	 Qc0yGbekQPlf7WlcqWb8stZuhIWRPY5Kp/olthLoZNjz9zaemTmmmX/mu3IMotkxPh
	 f0MmoqT3eJhlEiqGpNovre9eZKK1jQLPPCLzqJRrJwvB62U1l1Y58eNfABHs8aoGBV
	 EHzvA3bPPsfM8ror30N7AKHNtQM0aOn72tDZHu9+VApskaXWX3hLmrg8P73jtUC76l
	 RpQbqmev5wa2A==
From: Oliver Upton <oupton@kernel.org>
To: kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
	Oliver Upton <oupton@kernel.org>
Subject: [PATCH 03/11] KVM: arm64: Keep implemented counter mask EL-independent
Date: Fri, 18 Dec 2026 00:44:03 -0800
Message-ID: <20261218084411.1798759-4-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218084411.1798759-1-oupton@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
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

From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

kvm_pmu_implemented_counter_mask() derives the counter count from
kvm_vcpu_read_pmcr(). For a nested vCPU outside EL2, PMCR_EL0.N reflects
MDCR_EL2.HPMN instead of the VM-wide counter count.

Consequently, processing a PMU reload while the saved context is L2 can
clear and fail to recreate state for counters reserved for EL2.

Build the implemented counter mask from nr_pmu_counters instead. Keep
the EL-dependent HPMN restriction in
kvm_pmu_accessible_counter_mask(), where it controls guest access.

Fixes: 600f6fa5c90c ("KVM: arm64: Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 98cf3f72f60c..1cb1e662a99f 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -320,12 +320,12 @@ u64 kvm_pmu_accessible_counter_mask(struct kvm_vcpu *vcpu)
 
 u64 kvm_pmu_implemented_counter_mask(struct kvm_vcpu *vcpu)
 {
-	u64 val = FIELD_GET(ARMV8_PMU_PMCR_N, kvm_vcpu_read_pmcr(vcpu));
+	u64 n = vcpu->kvm->arch.nr_pmu_counters;
 
-	if (val == 0)
+	if (n == 0)
 		return BIT(ARMV8_PMU_CYCLE_IDX);
 	else
-		return GENMASK(val - 1, 0) | BIT(ARMV8_PMU_CYCLE_IDX);
+		return GENMASK(n - 1, 0) | BIT(ARMV8_PMU_CYCLE_IDX);
 }
 
 static void kvm_pmc_enable_perf_event(struct kvm_pmc *pmc)
-- 
2.47.3

