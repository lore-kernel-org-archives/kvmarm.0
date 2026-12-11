Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013380;
	b=epBxqgTfWzuEn3r03Nbkq0oQbZyhUUZJRLSuf/bEbnGU8CTWDHCC7a3/G+kguPkrB6/F
	 9b2FB6ZOI9CsXIHAPiGZuubGtJpP3NbLVSSHBBEjgGALtf5BrZ5Sv2IcpmzrJ5oHHvTCj
	 2poQbXXiJVgMmf2OuLK8STqSlrcgQj6zmQgBRKu5uvOFD4wsM47QOfnDJqOZcr5/IVHu6
	 nGxvv/CiRkeBkqDNYOicUPAS4wqUq5Ie+AX/sN524zNSODAPN+JrWaZ9FKULLksJJMECa
	 LZSmXWKfv87B4S0IvYwICLKWZgs33Gp47rhqiDHmSRAN8JIkJLY6ZIvMljRZh+FOg9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
	b=IWIxnBvDK31qgGqD84mnDPTLNfXdcHWaORaKaxZBACDelAsi5Kf4yiFF+7bJox6NXbte
	 E9pXiYleSjZLu09GQMKLa02K2hXPLxC5ss48uvVH8vOWY8CoU67E0Yhb0Jcms3KAyPIyM
	 XWo1ALLCqejcPhCiNjH27SwEGpUIjVr3ClbrbASJ6zd+Envzr3VjffAKp8dAll4Bb0wrW
	 T08WApmLIf5oRlcbG3+upMh1LlUGDDej9ZXOOAS3u4zdcHAU4ijUQ6EyWv7klDnjMPaOA
	 jQFUbs/ULMfAQUba2HhDYySt5IhFWUPfbb4mheLSPNTDvzeS5bUZQGzZVT/Rx88r+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HrFXKKDU;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB680606C79B
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB680606C79B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HrFXKKDU
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ab4f652f9bso1093935b6e.0
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013379; x=1797618179; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
        b=HrFXKKDUmwiNpqLtox72eq+xAnO41PKzUl9xz4xrXbaFlPfoIeOzONYJZYS5AWGC1c
         lnTcVTCbUFao8N0Jc8DMNFV571Evk51QhkiUyjqMsutjK05q3hVo8XuE7t81VFi809PW
         uG/AUglCSGdcEtSk1XtMNz/GpS87AotrNSGXhLNWtixEEsTu7xl1gLEM33GZyHRHV1Zw
         MT9z2cpzliZL5y2EE+j3+s+rFryyaXA7GhugtBr9oxDDxn5pDP3ZUksRlCqX+hmYnoOw
         0AJWn3JhaGsNbpAuemN65/Bemrsf+H5snOuOI9Hq7TjPdQKEkG8gCWRp6s9IaehM30W8
         beMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013379; x=1797618179;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
        b=BXxeU1fCs+gO8MSZKcZE3Pzwc8yB16JB6cUjUDHWG/f36860P3FiFeIzq4tDUtNVmi
         GUMBjJUyqSz+n0wFDKDjuqokCwWJLS+6QJvfFWGMPXXui8W3R0ekxdGpgIKQMA14TK+K
         zlGit/nYYtNfsifM32kDL9zvicgUu4mXTo685om2JaIGdpivrAsV9KeZ+mJmAflePuCK
         FYUFcXb5FDrWWsx/Ow66FYgJoVJFMnjW2n7d98izprRGff9SsiELjr6qWTvEw519BylK
         n1TjJ9nX7JQM1SV6wptRYniumC1OSmFlxKfQE1EU0Y9AYFyAfjumCN+zk3r1Am0tQbc5
         bqCw==
X-Forwarded-Encrypted: i=1; AL+hErHNQicS2i4q/1K1Kgj4rhcZy9Ange8jri8+XmpBpIGWUcZWGV+3vLyVMDTXOsDDCjXINP9S4ew=@lists.linux.dev
X-Gm-Message-State: APuU4Z+mzib4UGtOVzfOtkp0aIITtcuwa40jJwQVDBywWlAhWaiLOzI1
	zw6/Y0eAvq0UholwyMa9DpKdKMhixTcbN9dJrSy8OCYUKCtx0fBB+1wqE4GRMxpHSpIIqxCYRgh
	oUY7pgcszDqHaJYJzF274FTlK2A==
X-Received: from jahd23.prod.google.com ([2002:a05:6638:86d7:b0:624:4ecc:508d])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a16:b0:571:ceaa:3e29 with SMTP id 5614622812f47-57fc5c9993emr3261975b6e.0.1797013378719;
 Fri, 11 Dec 2026 10:22:58 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:23 +0000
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
Message-ID: <20261211182238.2460233-17-coltonlewis@google.com>
Subject: [PATCH v11 16/31] KVM: arm64: Enforce PMU event filter at vcpu_load()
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

The KVM PMU event filter uAPI requires disallowed events not to count.
Because userspace can install or update the event filter independently
of guest register writes, re-apply the filter on every vCPU load as well
as on trapped PMEVTYPER<n>_EL0 and PMCCFILTR_EL0 writes, excluding all
exception levels in hardware whenever the selected event is blocked.

Teach kvm_pmc_counts_at_el2() to honor MDCR_EL2.HCCD for PMCCNTR_EL0 in
addition to MDCR_EL2.HPMD for non-hypervisor event counters, and reuse
kvm_pmc_counts_at_el{0,1,2}() in kvm_pmu_apply_single_event_filter() to
compute the physical EL0 and EL1 exclusion bits (remapping guest EL2
counting onto physical EL1 when is_hyp_ctxt(vcpu) is true).

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-direct.c | 76 +++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pmu.c        |  7 +++-
 2 files changed, 82 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 30aa8c628b811..f941f1d377d6f 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -266,6 +266,65 @@ u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg)
 	}
 }
 
+static void kvm_pmu_apply_single_event_filter(struct kvm_vcpu *vcpu, u8 idx)
+{
+	struct kvm_pmc *pmc;
+	u64 guest_counters;
+	bool count_el0, count_el1;
+	u64 val, evsel;
+
+	guard(preempt)();
+
+	if (!kvm_pmu_part_on_cpu(vcpu))
+		return;
+
+	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	if (KVM_BUG_ON(idx >= KVM_ARMV8_PMU_MAX_COUNTERS ||
+		       !(guest_counters & BIT_ULL(idx)), vcpu->kvm))
+		return;
+
+	pmc = kvm_vcpu_idx_to_pmc(vcpu, idx);
+
+	if (idx == ARMV8_PMU_CYCLE_IDX) {
+		val = __vcpu_sys_reg(vcpu, PMCCFILTR_EL0);
+		val &= kvm_pmu_evtyper_mask(vcpu->kvm) &
+		       ~kvm_pmu_event_mask(vcpu->kvm);
+		evsel = ARMV8_PMUV3_PERFCTR_CPU_CYCLES;
+	} else {
+		val = __vcpu_sys_reg(vcpu, PMEVTYPER0_EL0 + idx);
+		val &= kvm_pmu_evtyper_mask(vcpu->kvm);
+		evsel = val & kvm_pmu_event_mask(vcpu->kvm);
+	}
+
+	if (vcpu->kvm->arch.pmu_filter &&
+	    evsel != ARMV8_PMUV3_PERFCTR_SW_INCR &&
+	    evsel != ARMV8_PMUV3_PERFCTR_CHAIN &&
+	    !test_bit(evsel, vcpu->kvm->arch.pmu_filter)) {
+		count_el0 = false;
+		count_el1 = false;
+	} else {
+		count_el0 = kvm_pmc_counts_at_el0(pmc);
+		if (is_hyp_ctxt(vcpu))
+			count_el1 = kvm_pmc_counts_at_el2(pmc);
+		else
+			count_el1 = kvm_pmc_counts_at_el1(pmc);
+	}
+
+	val &= ~(ARMV8_PMU_INCLUDE_EL2 |
+		 ARMV8_PMU_EXCLUDE_EL0 | ARMV8_PMU_EXCLUDE_EL1 |
+		 ARMV8_PMU_EXCLUDE_NS_EL0 | ARMV8_PMU_EXCLUDE_NS_EL1 |
+		 ARMV8_PMU_EXCLUDE_EL3);
+	if (!count_el0)
+		val |= ARMV8_PMU_EXCLUDE_EL0;
+	if (!count_el1)
+		val |= ARMV8_PMU_EXCLUDE_EL1;
+
+	if (idx == ARMV8_PMU_CYCLE_IDX)
+		write_pmccfiltr(val);
+	else
+		write_pmevtypern(idx, val);
+}
+
 /**
  * kvm_pmu_direct_reg_write() - Write a guest PMU register for Partitioned PMU
  * @vcpu: Pointer to vcpu struct
@@ -304,6 +363,7 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 		if (reg == PMCCFILTR_EL0)
 			mask &= ~kvm_pmu_event_mask(vcpu->kvm);
 		__vcpu_assign_sys_reg(vcpu, reg, val & mask);
+		kvm_pmu_apply_single_event_filter(vcpu, reg - PMEVTYPER0_EL0);
 		break;
 	case PMCNTENSET_EL0:
 		val &= kvm_vcpu_pmu_guest_counter_mask(vcpu);
@@ -365,6 +425,21 @@ u64 kvm_pmu_guest_counter_mask(void)
 	return kvm_vcpu_pmu_guest_counter_mask(kvm_get_running_vcpu());
 }
 
+static void kvm_pmu_apply_event_filter(struct kvm_vcpu *vcpu)
+{
+	struct arm_pmu *pmu = vcpu->kvm->arch.arm_pmu;
+	unsigned long guest_counters;
+	u8 i;
+
+	if (!pmu)
+		return;
+
+	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+
+	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS)
+		kvm_pmu_apply_single_event_filter(vcpu, i);
+}
+
 /**
  * kvm_pmu_load() - Load untrapped PMU registers
  * @vcpu: Pointer to struct kvm_vcpu
@@ -396,6 +471,7 @@ void kvm_pmu_load(struct kvm_vcpu *vcpu)
 	}
 
 	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	kvm_pmu_apply_event_filter(vcpu);
 
 	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS) {
 		val = __vcpu_sys_reg(vcpu, PMEVCNTR0_EL0 + i);
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 29e65a314a8a5..8d8cfc71408db 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -970,8 +970,13 @@ bool kvm_pmc_counts_at_el2(struct kvm_pmc *pmc)
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	u64 mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
 
-	if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) && (mdcr & MDCR_EL2_HPMD))
+	if (pmc->idx == ARMV8_PMU_CYCLE_IDX) {
+		if (mdcr & MDCR_EL2_HCCD)
+			return false;
+	} else if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) &&
+		   (mdcr & MDCR_EL2_HPMD)) {
 		return false;
+	}
 
 	return kvm_pmc_read_evtreg(pmc) & ARMV8_PMU_INCLUDE_EL2;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

