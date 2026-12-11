Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013394;
	b=kpCqB7CTR2p9/wbZ9492TX3xhXwpbLHXhgRXkqaK5B62C1kkt0FjFVvDGTvZO4b4t/45
	 Bc/dT/UTSUA3SMFwVVHHMKYD/zv95DpPgVAbGGmRz7nmx2F0wKYsTsEC1XLyVrriO8lo+
	 FTm7SPcTHxxSKXU+s51dCATylAz/zpatC/ySiBEun+WjBC758A4hoD5/AtYCmRiSMRim2
	 N5qsx2lMLl8HEktBMVnBHnpTDveBTBge7OU3Uu8sMEpZURJJoZ1n5kkFlHuPUankmL5op
	 xXfgOZsq/ZW/SPD4ajibXzFiopozgrgPYIQD7rVqp/d/5e8Jd+mZVsotVPQleCKDszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
	b=wzgKXI8Mrmmbwn5trnz8attDebOFouMXHG0H7a/p3L5Ah8WmaETM7BqI3FRljL5jSW1m
	 tOga2SrjMUBWP/KCaq/bzEGCChRnjhy0p3N5jfNndVk/w/ZTJPQG09c2YUN2RMhX6oNP0
	 acrXeVwRF7UemoXOQZHxVGoccngjYS/oHCLyMKivc2gq1tlm4hb/hmekFD1djEvEDeSHy
	 Xu6gopvvntQQ2dbiMzUmxxzEMWu+uOBU+vcGPzwpD373DJ5y8Acq5nH1IVYxZRe0kHork
	 c6FLnG7awW5iTKtK9k/fQGASgOF2hhwh31mkv2lzHHRE2Z83lhhfiTUZSaR2U1s3VMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbnrlM6d;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9209760A5BD0
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9209760A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbnrlM6d
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1959302b6e.0
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013393; x=1797618193; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
        b=bbnrlM6dCPwPwaHVC+tv3f3/npoOsfazRg2Qr/yKN61IatxAgAPCvyA67qzPMXTxSP
         odS0vPEqvd7RyWghhK5p0ECQNgymzpcMe3QI9LjnoSQhJ16y3nBOQsneqPmpHmfUV7Rc
         qjaWmdZRcHhMCu2Y6olOnwLNhH2qF1O/SfU+q93iFZ1jUpYP1l42VNJM6gvQTWw5AhIi
         6x6dpRNrdoH5u0m9J6VRYzEiuZJdG4tW91eD9i9/SA0X/4F+15tkogdjBtsJpNCEvi9S
         gIZY1y5/ZFa6GDlY9h9Jk8ggBCwhU6YooGAe41LVUvoRCq2Bs5gptlRqruQBuiw2V/2y
         O4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013393; x=1797618193;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
        b=XCr9bqyt+TWO7BPDRdS9apx98bj3wvNxBQarxOf8WrzLLAmN/WzFsv3cCyimHjP3eS
         tbQAE9VKDxoiH/4i4nISCyk4gjtt9ERKU3cnOFXIYsfIkturvmrXKJrOL9pUHyY8AiCn
         gqahLz3J/+YlbWPEb5uZmqe9AcWGHdEnL0290giW+jTQcKjCf+0f/gzEpZBDhUJelQUe
         qNoSF+FCGMxx0E9TqugMvazaDODvvL4Cy9RVgiJHKxghQMF+r9KUtb5LqW24w0yOP2Li
         9CMQ7ouYgirOX6pKKtSIIZr4EfoSXoSQthzBRc93n0jhNA/2f+hw19LTNrSkEwh9yLi2
         zGcg==
X-Forwarded-Encrypted: i=1; AL+hErFGkOhy978cJQcQ3cGfiA/oSIZNV997Dh7JzKtIA+c0apqY3UhhAoZi30XuwLDsXh9u6xMK6Bw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8w0djSwc9uGHxvU78+8dv3KsExb6c8JFaJ6/c8QyKtdfoh41Q0
	JvyZ5jeM7Su+N3g0YxV98wu4e2ZP+Fd4SgbRh0BeFnVWmWV1re3rhwcPnWC21SPkpBJI6LbF4ij
	jBw7CI6tYM413srCHOq+ShKx14A==
X-Received: from jabis8.prod.google.com ([2002:a05:6638:8508:b0:622:d468:1da5])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5189:b0:573:4714:5d7c with SMTP id 5614622812f47-57fc62a70f5mr3974969b6e.66.1797013392503;
 Fri, 11 Dec 2026 10:23:12 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:30 +0000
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
Message-ID: <20261211182238.2460233-24-coltonlewis@google.com>
Subject: [PATCH v11 23/31] KVM: arm64: Detect overflows for the Partitioned PMU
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

Evaluate whether any enabled and unmasked guest counter has overflowed
in kvm_pmu_part_overflow_status() so KVM updates the virtual PMU
interrupt level in the vGIC (or userspace IRQ state) across VM entries
and host PMU overflow interrupts:
- Outside interrupt context (including kvm_pmu_flush_hwstate() before
  guest entry), drain live hardware guest overflows and pmovs_pending
  into shadow PMOVSSET_EL0; in interrupt/pseudo-NMI context, accumulate
  any extra hardware overflows into pmovs_pending and read
  PMOVSSET_EL0 | pmovs_pending without modifying sys_regs[].
- Check (PMOVSSET_EL0 & PMINTENSET_EL1) against PMCR_EL0.E for guest
  counters 0..HPMN-1 and PMCCNTR_EL0, and against MDCR_EL2.HPME for
  nested hypervisor counters HPMN..N-1.
- In kvm_pmu_handle_guest_irq(), raise KVM_REQ_IRQ_PENDING and kick the
  vCPU (or queue overflow_work when running in NMI context) when an
  unmasked guest overflow occurs.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-direct.c | 99 +++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pmu-emul.c   |  4 +-
 arch/arm64/kvm/pmu.c        |  8 +++
 include/kvm/arm_pmu.h       |  2 +
 4 files changed, 111 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index d7d54dccb9cb5..c3d70fb477d4b 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -841,6 +841,105 @@ void kvm_pmu_handle_guest_irq(u64 pmovsr)
 	write_pmovsclr(govf);
 	isb();
 	atomic64_or(govf, &vcpu->arch.pmu.pmovs_pending);
+
+	if (kvm_pmu_part_overflow_status(vcpu)) {
+		kvm_make_request(KVM_REQ_IRQ_PENDING, vcpu);
+
+		if (!in_nmi())
+			kvm_vcpu_kick(vcpu);
+		else
+			irq_work_queue(&vcpu->arch.pmu.overflow_work);
+	}
+}
+
+/**
+ * kvm_pmu_part_overflow_status() - Determine if any guest counters have overflowed
+ * @vcpu: Pointer to struct kvm_vcpu
+ *
+ * Determine if any guest counters have overflowed and therefore an
+ * IRQ needs to be injected into the guest. Outside interrupt context,
+ * drain live hardware overflows and pmovs_pending into shadow
+ * PMOVSSET_EL0 so guest-visible state is architectural before entry.
+ * If an overflow is detected while access is VCPU_PMU_ACCESS_FREE
+ * (for example, after state restoration via KVM_SET_ONE_REG),
+ * transition the vCPU to VCPU_PMU_ACCESS_GUEST_OWNED.
+ *
+ * Return: True if there was an overflow, false otherwise
+ */
+bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu)
+{
+	u64 mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	u64 hyp_mask = kvm_pmu_hyp_counter_mask(vcpu);
+	bool in_irq = in_hardirq() || in_nmi();
+	bool irqs_saved = false;
+	bool running = false;
+	unsigned long flags = 0;
+	u64 pmovs, pmint, pmcr, reg;
+	bool overflow;
+
+	if (!in_irq) {
+		preempt_disable();
+		running = vcpu == kvm_get_running_vcpu();
+		if (kvm_pmu_part_on_cpu(vcpu)) {
+			local_irq_save(flags);
+			irqs_saved = true;
+			kvm_pmu_drain_pending_ovf(vcpu);
+		} else if (running) {
+			kvm_pmu_drain_pending_ovf(vcpu);
+		}
+	} else if (kvm_pmu_part_on_cpu(vcpu)) {
+		u64 hw_ovf = read_sysreg(pmovsset_el0) & mask;
+
+		if (hw_ovf) {
+			write_sysreg(hw_ovf, pmovsclr_el0);
+			isb();
+			atomic64_or(hw_ovf, &vcpu->arch.pmu.pmovs_pending);
+		}
+	}
+
+	pmovs = atomic64_read(&vcpu->arch.pmu.pmovs_pending);
+	if (in_irq || !running) {
+		/* Pairs with smp_wmb() in kvm_pmu_drain_pending_ovf(). */
+		smp_rmb();
+	}
+	pmovs |= READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMOVSSET_EL0));
+	if (!(pmovs & mask)) {
+		if (irqs_saved)
+			local_irq_restore(flags);
+		if (!in_irq)
+			preempt_enable();
+		return false;
+	}
+
+	if (kvm_pmu_part_on_cpu(vcpu)) {
+		pmint = read_pmintenset();
+		pmcr = read_pmcr();
+	} else {
+		pmint = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt,
+					       PMINTENSET_EL1));
+		pmcr = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMCR_EL0));
+	}
+
+	if (irqs_saved)
+		local_irq_restore(flags);
+	if (!in_irq)
+		preempt_enable();
+
+	reg = pmovs & pmint & mask;
+	if (!(pmcr & ARMV8_PMU_PMCR_E))
+		reg &= hyp_mask;
+	if (hyp_mask && !(__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_HPME))
+		reg &= ~hyp_mask;
+
+	overflow = !!reg;
+
+	if (overflow && !in_irq &&
+	    kvm_pmu_get_access(vcpu) == VCPU_PMU_ACCESS_FREE) {
+		scoped_guard(preempt)
+			kvm_pmu_set_guest_owned(vcpu);
+	}
+
+	return overflow;
 }
 
 /**
diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 653a89b3f11f9..aa30b1c597c54 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -254,7 +254,7 @@ void kvm_pmu_reprogram_counter_mask(struct kvm_vcpu *vcpu, u64 val)
  * counter where the values of the global enable control, PMOVSSET_EL0[n], and
  * PMINTENSET_EL1[n] are all 1.
  */
-bool kvm_pmu_overflow_status(struct kvm_vcpu *vcpu)
+bool kvm_pmu_emul_overflow_status(struct kvm_vcpu *vcpu)
 {
 	u64 reg = __vcpu_sys_reg(vcpu, PMOVSSET_EL0);
 
@@ -386,7 +386,7 @@ static void kvm_pmu_perf_overflow(struct perf_event *perf_event,
 		kvm_pmu_counter_increment(vcpu, BIT(idx + 1),
 					  ARMV8_PMUV3_PERFCTR_CHAIN);
 
-	if (kvm_pmu_overflow_status(vcpu)) {
+	if (kvm_pmu_emul_overflow_status(vcpu)) {
 		kvm_make_request(KVM_REQ_IRQ_PENDING, vcpu);
 
 		if (!in_nmi())
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 2fa91264649e9..150bbeaa97013 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -409,6 +409,14 @@ u64 kvm_pmu_evtyper_mask(struct kvm *kvm)
 	return mask;
 }
 
+bool kvm_pmu_overflow_status(struct kvm_vcpu *vcpu)
+{
+	if (kvm_pmu_is_partitioned(vcpu->kvm))
+		return kvm_pmu_part_overflow_status(vcpu);
+
+	return kvm_pmu_emul_overflow_status(vcpu);
+}
+
 static void kvm_pmu_update_state(struct kvm_vcpu *vcpu)
 {
 	struct kvm_pmu *pmu = &vcpu->arch.pmu;
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 67c6452bb6953..9be7905080574 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -93,6 +93,8 @@ bool kvm_set_pmuserenr(u64 val);
 void kvm_vcpu_pmu_restore_guest(struct kvm_vcpu *vcpu);
 void kvm_vcpu_pmu_restore_host(struct kvm_vcpu *vcpu);
 void kvm_vcpu_pmu_resync_el0(void);
+bool kvm_pmu_emul_overflow_status(struct kvm_vcpu *vcpu);
+bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu);
 
 #define kvm_vcpu_has_pmu(vcpu)					\
 	(vcpu_has_feature(vcpu, KVM_ARM_VCPU_PMU_V3))
-- 
2.56.1.987.g2ec0ab4260-goog

