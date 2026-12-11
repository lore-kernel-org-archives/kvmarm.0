Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013398;
	b=Qg1V2eUGhKF7fDpV5yjVkK0PqAFiVSGITXRe6zeu1KjT26A0ygHsy+Ed3k9ZOHRjGvjp
	 AGWyGkgio7RmEskxbn+PlB3k71WJahVd2IYQAtdjPuTWNTX8g7KGOsILK/O4rgAUlOUMy
	 55vs9CU2CHW18gYR3vPBuHrbkbpDyrbKFCNKDuI/86CZcPiw/pGuJa6N4I3T2hVuW4sVU
	 mFfxpBooQFhepzjNvx5CvX6cYv3XcrkXyQ3tWTOG8CSJg/zYMVHfaw1paReoSfka0RQqX
	 mTAdqACf1IEGqKKgU7mNB2E64acLFq4HXRC4y56LtZDPYd9myuBf3HjKMFkRHLbtZCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=R+ASWJzed/3ce/FplnQCQtMxw6fdcsg2iL/a5fTLuNo=;
	b=vfc49JQoh2VvZnCFBMsvuQU3NwCZ8LmwJqQAmhdmd4sJFnDXa9fiWA1eNQdOP/f7cxcK
	 kV7mB+PXlkSCzi2vV2p/NlMByzrLkAaIs/gbMb3AisSzCISJtLQzhQrl85jY3FBvi1iV/
	 Wc44Y+pF38bp5oVOOChKG+212OP0P3GlClSt0pvvlugyxysFj5HohPRlpPqmiVQWnt7Vp
	 +VQ/8F49llRgGDgeBLtmjn+0qA5+F9XtKKNjnhxqrQiQsqa3lIWYcLKCjB5nC/5xu1qOQ
	 QoPn8RGWpPIUpzP5t/Ko/Mq5Uu7BodWh32NMgvIBrL+NOYZTuQbu/+Pwx7c2HgAnwXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NYShyu54;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F0F606E325
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F0F606E325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NYShyu54
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57f046962e9so973367b6e.1
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013397; x=1797618197; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+ASWJzed/3ce/FplnQCQtMxw6fdcsg2iL/a5fTLuNo=;
        b=NYShyu54E3jg6/Vz5NZiqQClp5jPPa0kYnaKgG42IQlZV5OYgq57yxqvcIQzHqC6LP
         wr6JTzIJuH43ud4r9bthdlc/It/tQJHt4KtKEQqEQJl+ppbswY/VVCjHCtqyEmdHcKfa
         TIgDcx8OnEO5XXi7veNGv5yv14UGrtYFVjs7jsXJ3/eQ5DMDUGw/o422BEbJ3l84xbfx
         MsYiK31SkNNDZgbpe4Rj9ZHCnLHfnv2aamPjPdBCIeFfdn3KecBg2nuOADe8+QYnmusc
         p96kwsyWeqMhigvZrzIYeALfNf9IbvGeJ3sO7edDhXORXWBlNlFdVx+G3mfmYW9bTgLv
         87Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013397; x=1797618197;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R+ASWJzed/3ce/FplnQCQtMxw6fdcsg2iL/a5fTLuNo=;
        b=iR8N983FGKzrCmyolZ2D3ltt2IvmvLGMXj+GzwgWXtBSwLqvC+h8vqftpUy/ii6q7x
         jAfpPasb1ah54SWDlMuilevhmO4StgkjOuV9dIQw/GkNcWHg/s0nxEVFtq+Jtbkw1Xko
         TrFKNRYtvKoXFmU0Vajknl5lbQRTF2YDtkmVMgtaheCB/aTz6XSi5xduDlbrzw5VoGbR
         VtQNOyDbfB2a4hWv/X5b1MrqccjyAMhctFWt2fIloJYM3LP6rkEKpu+i/YSDGnnHnyQd
         q4Usmrd3Xz2oUNbSPIBLQXBk6CFz4jgQ41W8PIgz7GjaXkhkAZd402KFqilgZBsucGii
         zjfw==
X-Forwarded-Encrypted: i=1; AL+hErEqh84Dl9lJyO3I4kgddhLARb4Na0FWe71HN5yl+Rvtk5l0kUdmF/PlqXT+cfu8yVJ2YIVZhfA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+jhutxs85GTuLhzuHnyMjT9mPEbzlloO71K7zGfJ2u3ZC4e4jG
	woV4QajluLoW9TpzrwobCcgsyaSnYq7RgL10b6shj7BJtodyJP9XYgoZgGeRoyoV6zsTM6pKuS2
	ySD640x07CHAVRn+CYCRPD6cp+g==
X-Received: from ilbea22-n2.prod.google.com ([2002:a05:6e02:4516:20b0:53c:2d10:3af1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:159a:b0:55c:8ee:a9c4 with SMTP id 5614622812f47-57fc635577cmr3793264b6e.43.1797013397256;
 Fri, 11 Dec 2026 10:23:17 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:33 +0000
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
Message-ID: <20261211182238.2460233-27-coltonlewis@google.com>
Subject: [PATCH v11 26/31] KVM: arm64: Emulate trapped PMSWINC_EL0 writes for
 Partitioned PMU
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

Even with a Partitioned PMU, guest writes to PMSWINC_EL0 trap to EL2 in
four cases:
1. Hosts without FEAT_FGT, where MDCR_EL2.TPM remains set.
2. Before lazy PMU activation (VCPU_PMU_ACCESS_FREE, MDCR_EL2.TPM == 1).
3. Nested L2 execution when L1 sub-partitions counters (vHPMN < N_L1),
   where MDCR_EL2.TPM is forced to protect L1's hypervisor counters.
4. Nested L1 execution when L1 sub-partitions counters (vHPMN < N_L1),
   where HDFGWTR_EL2.PMSWINC_EL0 must trap software increments so an
   even counter at vHPMN - 1 cannot chain across the sub-partition
   boundary into L1 counter vHPMN in hardware, and so ovf32_mask
   counter biasing is preserved.

Trapped PMSWINC_EL0 writes cannot simply execute MSR PMSWINC_EL0 at
physical EL2 because L0 runs with physical MDCR_EL2.HPMD == 1 and clears
PMEVTYPER<n>_EL0.NSH on guest counters, causing hardware to ignore the
software increment (and when not loaded on the CPU, guest counters live
only in sys_regs[]).

Update kvm_pmu_counter_increment() and kvm_pmu_counter_can_chain() in
arch/arm64/kvm/pmu-emul.c to check per-counter enablement
(kvm_pmu_counter_is_enabled(), covering both PMCR_EL0.E and
MDCR_EL2.HPME), current guest EL filtering for SW_INCR, and
nr_pmu_counters / sub-partition chaining boundaries. Reuse
kvm_pmu_software_increment() from kvm_pmu_direct_swinc() by flushing
live hardware state if loaded, applying the software increment to
sys_regs[], and reloading hardware.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/config.c     |  2 +-
 arch/arm64/kvm/pmu-direct.c | 34 ++++++++++++++++++++
 arch/arm64/kvm/pmu-emul.c   | 62 +++++++++++++++++++++++++------------
 arch/arm64/kvm/sys_regs.c   |  5 ++-
 include/kvm/arm_pmu.h       |  3 ++
 5 files changed, 84 insertions(+), 22 deletions(-)

diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index dcaea59642d37..a06ae400dcb6a 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1933,7 +1933,7 @@ static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
 			set |= HDFGWTR_EL2_PMUSERENR_EL0;
 
 		if (kvm_pmu_hyp_counter_mask(vcpu))
-			set |= HDFGWTR_EL2_PMCNTEN;
+			set |= HDFGWTR_EL2_PMCNTEN | HDFGWTR_EL2_PMSWINC_EL0;
 		if (kvm_pmu_part_ovf32_mask(vcpu))
 			set |= HDFGWTR_EL2_PMEVCNTRn_EL0;
 
diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 60c3701e38a85..a02b8be8f4e51 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -947,6 +947,40 @@ void kvm_pmu_put(struct kvm_vcpu *vcpu)
 	__kvm_pmu_put(vcpu, release);
 }
 
+/**
+ * kvm_pmu_direct_swinc() - Emulate trapped PMSWINC_EL0 writes
+ * @vcpu: Pointer to vcpu struct
+ * @val: Accessible counter bitmask written to PMSWINC_EL0
+ *
+ * Executing MSR PMSWINC_EL0 at physical EL2 is ignored by hardware because
+ * physical MDCR_EL2.HPMD is set and guest PMEVTYPER<n>_EL0.NSH is cleared.
+ * Flush live hardware state if loaded, apply kvm_pmu_software_increment(),
+ * and reload hardware.
+ */
+void kvm_pmu_direct_swinc(struct kvm_vcpu *vcpu, u64 val)
+{
+	bool was_loaded;
+
+	guard(preempt)();
+
+	val &= kvm_vcpu_pmu_guest_counter_mask(vcpu) &
+	       ~BIT_ULL(ARMV8_PMU_CYCLE_IDX);
+	if (!val)
+		return;
+
+	was_loaded = kvm_pmu_part_on_cpu(vcpu);
+	if (was_loaded)
+		__kvm_pmu_put(vcpu, false);
+
+	kvm_pmu_software_increment(vcpu, val);
+
+	if (was_loaded)
+		__kvm_pmu_load(vcpu, false);
+
+	if (kvm_pmu_part_overflow_status(vcpu))
+		kvm_make_request(KVM_REQ_IRQ_PENDING, vcpu);
+}
+
 /**
  * kvm_pmu_reload_part() - Reload partitioned PMU traps, filters, and state
  * @vcpu: Pointer to struct kvm_vcpu
diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index aa30b1c597c54..6b08a51ca503b 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -19,7 +19,6 @@
 
 static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc);
 static void kvm_pmu_release_perf_event(struct kvm_pmc *pmc);
-static bool kvm_pmu_counter_is_enabled(struct kvm_pmc *pmc);
 
 /**
  * kvm_pmc_is_64bit - determine if counter is 64bit
@@ -38,6 +37,9 @@ static bool kvm_pmc_has_64bit_overflow(struct kvm_pmc *pmc)
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	u64 val = kvm_vcpu_read_pmcr(vcpu);
 
+	if (!kvm_pmc_is_64bit(pmc))
+		return false;
+
 	if (kvm_pmu_counter_is_hyp(vcpu, pmc->idx))
 		return __vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_HLP;
 
@@ -47,8 +49,13 @@ static bool kvm_pmc_has_64bit_overflow(struct kvm_pmc *pmc)
 
 static bool kvm_pmu_counter_can_chain(struct kvm_pmc *pmc)
 {
-	return (!(pmc->idx & 1) && (pmc->idx + 1) < ARMV8_PMU_CYCLE_IDX &&
-		!kvm_pmc_has_64bit_overflow(pmc));
+	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
+
+	return !(pmc->idx & 1) &&
+	       (pmc->idx + 1) < vcpu->kvm->arch.nr_pmu_counters &&
+	       kvm_pmu_counter_is_hyp(vcpu, pmc->idx) ==
+	       kvm_pmu_counter_is_hyp(vcpu, pmc->idx + 1) &&
+	       !kvm_pmc_has_64bit_overflow(pmc);
 }
 
 static u32 counter_index_to_reg(u64 idx)
@@ -61,6 +68,31 @@ static u32 counter_index_to_evtreg(u64 idx)
 	return (idx == ARMV8_PMU_CYCLE_IDX) ? PMCCFILTR_EL0 : PMEVTYPER0_EL0 + idx;
 }
 
+static bool kvm_pmu_counter_is_enabled(struct kvm_pmc *pmc)
+{
+	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
+	unsigned int mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
+
+	if (!(__vcpu_sys_reg(vcpu, PMCNTENSET_EL0) & BIT(pmc->idx)))
+		return false;
+
+	if (kvm_pmu_counter_is_hyp(vcpu, pmc->idx))
+		return mdcr & MDCR_EL2_HPME;
+
+	return kvm_vcpu_read_pmcr(vcpu) & ARMV8_PMU_PMCR_E;
+}
+
+static bool kvm_pmc_counts_at_current_el(struct kvm_pmc *pmc)
+{
+	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
+
+	if (!vcpu_mode_priv(vcpu))
+		return kvm_pmc_counts_at_el0(pmc);
+	if (is_hyp_ctxt(vcpu))
+		return kvm_pmc_counts_at_el2(pmc);
+	return kvm_pmc_counts_at_el1(pmc);
+}
+
 static u64 kvm_pmu_get_pmc_value(struct kvm_pmc *pmc)
 {
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
@@ -307,9 +339,6 @@ static void kvm_pmu_counter_increment(struct kvm_vcpu *vcpu,
 {
 	int i;
 
-	if (!(kvm_vcpu_read_pmcr(vcpu) & ARMV8_PMU_PMCR_E))
-		return;
-
 	/* Weed out disabled counters */
 	mask &= __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
 
@@ -317,12 +346,19 @@ static void kvm_pmu_counter_increment(struct kvm_vcpu *vcpu,
 		struct kvm_pmc *pmc = kvm_vcpu_idx_to_pmc(vcpu, i);
 		u64 type, reg;
 
+		if (!kvm_pmu_counter_is_enabled(pmc))
+			continue;
+
 		/* Filter on event type */
 		type = __vcpu_sys_reg(vcpu, counter_index_to_evtreg(i));
 		type &= kvm_pmu_event_mask(vcpu->kvm);
 		if (type != event)
 			continue;
 
+		if (event == ARMV8_PMUV3_PERFCTR_SW_INCR &&
+		    !kvm_pmc_counts_at_current_el(pmc))
+			continue;
+
 		/* Increment this counter */
 		reg = __vcpu_sys_reg(vcpu, counter_index_to_reg(i)) + 1;
 		if (!kvm_pmc_is_64bit(pmc))
@@ -440,20 +476,6 @@ void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
 	}
 }
 
-static bool kvm_pmu_counter_is_enabled(struct kvm_pmc *pmc)
-{
-	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
-	unsigned int mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
-
-	if (!(__vcpu_sys_reg(vcpu, PMCNTENSET_EL0) & BIT(pmc->idx)))
-		return false;
-
-	if (kvm_pmu_counter_is_hyp(vcpu, pmc->idx))
-		return mdcr & MDCR_EL2_HPME;
-
-	return kvm_vcpu_read_pmcr(vcpu) & ARMV8_PMU_PMCR_E;
-}
-
 static int kvm_map_pmu_event(struct kvm *kvm, unsigned int eventsel)
 {
 	struct arm_pmu *pmu = kvm->arch.arm_pmu;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 4ea82eb0dd168..ef610efa223a5 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1543,7 +1543,10 @@ static bool access_pmswinc(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 		return false;
 
 	mask = kvm_pmu_accessible_counter_mask(vcpu);
-	kvm_pmu_software_increment(vcpu, p->regval & mask);
+	if (kvm_pmu_is_partitioned(vcpu->kvm))
+		kvm_pmu_direct_swinc(vcpu, p->regval & mask);
+	else
+		kvm_pmu_software_increment(vcpu, p->regval & mask);
 	return true;
 }
 
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 38349f5278932..ccf1776171a61 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -112,6 +112,7 @@ u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg);
 void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 			      u64 val, bool set);
 u64 kvm_pmu_part_ovf32_mask(struct kvm_vcpu *vcpu);
+void kvm_pmu_direct_swinc(struct kvm_vcpu *vcpu, u64 val);
 void kvm_pmu_reload_part(struct kvm_vcpu *vcpu);
 u64 kvm_pmu_guest_counter_mask(void);
 void kvm_pmu_load(struct kvm_vcpu *vcpu);
@@ -193,6 +194,8 @@ static inline u64 kvm_pmu_part_ovf32_mask(struct kvm_vcpu *vcpu)
 {
 	return 0;
 }
+
+static inline void kvm_pmu_direct_swinc(struct kvm_vcpu *vcpu, u64 val) {}
 static inline void kvm_pmu_reload_part(struct kvm_vcpu *vcpu) {}
 static inline void kvm_pmu_load(struct kvm_vcpu *vcpu) {}
 static inline void kvm_pmu_put(struct kvm_vcpu *vcpu) {}
-- 
2.56.1.987.g2ec0ab4260-goog

