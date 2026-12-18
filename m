Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583490;
	b=skRKDH585MA05jaXt2Qiy2rBEhhy0GxvFHdMlLNAfoidiL97Tv4E4YgCGaEuXtm3gBZl
	 O7DJx+8cgP5kflGBqn7BMZITNX/9B47eCeiAC1aDkF/XCwssn4ii6TkjTaomhUkFvpbdh
	 cqlqT3f9yq+ltxNAlM0048qWi/a2PnQFgENWCDAPZQEElrU0HQaJRWgtQNNXhBgfRpV3W
	 vDV0WwhaYnTHDsfOo+0hJPuN1HwF3lekcUJOJ0GS6oZDlJ3QeXxuDeSV+wG2ql1Hrq/5Z
	 xV1shynSeTq81Hff8D+/4F9x3ILR8MFe/dFv2WyWJf+VEnkyBlTLy9cbZkloxKQ0iWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gEaySmZAu8R1ubqoz6fH1BdFcN8ennY8GSKKbHFpun8=;
	b=q09ARNI6SVfGuYr4sDAfK9GP5sT2N6cHp9ONLu25x3bdDLL+Qifb+DBJ3aLzRLY9ZxY8
	 gRBoViMkoBhNfol5+5EeJVk1HtzoQgxGPscNRw7vtp8Xzb44Pb5hH/JN4HsTr1uFmlObD
	 CWDw+SGOEGHoo6WlB5vPcbUjieg03w8sGof0Akf1mFgmWDgWYQSmjHWpLg1NS0+RVMK2O
	 j0TJZMYnUMbtk1h1HNyRS/cni/Ohi5Dt+bzhOyCSaNqBVOOrpWG7/opgVdPNyJw2P3taB
	 VUKAVbG+BRaRGR7AhFuyTNuwYJQ9XED7MPoL/wSges/xpB+P6nAi4a6OOUKccKSzGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp9wgqR7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C833606A6B6
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp9wgqR7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C71871F000DD;
	Fri, 18 Dec 2026 08:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583489;
	bh=gEaySmZAu8R1ubqoz6fH1BdFcN8ennY8GSKKbHFpun8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xp9wgqR7/zKE9W1CpSPBuWv/jsenvtCYoWyRmDEgO0N3+81mdzj8x9JjKsiT8SjeD
	 cXk7iL+OlH1RZLhCWLlZcuHUyYghGaHXYWSqQ52iLLmkPoR8C6FNRFDcVnLsxzI+vG
	 yLj6YCLf6xas5bZaUaG5QliKZpL8cOsH6f6MNSG82sBtHTIqn9okohwmNvdD2tSqci
	 pouQiqrhMrhC3rJ0otBWhU0A+s2NOKZsvlfljnZONrltEFCGU7iGifsFVOz2oAmYeZ
	 eNaVDaZW9PTWfb6B5kK7xjevPG+TEtsDJXPVEYxkTLokQOnK6OVINNjOrZ/HoLiR7I
	 2yuiQbBvtyROg==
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
Subject: [PATCH 11/11] KVM: arm64: Respect EL filters when manually incrementing counter
Date: Fri, 18 Dec 2026 00:44:11 -0800
Message-ID: <20261218084411.1798759-12-oupton@kernel.org>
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

KVM emulates the software increment and chain events by directly
incrementing affected PMCs for the event. While this considers the
programmed event type and whether or not a PMC is enabled, it does not
check the filter bit for the current EL.

Skip over PMCs that filter the current EL when propagating an emulated
event. This also highlights that chained events are completely broken
with the emulated PMU, as the event is propagated only after taking a
PMU overflow IRQ.

Fixes: 7a0adc7064b8 ("arm64: KVM: Add access handler for PMSWINC register")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 1a84a8ccfc48..0a8642c23635 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -24,6 +24,10 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc);
 static void kvm_pmu_release_perf_event(struct kvm_pmc *pmc);
 static bool kvm_pmu_counter_is_enabled(struct kvm_pmc *pmc);
 
+static bool kvm_pmc_counts_at_el0(struct kvm_pmc *pmc);
+static bool kvm_pmc_counts_at_el1(struct kvm_pmc *pmc);
+static bool kvm_pmc_counts_at_el2(struct kvm_pmc *pmc);
+
 bool kvm_supports_guest_pmuv3(void)
 {
 	guard(mutex)(&arm_pmus_lock);
@@ -478,6 +482,7 @@ static void kvm_pmu_counter_increment(struct kvm_vcpu *vcpu,
 
 	for_each_set_bit(i, &mask, ARMV8_PMU_CYCLE_IDX) {
 		struct kvm_pmc *pmc = kvm_vcpu_idx_to_pmc(vcpu, i);
+		bool counts_at_elx;
 		u64 type, reg;
 
 		if (!kvm_pmu_counter_is_enabled(pmc))
@@ -489,6 +494,20 @@ static void kvm_pmu_counter_increment(struct kvm_vcpu *vcpu,
 		if (type != event)
 			continue;
 
+		/*
+		 * Check that the event is configured to count at the
+		 * current EL
+		 */
+		if (!vcpu_mode_priv(vcpu))
+			counts_at_elx = kvm_pmc_counts_at_el0(pmc);
+		else if (vcpu_is_el2(vcpu))
+			counts_at_elx = kvm_pmc_counts_at_el2(pmc);
+		else
+			counts_at_elx = kvm_pmc_counts_at_el1(pmc);
+
+		if (!counts_at_elx)
+			continue;
+
 		/* Increment this counter */
 		reg = __vcpu_sys_reg(vcpu, counter_index_to_reg(i)) + 1;
 		if (!kvm_pmc_is_64bit(pmc))
-- 
2.47.3

