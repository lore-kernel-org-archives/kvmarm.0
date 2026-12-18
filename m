Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583459;
	b=yRry6UtAKiq6930PgmFGs7/C5Pt7uJfGpWTR4YmUVUaNULba4lWHjsC1I20/NfURxyPV
	 CCmDwHz2RAcfyvF/fXttVzlCOURtpP2FXq9/CIece7XPFZ8zmU7EV06rqouWQJACq6C8r
	 0YXYWifD+d22zp7w44tQZ/TM8ebXOuTXiamKhlC7o2v4kISnEmA4kPhINhoJwKQyzm8A0
	 ZbBkOZS/WBRd7t/LMX3dbFt+I5wvBprCWwSnbqq5AUmH/MVr6wzT6ulQGMknU2oOtrXxw
	 z6kBDbEFrERnh3vlBhbDUzp0VHP1JZjF6sh+2gQpDQfPMxVLBiaBEQOVlOwTFQ0uqPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Dayp6zgg7lfQRuvvhrR4NngyEHC1lJH7m8rCVcmkqww=;
	b=AVt3NZDkf0+67pbCpY8XhBtAE6P2NKMfB1N5CCROwhacxSL9M/0sPkV/Mr+QvtXf7wW+
	 eEz41XM8deM8jKMuBizQw+XjID3hd2aQZrRan53oBtQPBg36gpDzDuR1YqTVUux5Gdrjm
	 AlXDDKBCyCNPNkccNdgbjxFAzCetLW9XN9/HcVzD5fRVcrzubJgeifvtzlmYtexz026bO
	 PYIgF0ut15ohTQ4xSazF73HVxOLLIp3wVTFfv6NfFtBAME8cFJ5wtMsdOmMTTRNei6eoH
	 FtjLhNjyaVAFGGYhEKv/52VTWvSfxgb0mPmaPrqg2wjf27Akek4VAXdNaFBZeOVtq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSnFAaLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0C560A2626
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSnFAaLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7531F000DC;
	Fri, 18 Dec 2026 08:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583458;
	bh=Dayp6zgg7lfQRuvvhrR4NngyEHC1lJH7m8rCVcmkqww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MSnFAaLDiZWq64tQqAEZdc0uSHTIlQTjkMqLQnGnQo82KpBCkGqT9fEySEQpx9z2X
	 ULNBrva93C8YEinDmmMlRTyC0rBmdDHZ0RCkUUjuf3Oa+ciswQNaIJIGuXQn9wvAMX
	 4/7GBBNzEXTDR91BAhTh/WOmAFZiJtO5AQEngf5mcTYuEdtLNuexy+DEe1e5LiMZor
	 rfkTfKF8OAzYCqYSWE2eHi0j1poACxHPP54y4S6nE98G08ZnPkySLYRwe8N9tkoC8l
	 p91w5pe/u5L3zW0ZxpPkxXu/W+nAydGv8zjJZ8lLpGKucrP0hIbvDDSeNLmOahHTAe
	 CReF8f9O12Odg==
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
Subject: [PATCH 08/11] KVM: arm64: Invalidate perf events for PMCR_EL0.LP change
Date: Fri, 18 Dec 2026 00:44:08 -0800
Message-ID: <20261218084411.1798759-9-oupton@kernel.org>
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

Changes to the event overflow require reprogramming the backing perf
event as the period is calculated based on the overflow. Invalidate the
'first range' of PMU events when PMCR_EL0.LP changes. Opportunistically
replace the open-coded mask computation with
kvm_pmu_accessible_counter_mask() in the PMCR_EL0.P handler.

Fixes: 11af4c37165e ("KVM: arm64: PMU: Implement PMUv3p5 long counter support")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 87162baf6171..b0a407e84df5 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -581,6 +581,8 @@ void kvm_pmu_software_increment(struct kvm_vcpu *vcpu, u64 val)
  */
 void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
 {
+	unsigned long counters = kvm_pmu_accessible_counter_mask(vcpu) &
+				 ~BIT(ARMV8_PMU_CYCLE_IDX);
 	u64 old = __vcpu_sys_reg(vcpu, PMCR_EL0);
 	int i;
 
@@ -599,17 +601,20 @@ void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
 	if ((old ^ val) & ARMV8_PMU_PMCR_DP)
 		kvm_pmu_invalidate_event_mask(vcpu, BIT(ARMV8_PMU_CYCLE_IDX));
 
+	/*
+	 * Unlike the P bit, LP only affects the 'first range' of counters,
+	 * regardless of EL. Unconditionally mask out the 'second range' of
+	 * counters, i.e. the hyp's counter range.
+	 */
+	if ((old ^ val) & ARMV8_PMU_PMCR_LP)
+		kvm_pmu_invalidate_event_mask(vcpu,
+					      counters & ~kvm_pmu_hyp_counter_mask(vcpu));
+
 	if (val & ARMV8_PMU_PMCR_C)
 		kvm_pmu_set_counter_value(vcpu, ARMV8_PMU_CYCLE_IDX, 0);
 
 	if (val & ARMV8_PMU_PMCR_P) {
-		unsigned long mask = kvm_pmu_implemented_counter_mask(vcpu) &
-				     ~BIT(ARMV8_PMU_CYCLE_IDX);
-
-		if (!vcpu_is_el2(vcpu))
-			mask &= ~kvm_pmu_hyp_counter_mask(vcpu);
-
-		for_each_set_bit(i, &mask, 32)
+		for_each_set_bit(i, &counters, 32)
 			kvm_pmu_set_pmc_value(kvm_vcpu_idx_to_pmc(vcpu, i), 0, true);
 	}
 }
-- 
2.47.3

