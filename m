Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013390;
	b=i8Y7DPwCGrIAztYDyLUnPbWDwMdyCOLW6D0JNCWisVcG5jzA0++HfhGVzhu+33aMrBni
	 OhLEdfQWm5bmVBtbKtntDpLMuaUgJeyFEWVnfsuSDZRwFft6yz8yevzI/6fC6aSLoS2QW
	 G1ZwAaXvDIVOH87Z/a244wzJ+ok/r/UG17FC8GlycxAbOhSbLiF89Qz91xX0kjuI5P30N
	 AtrgtPCXng7c0HkkI88uQ9HObphflv7JZY/pad4i11mBwnTzSLXYflBDUQiUIip+951Kq
	 OMNfbhKMu1jaoVOAw4EYixp0h5zmlGCPr2lozI/svj7QtcXXaXh/SS0gIUWYAPBWe3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gxug3QoZi0HoF/VRSoQruZ2p9QkH5irhV1eNfg3XkI0=;
	b=ynWswhHxnNgHeXXwpTxA1ANrdIp3hjQ76Y49TCUrR8FvzvYov7oCVxP7pzbJjagQw7qv
	 E3VEu91UCPnhCzWGy1kR2bg6X602551PV14tuqZkh+gjb5vRWnpbOpcNwB8AflWnOJHYC
	 tBUsfnJkpw+ZzNF4QHPROhN7fgiwQTwBIpBxfAKnKAMKyxv/Q2FXrm+99LrTQvBorhcfT
	 cq5Vt/YfKP/Hm4SaQNalWroqXqxveZwSue/OX4cSmsjTnJdSokciKlaSGv9OIuafMxh4J
	 6XBxl6IiWZdQin/oWCzem0KwAFoxW4znBplWUWP672xkT00/s5RsJPHeKINlKj3v+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VGD/NM66";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B604B60A3825
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B604B60A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VGD/NM66
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so1759636b6e.1
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013388; x=1797618188; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxug3QoZi0HoF/VRSoQruZ2p9QkH5irhV1eNfg3XkI0=;
        b=VGD/NM66nZGzFVvAe1ZIL85MYJL48QVc2DNnIgjYYoXBDuS4kpAwLbVmlJZrbwJ3Dw
         izoSB1vhvozBnTu7Ht88ANcQNbtYpOnpM2B3vc2bBbzTSnUB9CNZ01Ev1MHFTfqUBuZ/
         azBGkquNb7nqkPTUgFXFjwCUnyUOu90YILh7QrVUBiFXBWXv2s/J7+/ptUnAJmDFbzip
         XX4EQUwVQZiAwrE3ukE0ODGzLie9yWoZzxUZ4wcYZr9L6wDvtV+Z1s0FlTfRPnmERVwd
         I/CY6LMc4I2yDIYdu5QqGjBp1ujSzsi7em9bGe8kYaIfP6B9yBG9++GsBM8ogmQocYoq
         lyAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013388; x=1797618188;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxug3QoZi0HoF/VRSoQruZ2p9QkH5irhV1eNfg3XkI0=;
        b=rxBM3wEKeDdK+Rp6P2RnIgX7TCIHSuj3N5JmurB2ubOqyMPun4SfqhqpJlo6oeVBQI
         e9tfOdSaYwLELRKauz42kM7ZKLdTtIDBOu9i2rVvVtE8KmiSqBlSjl/tvoOFt/8AN1bc
         58FJT+vuA/J+QLgWnxww6oiHKJsuJRXrsVZ/jj4ocGsO4E48Vimp0D8QJdg/EIoYNC+L
         koBy3uk6moiRnNhEKH6+JPq3V3jTKxS+KFosT+rzw937H+8lPt0L2gG/FsWmLlHb16JQ
         yie+Cwsd0qUQwd63oxiQ7fDgFGRhHsWc9ajzUBffuyzZUH5T+NyPxvPZC1oWJ0RhhPpT
         OCmA==
X-Forwarded-Encrypted: i=1; AL+hErGofa79NJLlA7z21vXPF8cwSWeu3PBEPD80A3M4PhD34nYfoWYSrrCDBlK1i3uZzcC6S1d/pWo=@lists.linux.dev
X-Gm-Message-State: APuU4Z9W0zwYHa/igJXtaJZoTA8nnGyLxcrQr5E/AZanodIu1gC29bbf
	VU0ps/LQcuJCMKWHubEUdeuKAjLHpffIa5P+SJfD1xQtqQFOUzmsLQ7q1+GpRkITmPQnkmYjwSp
	4hp/vwPemiZzt7AtorJfNqHa1dg==
X-Received: from ilmp4.prod.google.com ([2002:a92:c604:0:b0:53c:a26c:436])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f0a:b0:572:a102:ad54 with SMTP id 5614622812f47-57fc63217bcmr4108280b6e.40.1797013387548;
 Fri, 11 Dec 2026 10:23:07 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:28 +0000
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
Message-ID: <20261211182238.2460233-22-coltonlewis@google.com>
Subject: [PATCH v11 21/31] KVM: arm64: Implement lazy PMU context swaps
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

Since many guests never use the PMU, avoid reserving hardware counters
and context swapping PMU registers on every vCPU load and put until the
guest actively enables counting or overflow interrupts.

Track per-vCPU PMU ownership via enum vcpu_pmu_register_access
(VCPU_PMU_ACCESS_FREE vs. VCPU_PMU_ACCESS_GUEST_OWNED):
- While FREE, keep MDCR_EL2.HPMN at the full host counter count with TPM
  and TPMCR set so host perf retains all counters including PMCCNTR_EL0.
  Trapped reads and non-enabling writes (such as guest boot PMU probes)
  operate on shadow sys_regs[] without claiming hardware counters.
- When the guest enables counting or interrupts (setting PMCR_EL0.E,
  enabling MDCR_EL2.HPME with hypervisor counters, or setting guest bits
  in PMCNTENSET_EL0 or PMINTENSET_EL1), transition to GUEST_OWNED via
  kvm_pmu_set_guest_owned(), reserve the guest counter partition, and
  load guest state into hardware.

Add kvm_pmu_reload_part() to service KVM_REQ_RELOAD_PMU for partitioned
VMs (triggered by MDCR_EL2 or PMUSERENR_EL0 trap changes, vCPU reset,
and KVM_SET_ONE_REG writes). Unlike the emulated PMU, which only masks
shadow registers and reprograms perf_events, a partitioned PMU loaded on
the CPU must flush live hardware registers to sys_regs[], drain any
pending overflow bits, mask unimplemented counter bits, recompute FGT,
MDCR_EL2, and hardware event filters, and reload hardware without
dropping its host counter reservation. When not yet loaded (such as
after vCPU reset or KVM_SET_ONE_REG), kvm_pmu_reload_part() transitions
to GUEST_OWNED only if PMCR_EL0.E or MDCR_EL2.HPME is enabled, avoiding
false activation from reset_unknown() poison bits in PMCNTENSET_EL0 or
PMINTENSET_EL1.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/include/asm/kvm_host.h  |   1 +
 arch/arm64/include/asm/kvm_types.h |   6 +-
 arch/arm64/kvm/debug.c             |   3 +-
 arch/arm64/kvm/pmu-direct.c        | 146 ++++++++++++++++++++++++++---
 arch/arm64/kvm/pmu-emul.c          |   3 +-
 arch/arm64/kvm/pmu.c               |   5 +
 arch/arm64/kvm/sys_regs.c          |  18 +++-
 include/kvm/arm_pmu.h              |  21 +++++
 8 files changed, 180 insertions(+), 23 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index ec5a29453223c..a8dacf595b3f6 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1504,6 +1504,7 @@ static inline bool kvm_system_needs_idmapped_vectors(void)
 	return cpus_have_final_cap(ARM64_SPECTRE_V3A);
 }
 
+void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu);
 void kvm_init_host_debug_data(void);
 void kvm_debug_init_vhe(void);
 void kvm_vcpu_load_debug(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/include/asm/kvm_types.h b/arch/arm64/include/asm/kvm_types.h
index 9a126b9e2d7c9..4e39cbc80aa0b 100644
--- a/arch/arm64/include/asm/kvm_types.h
+++ b/arch/arm64/include/asm/kvm_types.h
@@ -4,5 +4,9 @@
 
 #define KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE 40
 
-#endif /* _ASM_ARM64_KVM_TYPES_H */
+enum vcpu_pmu_register_access {
+	VCPU_PMU_ACCESS_FREE,
+	VCPU_PMU_ACCESS_GUEST_OWNED,
+};
 
+#endif /* _ASM_ARM64_KVM_TYPES_H */
diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
index a4af5b9573a1d..629a85b8dcdd9 100644
--- a/arch/arm64/kvm/debug.c
+++ b/arch/arm64/kvm/debug.c
@@ -36,7 +36,7 @@ static int cpu_has_spe(u64 dfr0)
  *  - Self-hosted Trace Filter controls (MDCR_EL2_TTRF)
  *  - Self-hosted Trace (MDCR_EL2_TTRF/MDCR_EL2_E2TB)
  */
-static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
+void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
 {
 	bool mask_daif = has_vhe() && kvm_pmu_is_partitioned(vcpu->kvm);
 	bool bugged = false;
@@ -61,6 +61,7 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
 				MDCR_EL2_TDOSA);
 
 	if (kvm_pmu_is_partitioned(vcpu->kvm) &&
+	    vcpu->arch.pmu.loaded_on_cpu &&
 	    cpumask_test_cpu(smp_processor_id(),
 			     vcpu->kvm->arch.supported_cpus)) {
 		u8 nr_host_cntr = *host_data_ptr(nr_event_counters);
diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 082e0e1d05c3c..80105a40e690a 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -69,13 +69,9 @@ bool kvm_pmu_is_partitioned(struct kvm *kvm)
 
 static bool kvm_pmu_part_on_cpu(struct kvm_vcpu *vcpu)
 {
-	struct arm_pmu *pmu = vcpu->kvm->arch.arm_pmu;
-
 	lockdep_assert_preemption_disabled();
 
-	return kvm_pmu_is_partitioned(vcpu->kvm) &&
-	       vcpu == kvm_get_running_vcpu() && pmu &&
-	       cpumask_test_cpu(smp_processor_id(), &pmu->supported_cpus);
+	return vcpu == kvm_get_running_vcpu() && vcpu->arch.pmu.loaded_on_cpu;
 }
 
 static u64 kvm_vcpu_pmu_guest_counter_mask(struct kvm_vcpu *vcpu)
@@ -93,6 +89,8 @@ static u64 kvm_vcpu_pmu_guest_counter_mask(struct kvm_vcpu *vcpu)
 	return 0;
 }
 
+static void kvm_pmu_set_guest_owned(struct kvm_vcpu *vcpu);
+
 static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
 {
 	bool reset_p = val & ARMV8_PMU_PMCR_P;
@@ -122,6 +120,9 @@ static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
 			__vcpu_assign_sys_reg(vcpu, PMEVCNTR0_EL0 + i, 0);
 	}
 
+	if (val & ARMV8_PMU_PMCR_E)
+		kvm_pmu_set_guest_owned(vcpu);
+
 	if (!kvm_pmu_part_on_cpu(vcpu))
 		return;
 
@@ -230,7 +231,6 @@ static u64 kvm_pmu_direct_cntr_read(struct kvm_vcpu *vcpu, u8 idx)
 
 	return read_pmevcntrn(idx);
 }
-
 static void kvm_pmu_direct_cntr_write(struct kvm_vcpu *vcpu, u8 idx, u64 val)
 {
 	lockdep_assert_preemption_disabled();
@@ -431,6 +431,8 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 		val &= kvm_vcpu_pmu_guest_counter_mask(vcpu);
 		if (set) {
 			__vcpu_rmw_sys_reg(vcpu, PMCNTENSET_EL0, |=, val);
+			if (val)
+				kvm_pmu_set_guest_owned(vcpu);
 			if (kvm_pmu_part_on_cpu(vcpu))
 				write_sysreg(val, pmcntenset_el0);
 		} else {
@@ -443,6 +445,8 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 		val &= kvm_vcpu_pmu_guest_counter_mask(vcpu);
 		if (set) {
 			__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, |=, val);
+			if (val)
+				kvm_pmu_set_guest_owned(vcpu);
 			if (kvm_pmu_part_on_cpu(vcpu))
 				write_sysreg(val, pmintenset_el1);
 		} else {
@@ -460,13 +464,18 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 			WRITE_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMOVSSET_EL0),
 				   __vcpu_sys_reg(vcpu, PMOVSSET_EL0) & ~val);
 		break;
-	case PMUSERENR_EL0:
+	case PMUSERENR_EL0: {
+		u64 old = __vcpu_sys_reg(vcpu, reg);
+
 		val &= ARMV8_PMU_USERENR_MASK;
 		if (kvm_pmu_part_on_cpu(vcpu) &&
 		    !(vcpu->arch.mdcr_el2 & MDCR_EL2_TPM))
 			write_sysreg(val, pmuserenr_el0);
 		__vcpu_assign_sys_reg(vcpu, reg, val);
+		if (vcpu_has_nv(vcpu) && ((old ^ val) & ARMV8_PMU_USERENR_MASK))
+			kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
 		break;
+	}
 	default:
 		WARN_ON(1);
 		break;
@@ -484,7 +493,12 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
  */
 u64 kvm_pmu_guest_counter_mask(void)
 {
-	return kvm_vcpu_pmu_guest_counter_mask(kvm_get_running_vcpu());
+	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
+
+	if (vcpu && vcpu->arch.pmu.loaded_on_cpu)
+		return kvm_vcpu_pmu_guest_counter_mask(vcpu);
+
+	return 0;
 }
 
 static void kvm_pmu_apply_event_filter(struct kvm_vcpu *vcpu)
@@ -507,6 +521,7 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 	struct arm_pmu *pmu = vcpu->kvm->arch.arm_pmu;
 	unsigned long guest_counters;
 	unsigned long flags;
+	unsigned long daif;
 	u64 mask;
 	u8 i;
 	u64 val;
@@ -515,21 +530,41 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 	 * If we aren't guest-owned then we know the guest isn't using
 	 * the PMU anyway, so no need to bother with the swap.
 	 */
-	if (!kvm_pmu_is_partitioned(vcpu->kvm) || !vcpu->wants_to_run || !pmu)
+	if (!kvm_pmu_is_partitioned(vcpu->kvm) ||
+	    !vcpu->arch.pmu.created ||
+	    kvm_pmu_get_access(vcpu) != VCPU_PMU_ACCESS_GUEST_OWNED ||
+	    vcpu->arch.pmu.loaded_on_cpu || !vcpu->wants_to_run || !pmu)
 		return;
 
 	preempt_disable();
-	local_irq_save(flags);
-	if (!cpumask_test_cpu(smp_processor_id(), &pmu->supported_cpus)) {
-		local_irq_restore(flags);
+	if (!cpumask_test_cpu(smp_processor_id(), &pmu->supported_cpus) ||
+	    KVM_BUG_ON(vcpu->kvm->arch.nr_pmu_counters >=
+		       *host_data_ptr(nr_event_counters), vcpu->kvm)) {
 		preempt_enable();
 		return;
 	}
+	local_irq_save(flags);
 
 	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
 	if (reserve_counters)
 		kvm_pmu_set_guest_counters(pmu, guest_counters);
 
+	daif = local_daif_save();
+
+	/*
+	 * Ensure guest counters, interrupts, and overflow flags are quiesced
+	 * in hardware before lowering MDCR_EL2.HPMN and marking the partition
+	 * live on this CPU.
+	 */
+	write_sysreg(guest_counters, pmcntenclr_el0);
+	write_sysreg(guest_counters, pmintenclr_el1);
+	write_sysreg(guest_counters, pmovsclr_el0);
+	isb();
+
+	vcpu->arch.pmu.loaded_on_cpu = true;
+	kvm_arm_setup_mdcr_el2(vcpu);
+	isb();
+
 	kvm_pmu_apply_event_filter(vcpu);
 
 	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS) {
@@ -581,6 +616,7 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 	write_sysreg(val & mask, pmintenset_el1);
 	write_sysreg(~val & mask, pmintenclr_el1);
 
+	local_daif_restore(daif);
 	local_irq_restore(flags);
 	preempt_enable();
 }
@@ -598,6 +634,9 @@ void kvm_pmu_load(struct kvm_vcpu *vcpu)
 	bool reserve = !vcpu_get_flag(vcpu, IN_NESTED_ERET) &&
 		       !vcpu_get_flag(vcpu, IN_NESTED_EXCEPTION);
 
+	if (reserve && kvm_test_request(KVM_REQ_RELOAD_PMU, vcpu))
+		return;
+
 	__kvm_pmu_load(vcpu, reserve);
 }
 
@@ -606,29 +645,34 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bool release_counters)
 	struct arm_pmu *pmu = vcpu->kvm->arch.arm_pmu;
 	unsigned long guest_counters;
 	unsigned long flags;
+	unsigned long daif;
 	u64 pmcr_mask;
 	u64 mask;
 	u8 i;
 	u64 val;
 
 	/*
-	 * If we aren't guest-owned then we know the guest is not
+	 * If we aren't loaded on the CPU then we know the guest is not
 	 * accessing the PMU anyway, so no need to bother with the
 	 * swap.
 	 */
-	if (!kvm_pmu_is_partitioned(vcpu->kvm) || !vcpu->wants_to_run || !pmu)
+	if (!kvm_pmu_is_partitioned(vcpu->kvm) ||
+	    !vcpu->arch.pmu.loaded_on_cpu || !pmu)
 		return;
 
 	preempt_disable();
+	local_irq_save(flags);
 	if (!cpumask_test_cpu(smp_processor_id(), &pmu->supported_cpus)) {
+		local_irq_restore(flags);
 		preempt_enable();
 		return;
 	}
 
-	local_irq_save(flags);
 	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
 	mask = guest_counters;
 
+	daif = local_daif_save();
+
 	/* Mask these to only save the guest relevant bits. */
 	val = read_sysreg(pmcntenset_el0);
 	__vcpu_assign_sys_reg(vcpu, PMCNTENSET_EL0, val & mask);
@@ -680,6 +724,12 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bool release_counters)
 	/* Save pending guest hardware and IRQ/NMI-latched overflows. */
 	kvm_pmu_drain_pending_ovf(vcpu);
 
+	vcpu->arch.pmu.loaded_on_cpu = false;
+	kvm_arm_setup_mdcr_el2(vcpu);
+	isb();
+
+	local_daif_restore(daif);
+
 	if (release_counters)
 		kvm_pmu_set_guest_counters(pmu, 0);
 	local_irq_restore(flags);
@@ -702,6 +752,72 @@ void kvm_pmu_put(struct kvm_vcpu *vcpu)
 	__kvm_pmu_put(vcpu, release);
 }
 
+/**
+ * kvm_pmu_reload_part() - Reload partitioned PMU traps, filters, and state
+ * @vcpu: Pointer to struct kvm_vcpu
+ *
+ * Refresh MDCR_EL2 trap bits, event filters, and hardware register state
+ * without releasing the host counter reservation when the partitioned PMU is
+ * already loaded on the CPU.
+ */
+void kvm_pmu_reload_part(struct kvm_vcpu *vcpu)
+{
+	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
+	bool was_loaded;
+
+	guard(preempt)();
+
+	was_loaded = vcpu->arch.pmu.loaded_on_cpu;
+	if (was_loaded)
+		__kvm_pmu_put(vcpu, false);
+	else
+		kvm_pmu_drain_pending_ovf(vcpu);
+
+	if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
+		__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, &=, ~ARMV8_PMU_PMCR_LP);
+
+	__vcpu_rmw_sys_reg(vcpu, PMOVSSET_EL0, &=, mask);
+	__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, &=, mask);
+	__vcpu_rmw_sys_reg(vcpu, PMCNTENSET_EL0, &=, mask);
+
+	kvm_vcpu_load_fgt(vcpu);
+	if (vcpu == kvm_get_running_vcpu() && has_vhe() &&
+	    cpus_have_final_cap(ARM64_HAS_FGT)) {
+		write_sysreg_s(*vcpu_fgt(vcpu, HDFGRTR_EL2), SYS_HDFGRTR_EL2);
+		write_sysreg_s(*vcpu_fgt(vcpu, HDFGWTR_EL2), SYS_HDFGWTR_EL2);
+		isb();
+	}
+
+	if (was_loaded) {
+		__kvm_pmu_load(vcpu, false);
+	} else {
+		bool hpme_active = (__vcpu_sys_reg(vcpu, MDCR_EL2) &
+				    MDCR_EL2_HPME) &&
+				   kvm_pmu_hyp_counter_mask(vcpu);
+
+		if ((__vcpu_sys_reg(vcpu, PMCR_EL0) & ARMV8_PMU_PMCR_E) ||
+		    hpme_active)
+			kvm_pmu_set_guest_owned(vcpu);
+		else if (kvm_pmu_get_access(vcpu) == VCPU_PMU_ACCESS_GUEST_OWNED)
+			__kvm_pmu_load(vcpu, true);
+
+		if (!vcpu->arch.pmu.loaded_on_cpu &&
+		    vcpu == kvm_get_running_vcpu())
+			kvm_arm_setup_mdcr_el2(vcpu);
+	}
+}
+
+static void kvm_pmu_set_guest_owned(struct kvm_vcpu *vcpu)
+{
+	lockdep_assert_preemption_disabled();
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm) &&
+	    vcpu == kvm_get_running_vcpu()) {
+		vcpu->arch.pmu.access = VCPU_PMU_ACCESS_GUEST_OWNED;
+		__kvm_pmu_load(vcpu, true);
+	}
+}
+
 /**
  * kvm_pmu_host_start() - Publish host PMU enablement and enable host counters
  *
diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 7429a826ae03a..653a89b3f11f9 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -582,9 +582,8 @@ void kvm_pmu_nested_transition(struct kvm_vcpu *vcpu)
 	unsigned long mask;
 	int i;
 
-	if (!vcpu->arch.pmu.created)
+	if (!vcpu->arch.pmu.created || kvm_pmu_is_partitioned(vcpu->kvm))
 		return;
-
 	mask = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
 	for_each_set_bit(i, &mask, 32) {
 		struct kvm_pmc *pmc = kvm_vcpu_idx_to_pmc(vcpu, i);
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 4967e67b63989..2fa91264649e9 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -925,6 +925,11 @@ void kvm_vcpu_reload_pmu(struct kvm_vcpu *vcpu)
 {
 	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
 
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		kvm_pmu_reload_part(vcpu);
+		return;
+	}
+
 	__vcpu_rmw_sys_reg(vcpu, PMOVSSET_EL0, &=, mask);
 	__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, &=, mask);
 	__vcpu_rmw_sys_reg(vcpu, PMCNTENSET_EL0, &=, mask);
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 6ac8a6b2c61be..d710658268837 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3168,6 +3168,7 @@ static bool access_mdcr(struct kvm_vcpu *vcpu,
 			const struct sys_reg_desc *r)
 {
 	u64 hpmn, val, old = __vcpu_sys_reg(vcpu, MDCR_EL2);
+	u64 reload_mask = MDCR_EL2_HPME;
 
 	if (!p->is_write) {
 		p->regval = old;
@@ -3189,11 +3190,15 @@ static bool access_mdcr(struct kvm_vcpu *vcpu,
 
 	__vcpu_assign_sys_reg(vcpu, MDCR_EL2, val);
 
+	if (kvm_pmu_is_partitioned(vcpu->kvm))
+		reload_mask |= MDCR_EL2_HPMN | MDCR_EL2_HPMD | MDCR_EL2_HCCD |
+			       MDCR_EL2_TPM | MDCR_EL2_TPMCR;
+
 	/*
-	 * Request a reload of the PMU to enable/disable the counters
-	 * affected by HPME.
+	 * Request a reload of the PMU to update the counters and filters
+	 * affected by MDCR_EL2.
 	 */
-	if ((old ^ val) & MDCR_EL2_HPME)
+	if ((old ^ val) & reload_mask)
 		kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
 
 	return true;
@@ -5487,8 +5492,10 @@ void kvm_reset_sys_regs(struct kvm_vcpu *vcpu)
 
 	set_bit(KVM_ARCH_FLAG_ID_REGS_INITIALIZED, &kvm->arch.flags);
 
-	if (kvm_vcpu_has_pmu(vcpu))
+	if (kvm_vcpu_has_pmu(vcpu)) {
+		kvm_pmu_reset_access(vcpu);
 		kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
+	}
 }
 
 /**
@@ -5722,6 +5729,9 @@ int kvm_sys_reg_set_user(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg,
 		ret = 0;
 	}
 
+	if (!ret && kvm_vcpu_has_pmu(vcpu) && kvm_pmu_is_partitioned(vcpu->kvm))
+		kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
+
 	return ret;
 }
 
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index a0079b3b987cd..146828a9d3c6f 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -8,6 +8,7 @@
 #define __ASM_ARM_KVM_PMU_H
 
 #include <linux/atomic.h>
+#include <linux/kvm_types.h>
 #include <linux/perf_event.h>
 #include <linux/perf/arm_pmuv3.h>
 #include <linux/perf/arm_pmu.h>
@@ -45,6 +46,8 @@ struct kvm_pmu {
 	atomic64_t pmovs_pending;
 	int irq_num;
 	bool created;
+	bool loaded_on_cpu;
+	enum vcpu_pmu_register_access access;
 };
 
 struct arm_pmu_entry {
@@ -103,11 +106,21 @@ bool kvm_pmu_is_partitioned(struct kvm *kvm);
 u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg);
 void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 			      u64 val, bool set);
+void kvm_pmu_reload_part(struct kvm_vcpu *vcpu);
 u64 kvm_pmu_guest_counter_mask(void);
 void kvm_pmu_load(struct kvm_vcpu *vcpu);
 void kvm_pmu_put(struct kvm_vcpu *vcpu);
 bool kvm_pmu_host_start(void);
 bool kvm_pmu_host_stop(void);
+
+#define kvm_pmu_get_access(vcpu)	((vcpu)->arch.pmu.access)
+#define kvm_pmu_reset_access(vcpu)					\
+	do {								\
+		struct kvm_vcpu *__vcpu = (vcpu);			\
+		__vcpu->arch.pmu.access = VCPU_PMU_ACCESS_FREE;		\
+		atomic64_set(&__vcpu->arch.pmu.pmovs_pending, 0);	\
+	} while (0)
+
 /*
  * Updates the vcpu's view of the pmu events for this cpu.
  * Must be called before every vcpu run after disabling interrupts, to ensure
@@ -135,6 +148,7 @@ bool kvm_pmc_counts_at_el2(struct kvm_pmc *pmc);
 void kvm_pmu_nested_transition(struct kvm_vcpu *vcpu);
 #else
 struct kvm_pmu {
+	bool loaded_on_cpu;
 };
 
 static inline bool kvm_supports_guest_pmuv3(void)
@@ -153,6 +167,12 @@ static inline bool kvm_pmu_is_partitioned(struct kvm *kvm)
 	return false;
 }
 
+static inline enum vcpu_pmu_register_access kvm_pmu_get_access(struct kvm_vcpu *vcpu)
+{
+	return VCPU_PMU_ACCESS_FREE;
+}
+
+static inline void kvm_pmu_reset_access(struct kvm_vcpu *vcpu) {}
 static inline u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu,
 					  unsigned int reg)
 {
@@ -161,6 +181,7 @@ static inline u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu,
 static inline void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu,
 					    unsigned int reg, u64 val,
 					    bool set) {}
+static inline void kvm_pmu_reload_part(struct kvm_vcpu *vcpu) {}
 static inline void kvm_pmu_load(struct kvm_vcpu *vcpu) {}
 static inline void kvm_pmu_put(struct kvm_vcpu *vcpu) {}
 static inline void kvm_pmu_set_counter_value(struct kvm_vcpu *vcpu,
-- 
2.56.1.987.g2ec0ab4260-goog

