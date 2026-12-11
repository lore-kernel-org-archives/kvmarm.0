Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013398;
	b=DYkMxH2tZAyVUsZTaK+2vuky6JKE8aRZCIvSvsSDnHrLOtgodO6+4WztaAdulcSAnUx8
	 KoxBc/5WRsQRdkPOQcpPQ0ig+hak2K97hXI1F/GJZyMezj5+fSYB02gMDpfcRouPufBzi
	 2kiVT2XPZxJceBrCkwiwXTaPmtt7dWPHwpRqM7pXa2ABZqckR3ZA2Y98BuxCqe3vKCOS6
	 iL5EkCU4lrwpjW26iBWDq2jxr8TXWd500f+WfSTpvW/kTEAMPyry9XFj0p0MsC6bg3zhv
	 ExlL9FZ/hiKStapbpWa1iURg4iyTmcK7xn9BdA27aHIPqUKtQFx8MhRHHshFvS4X5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LCKcvCFbrSg8N/O0oXoOA+TQ5lO5y4chnoqb8zy1u48=;
	b=prb9SgVG1IAZ3XyLBAuPRaYnabQvFDkmk08QQzHYHmsMrsSlHOJbEHZRIX/7o9ge0eOp
	 zOGYNKeZTAWcp+RS2s0olNTtQIwoNNpFoeuBp8z7vNooyWY/bPF9JNB7Ff4ujUUw3ziC6
	 TnPXLWSnwwOxsa+GsX00XiMHhS9+WPkdK2XB6hXD0Q/h3TuxqYZqR7MhyUKsmwDEY2joj
	 /xJTj7OPI2r3wGrvDDPk7xNZPd+EjSu8Ld4OiiCyKds43yEMdpgymJWoObXo4ylUzq+s6
	 JSevib7WtehLF8CeBMxCdDQdkwajKi1OmxhAgjOowa5Zl2OwSzaG38Az5VDhglk/GFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0cmjrJW;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A507D606E311
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A507D606E311
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0cmjrJW
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57eec0f63e8so1407862b6e.2
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013397; x=1797618197; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCKcvCFbrSg8N/O0oXoOA+TQ5lO5y4chnoqb8zy1u48=;
        b=M0cmjrJWtZTmx1CRa/IjjqOIH3tCmiu9S8Frn7dYmLuUPycblpKY+qGpSGy41SdepR
         bJ0ptHysQ1TLVxhI8HsDZHkcK5+C24thvNufFxikK50UkHSf7i4ql2XZg1k0zw7djASb
         K239hsCrPEd41RfEkfgOP53SuAXzPit1+ZjwAnL/0VkycgiSG6Fff6o5fK5hFDldhOfC
         WVF5M/YwSKkjLhbyFBEbsryZ99yVE0wsLo0N63f4LcM/wKS3ss/6wNXmnU7tWMGm/7e+
         ya1CR4yFCckNYuq3+tJrJn/gtrurEvnzwsBnFqmri+2166kBu2ff76K27ZwKsir9Xem2
         oCpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013397; x=1797618197;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCKcvCFbrSg8N/O0oXoOA+TQ5lO5y4chnoqb8zy1u48=;
        b=qzEo9UtpsYbQAQUUeHgeCC9Qha6id6/5h0oq4n1jKCKo6dymEadjstafB3RoodCpJq
         K13veJX7AFTNwsUeuIiQU8BN77mEZidvOXcMft3N+4wvpklDtqKCVWxmGfut9gRMfFyR
         x6m6HO2vhXIo4aPXAi6bd0THbmXjnk7aKgaouvkaCkV4/8kSn2aJOQCMKBtMWw/Utst+
         Gx5cryKCqUsiYKAVWxT/gT9MyCY91jpUlUl2MR2HPdthJlHRvxMRgDrGfEe7HfpvSFcT
         CGlBzDEWONq8VTg13W6yAFxlmTL5YqeGJy/n3KnuFh6VVVJHvhS1FUOfwT0ouRbRBCIl
         KryA==
X-Forwarded-Encrypted: i=1; AL+hErHOTA8myU6K5Q9f1CsNRkgLf8OVH7vQcSXdkyxC8nWweNvj2gV4yhS7BnaxZ4u84L93MzHXaQY=@lists.linux.dev
X-Gm-Message-State: APuU4Z92jR5ROQBo7Gyef4McWme1NFzJPoIPoB4PKzQp5SDVVDh06Yng
	422w2AsWLJCscCFE3Ds3uDdxAtBbTxPWKgQ7vbjzzjt6ZkfDpt8EjXH7VU9kl5cZzHvhaZgs3op
	eKIkjVeUjz9/MfnFmgdQJie6SqA==
X-Received: from jabhr24.prod.google.com ([2002:a05:6638:7018:b0:622:f4e0:6aa5])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4705:b0:4a1:296:adec with SMTP id 5614622812f47-57fc6289063mr4053769b6e.15.1797013396468;
 Fri, 11 Dec 2026 10:23:16 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:32 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-26-coltonlewis@google.com>
Subject: [PATCH v11 25/31] KVM: arm64: Emulate mismatched LP and HLP overflow
 widths for sub-partitioned L1
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

When an L1 hypervisor sub-partitions its counters (vHPMN < N_L1) on
FEAT_PMUv3p5, all N_L1 guest counters lie below physical MDCR_EL2.HPMN
and share a single physical overflow width bit (PMCR_EL0.LP), whereas
architecturally counters 0..vHPMN-1 use vPMCR_EL0.LP and hypervisor
counters vHPMN..N_L1-1 use vMDCR_EL2.HLP.

When vPMCR_EL0.LP != vMDCR_EL2.HLP (and both sub-ranges are non-empty):
- Force physical PMCR_EL0.LP to 1 (64-bit hardware overflow) and bias
  each counter in the 32-bit sub-range (ovf32_mask) to
  0xffffffff00000000 | lower_32_bits(val) so hardware overflows after
  2^32 events, storing the upper-32-bit architectural offset in
  vcpu->arch.pmu.ovf32_offset[idx].
- Trap PMEVCNTR<n>_EL0 reads and writes via HDFG{R,W}TR_EL2.PMEVCNTRn_EL0
  while ovf32_mask is non-zero to translate between biased hardware
  values and architectural 64-bit values, and trigger KVM_REQ_RELOAD_PMU
  when guest PMCR_EL0.LP or MDCR_EL2.HLP changes.
- Defer re-biasing until non-interrupt context (counter reads,
  kvm_pmu_part_overflow_status(), or __kvm_pmu_put()) so NMI/IRQ
  overflow handlers remain lockless while phys_val + ovf32_offset[idx]
  stays exact modulo 2^64 across wraparound.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/config.c     |   4 +
 arch/arm64/kvm/pmu-direct.c | 193 ++++++++++++++++++++++++++++--------
 arch/arm64/kvm/sys_regs.c   |   2 +-
 include/kvm/arm_pmu.h       |   8 ++
 4 files changed, 167 insertions(+), 40 deletions(-)

diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index 81769e153dd49..dcaea59642d37 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1910,6 +1910,8 @@ static void __compute_hdfgrtr(struct kvm_vcpu *vcpu)
 
 		if (kvm_pmu_hyp_counter_mask(vcpu))
 			set |= HDFGRTR_EL2_PMCNTEN;
+		if (kvm_pmu_part_ovf32_mask(vcpu))
+			set |= HDFGRTR_EL2_PMEVCNTRn_EL0;
 
 		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set;
 	}
@@ -1932,6 +1934,8 @@ static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
 
 		if (kvm_pmu_hyp_counter_mask(vcpu))
 			set |= HDFGWTR_EL2_PMCNTEN;
+		if (kvm_pmu_part_ovf32_mask(vcpu))
+			set |= HDFGWTR_EL2_PMEVCNTRn_EL0;
 
 		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= set;
 	}
diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index a78add78e6afe..60c3701e38a85 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -91,6 +91,42 @@ static u64 kvm_vcpu_pmu_guest_counter_mask(struct kvm_vcpu *vcpu)
 
 static void kvm_pmu_set_guest_owned(struct kvm_vcpu *vcpu);
 
+/**
+ * kvm_pmu_part_ovf32_mask() - Counters requiring 32-bit overflow emulation
+ * @vcpu: Pointer to vcpu struct
+ *
+ * When L1 sub-partitions its counters (vHPMN < N_L1) on FEAT_PMUv3p5 and
+ * configures mismatched overflow widths (vPMCR_EL0.LP != vMDCR_EL2.HLP),
+ * physical PMCR_EL0.LP is forced to 1 and the 32-bit sub-range is biased
+ * 2^32 events below 64-bit overflow.
+ *
+ * Return: Bitmask of general-purpose counters requiring 32-bit overflow bias
+ */
+u64 kvm_pmu_part_ovf32_mask(struct kvm_vcpu *vcpu)
+{
+	u64 hyp_mask = kvm_pmu_hyp_counter_mask(vcpu);
+	u64 pmcr, mdcr, ev_mask;
+	bool lp, hlp;
+
+	if (!hyp_mask ||
+	    !kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
+		return 0;
+
+	pmcr = __vcpu_sys_reg(vcpu, PMCR_EL0);
+	mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
+	lp = !!(pmcr & ARMV8_PMU_PMCR_LP);
+	hlp = !!(mdcr & MDCR_EL2_HLP);
+	if (lp == hlp)
+		return 0;
+
+	ev_mask = kvm_vcpu_pmu_guest_counter_mask(vcpu) &
+		  ~BIT_ULL(ARMV8_PMU_CYCLE_IDX);
+	if (!(ev_mask & ~hyp_mask))
+		return 0;
+
+	return lp ? hyp_mask : (ev_mask & ~hyp_mask);
+}
+
 static u64 kvm_pmu_part_active_cnten_mask(struct kvm_vcpu *vcpu)
 {
 	u64 guest_mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
@@ -110,6 +146,8 @@ static u64 kvm_pmu_part_active_cnten_mask(struct kvm_vcpu *vcpu)
 static void kvm_pmu_part_sync_hw_enables(struct kvm_vcpu *vcpu)
 {
 	u64 guest_mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	u64 ev_mask = guest_mask & ~BIT_ULL(ARMV8_PMU_CYCLE_IDX);
+	u64 hyp_mask = kvm_pmu_hyp_counter_mask(vcpu);
 	u64 cnten = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0) &
 		    kvm_pmu_part_active_cnten_mask(vcpu);
 	u64 pmcr = __vcpu_sys_reg(vcpu, PMCR_EL0);
@@ -123,12 +161,111 @@ static void kvm_pmu_part_sync_hw_enables(struct kvm_vcpu *vcpu)
 	pmcr &= pmcr_mask;
 	if (mdcr & MDCR_EL2_HPME)
 		pmcr |= ARMV8_PMU_PMCR_E;
+	if (kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5)) {
+		if (ev_mask && !(ev_mask & ~hyp_mask)) {
+			if (mdcr & MDCR_EL2_HLP)
+				pmcr |= ARMV8_PMU_PMCR_LP;
+			else
+				pmcr &= ~ARMV8_PMU_PMCR_LP;
+		} else if (vcpu->arch.pmu.ovf32_mask) {
+			pmcr |= ARMV8_PMU_PMCR_LP;
+		}
+	}
 
 	write_sysreg(~cnten & guest_mask, pmcntenclr_el0);
 	write_sysreg(cnten & guest_mask, pmcntenset_el0);
 	write_sysreg(pmcr, pmcr_el0);
 }
 
+static void kvm_pmu_part_write_hw_cntr(struct kvm_vcpu *vcpu, u8 idx, u64 val)
+{
+	if (idx == ARMV8_PMU_CYCLE_IDX) {
+		write_pmccntr(val);
+		return;
+	}
+
+	if (vcpu->arch.pmu.ovf32_mask & BIT_ULL(idx)) {
+		vcpu->arch.pmu.ovf32_offset[idx] =
+			(val & GENMASK_ULL(63, 32)) + BIT_ULL(32);
+		val = GENMASK_ULL(63, 32) | lower_32_bits(val);
+	}
+
+	write_pmevcntrn(idx, val);
+}
+
+static void kvm_pmu_part_rebias_single(struct kvm_vcpu *vcpu, u8 idx)
+{
+	u64 phys_val, arch_val, cnten;
+
+	phys_val = read_pmevcntrn(idx);
+	if (upper_32_bits(phys_val) == U32_MAX)
+		return;
+
+	cnten = read_sysreg(pmcntenset_el0) & BIT_ULL(idx);
+	if (cnten) {
+		write_sysreg(cnten, pmcntenclr_el0);
+		isb();
+	}
+
+	if (read_sysreg(pmovsset_el0) & BIT_ULL(idx)) {
+		write_sysreg(BIT_ULL(idx), pmovsclr_el0);
+		isb();
+		WRITE_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMOVSSET_EL0),
+			   __vcpu_sys_reg(vcpu, PMOVSSET_EL0) | BIT_ULL(idx));
+	}
+
+	phys_val = read_pmevcntrn(idx);
+	arch_val = phys_val + vcpu->arch.pmu.ovf32_offset[idx];
+	kvm_pmu_part_write_hw_cntr(vcpu, idx, arch_val);
+
+	if (cnten) {
+		isb();
+		write_sysreg(cnten, pmcntenset_el0);
+	}
+}
+
+static void kvm_pmu_part_rebias_ovf32(struct kvm_vcpu *vcpu)
+{
+	unsigned long mask = vcpu->arch.pmu.ovf32_mask;
+	u8 i;
+
+	for_each_set_bit(i, &mask, ARMV8_PMU_MAX_GENERAL_COUNTERS)
+		kvm_pmu_part_rebias_single(vcpu, i);
+}
+
+static void kvm_pmu_direct_cntr_write(struct kvm_vcpu *vcpu, u8 idx, u64 val)
+{
+	lockdep_assert_preemption_disabled();
+
+	__vcpu_assign_sys_reg(vcpu, PMEVCNTR0_EL0 + idx, val);
+	if (kvm_pmu_part_on_cpu(vcpu))
+		kvm_pmu_part_write_hw_cntr(vcpu, idx, val);
+}
+
+static u64 kvm_pmu_direct_cntr_read(struct kvm_vcpu *vcpu, u8 idx)
+{
+	lockdep_assert_preemption_disabled();
+
+	if (!kvm_pmu_part_on_cpu(vcpu))
+		return __vcpu_sys_reg(vcpu, PMEVCNTR0_EL0 + idx);
+
+	if (idx == ARMV8_PMU_CYCLE_IDX)
+		return read_pmccntr();
+
+	if (vcpu->arch.pmu.ovf32_mask & BIT_ULL(idx)) {
+		unsigned long flags;
+		u64 val;
+
+		local_irq_save(flags);
+		kvm_pmu_part_rebias_single(vcpu, idx);
+		val = read_pmevcntrn(idx) + vcpu->arch.pmu.ovf32_offset[idx];
+		local_irq_restore(flags);
+		return val;
+	}
+
+	return read_pmevcntrn(idx);
+}
+
 static void kvm_pmu_direct_cnten_write(struct kvm_vcpu *vcpu, u64 val, bool set)
 {
 	u64 mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
@@ -172,18 +309,18 @@ static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
 	bool reset_p = val & ARMV8_PMU_PMCR_P;
 	bool reset_c = val & ARMV8_PMU_PMCR_C;
 	unsigned long mask;
-	u64 pmcr_mask, new_pmcr;
+	u64 old, pmcr_mask, new_pmcr;
 	int i;
 
 	lockdep_assert_preemption_disabled();
 
+	old = __vcpu_sys_reg(vcpu, PMCR_EL0);
 	if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
 		val &= ~ARMV8_PMU_PMCR_LP;
 
 	pmcr_mask = ARMV8_PMU_PMCR_MASK &
 		    ~(ARMV8_PMU_PMCR_P | ARMV8_PMU_PMCR_C);
-	new_pmcr = (__vcpu_sys_reg(vcpu, PMCR_EL0) & ~ARMV8_PMU_PMCR_MASK) |
-		   (val & pmcr_mask);
+	new_pmcr = (old & ~ARMV8_PMU_PMCR_MASK) | (val & pmcr_mask);
 	WRITE_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMCR_EL0), new_pmcr);
 
 	if (reset_c)
@@ -196,6 +333,9 @@ static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
 			__vcpu_assign_sys_reg(vcpu, PMEVCNTR0_EL0 + i, 0);
 	}
 
+	if (((old ^ val) & ARMV8_PMU_PMCR_LP) && kvm_pmu_hyp_counter_mask(vcpu))
+		kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
+
 	if (val & ARMV8_PMU_PMCR_E)
 		kvm_pmu_set_guest_owned(vcpu);
 
@@ -207,7 +347,7 @@ static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
 
 	if (reset_p) {
 		for_each_set_bit(i, &mask, ARMV8_PMU_MAX_GENERAL_COUNTERS)
-			write_pmevcntrn(i, 0);
+			kvm_pmu_part_write_hw_cntr(vcpu, i, 0);
 	}
 
 	if (vcpu->arch.pmu.multiplex_enables)
@@ -302,33 +442,6 @@ static void kvm_pmu_set_guest_counters(struct arm_pmu *cpu_pmu, u64 guest_mask)
 	local_irq_restore(flags);
 }
 
-static u64 kvm_pmu_direct_cntr_read(struct kvm_vcpu *vcpu, u8 idx)
-{
-	lockdep_assert_preemption_disabled();
-
-	if (!kvm_pmu_part_on_cpu(vcpu))
-		return __vcpu_sys_reg(vcpu, PMEVCNTR0_EL0 + idx);
-
-	if (idx == ARMV8_PMU_CYCLE_IDX)
-		return read_pmccntr();
-
-	return read_pmevcntrn(idx);
-}
-
-static void kvm_pmu_direct_cntr_write(struct kvm_vcpu *vcpu, u8 idx, u64 val)
-{
-	lockdep_assert_preemption_disabled();
-
-	__vcpu_assign_sys_reg(vcpu, PMEVCNTR0_EL0 + idx, val);
-	if (!kvm_pmu_part_on_cpu(vcpu))
-		return;
-
-	if (idx == ARMV8_PMU_CYCLE_IDX)
-		write_pmccntr(val);
-	else
-		write_pmevcntrn(idx, val);
-}
-
 /*
  * Drain live hardware guest overflow flags and any IRQ/NMI-latched overflow
  * bits into shadow PMOVSSET_EL0. Must be called outside interrupt context with
@@ -633,6 +746,7 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 
 	vcpu->arch.pmu.loaded_on_cpu = true;
 	vcpu->arch.pmu.multiplex_enables = !!kvm_pmu_hyp_counter_mask(vcpu);
+	vcpu->arch.pmu.ovf32_mask = kvm_pmu_part_ovf32_mask(vcpu);
 	kvm_arm_setup_mdcr_el2(vcpu);
 	isb();
 
@@ -640,11 +754,7 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 
 	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS) {
 		val = __vcpu_sys_reg(vcpu, PMEVCNTR0_EL0 + i);
-
-		if (i == ARMV8_PMU_CYCLE_IDX)
-			write_pmccntr(val);
-		else
-			write_pmevcntrn(i, val);
+		kvm_pmu_part_write_hw_cntr(vcpu, i, val);
 	}
 
 	if (!(vcpu->arch.mdcr_el2 & MDCR_EL2_TPM)) {
@@ -770,6 +880,8 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bool release_counters)
 			write_pmccntr(0);
 		} else {
 			val = read_pmevcntrn(i);
+			if (vcpu->arch.pmu.ovf32_mask & BIT_ULL(i))
+				val += vcpu->arch.pmu.ovf32_offset[i];
 			write_pmevcntrn(i, 0);
 		}
 
@@ -807,6 +919,7 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bool release_counters)
 
 	vcpu->arch.pmu.loaded_on_cpu = false;
 	vcpu->arch.pmu.multiplex_enables = false;
+	vcpu->arch.pmu.ovf32_mask = 0;
 	kvm_arm_setup_mdcr_el2(vcpu);
 	isb();
 
@@ -838,9 +951,9 @@ void kvm_pmu_put(struct kvm_vcpu *vcpu)
  * kvm_pmu_reload_part() - Reload partitioned PMU traps, filters, and state
  * @vcpu: Pointer to struct kvm_vcpu
  *
- * Refresh fine-grained traps, MDCR_EL2 trap bits, event filters, and
- * enable multiplexing without releasing the host counter reservation
- * when the partitioned PMU is already loaded on the CPU.
+ * Refresh fine-grained traps, MDCR_EL2 trap bits, event filters, enable
+ * multiplexing, and 32-bit overflow bias without releasing the host counter
+ * reservation when the partitioned PMU is already loaded on the CPU.
  */
 void kvm_pmu_reload_part(struct kvm_vcpu *vcpu)
 {
@@ -965,6 +1078,8 @@ bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu)
 		if (kvm_pmu_part_on_cpu(vcpu)) {
 			local_irq_save(flags);
 			irqs_saved = true;
+			if (vcpu->arch.pmu.ovf32_mask)
+				kvm_pmu_part_rebias_ovf32(vcpu);
 			kvm_pmu_drain_pending_ovf(vcpu);
 		} else if (running) {
 			kvm_pmu_drain_pending_ovf(vcpu);
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index d710658268837..4ea82eb0dd168 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3192,7 +3192,7 @@ static bool access_mdcr(struct kvm_vcpu *vcpu,
 
 	if (kvm_pmu_is_partitioned(vcpu->kvm))
 		reload_mask |= MDCR_EL2_HPMN | MDCR_EL2_HPMD | MDCR_EL2_HCCD |
-			       MDCR_EL2_TPM | MDCR_EL2_TPMCR;
+			       MDCR_EL2_HLP | MDCR_EL2_TPM | MDCR_EL2_TPMCR;
 
 	/*
 	 * Request a reload of the PMU to update the counters and filters
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 1d2af875b6b0e..38349f5278932 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -44,6 +44,8 @@ struct kvm_pmu {
 	struct kvm_pmu_events events;
 	struct kvm_pmc pmc[KVM_ARMV8_PMU_MAX_COUNTERS];
 	atomic64_t pmovs_pending;
+	u64 ovf32_offset[ARMV8_PMU_MAX_GENERAL_COUNTERS];
+	u64 ovf32_mask;
 	int irq_num;
 	bool created;
 	bool loaded_on_cpu;
@@ -109,6 +111,7 @@ bool kvm_pmu_is_partitioned(struct kvm *kvm);
 u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg);
 void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 			      u64 val, bool set);
+u64 kvm_pmu_part_ovf32_mask(struct kvm_vcpu *vcpu);
 void kvm_pmu_reload_part(struct kvm_vcpu *vcpu);
 u64 kvm_pmu_guest_counter_mask(void);
 void kvm_pmu_load(struct kvm_vcpu *vcpu);
@@ -185,6 +188,11 @@ static inline u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu,
 static inline void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu,
 					    unsigned int reg, u64 val,
 					    bool set) {}
+
+static inline u64 kvm_pmu_part_ovf32_mask(struct kvm_vcpu *vcpu)
+{
+	return 0;
+}
 static inline void kvm_pmu_reload_part(struct kvm_vcpu *vcpu) {}
 static inline void kvm_pmu_load(struct kvm_vcpu *vcpu) {}
 static inline void kvm_pmu_put(struct kvm_vcpu *vcpu) {}
-- 
2.56.1.987.g2ec0ab4260-goog

