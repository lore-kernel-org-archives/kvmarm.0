Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013393;
	b=vJsOdJTrpsACZyiU3/qfG9pLiK8Av4X5R/Iyo1dM/BQAXCwQLzWoDga6I9o3WNHc7q6B
	 vTre5+tygm+pHXnFUJFDgkgED7EsqDNuhg0mN/V5i2FCWWvH886PHMb8ygN4zcFVTk5/0
	 dZDEQtLJPtqXH+/RAhYj9cJYBrL7TyAvUavY8E2M1CSHD9KPPbhqJXtCSz2ibtKxIWGhS
	 tD8+eZZ2NwAihgaiIfqdq4J1qVKDsrta6oMvu35KHmWq63HIfhJx5LHuAq827UmtMq/b1
	 Lvejzdakppg41ZPavOjzvYxEtTp6nVcw/PJ40Tkq0kOUw2Etp/7DkCbrUvMNF+WguEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=l5UpizNLxZ7OalHrKzdDK3Hi/od9F2q+ScBJnXo1dkQ=;
	b=O4ixg/4nspl1DuCshfK90AeNyIQVzoF+Vn6K6NJp/0z4DCufwquOiQ7lDe42CCMoZSFX
	 ohBHtjoESj9aVGH+LbhgC+Nu3GRkaMiCnsWug8H316ZgQ/nqbF6d9/PZH18lMHTkQRZGC
	 KnkwTneYEspYEnRsAJqSJWwHw9LlNameyS8eHYQWHd9vl8LPuurbMgcmTpvO6OmGy5daD
	 AyWmJDc1H8ifyKoS/hYRYDvNEu6ooMUFJFEO25LLso0sxdrWl5QIdY2Zqz6C2CHFwnNAx
	 QNvEYWy3Xw/C0iCE0tlxiLDWg1HrXaUQpM0X+mjxyt7LN/YopqM3eWVZcB6fic6yUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VKPmvKAx;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF80360A5BD0
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF80360A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VKPmvKAx
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8642a91b400so1480818a34.3
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013392; x=1797618192; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5UpizNLxZ7OalHrKzdDK3Hi/od9F2q+ScBJnXo1dkQ=;
        b=VKPmvKAxH5P+y/50i7Ag6oHDWESi9pX1HDHrsHGGqVoQNpDTee4Tub+SdVj+Xy6NnS
         lBa9MYDzjiN6nBykS5n2qqX31nAKeH/ok5XPTH9Xmt8cT+lOBhQ/gvCAFF4Jjqww5fvT
         LXbKOqO5LCCL+oqeCLk6yawFHXQBHALQK64+m62p2D93V3jX2xnATfLbL9Ju818Pmy7b
         +kkqECky0uFDhi2ZGjaqOHGPQyq9zn1WTgRcNZ1xc9wJjoRXSjAhpqqYQIEfMvGe3y2M
         QwIghyve+zBNbusM8dwNeA4S1ZYu5sNKCRNVbCaNVNyNThRRRSc1+qLLFs3CqU6mrSva
         n08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013392; x=1797618192;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5UpizNLxZ7OalHrKzdDK3Hi/od9F2q+ScBJnXo1dkQ=;
        b=B4+vDOWJnrjcGALpj/TL69gIEXIhwxv0uq7dLaoi/yknOeB+BeuflzxLPY/E7S4HlV
         YcTpo3JYbjATGPZcXzRrd3bZGFy/xE4F27xAkjviXvwg1heoBG7Bd441bHr0ZsFuG9Xu
         30i3J15K992gS59Hq4zz1pRp6NBC4EAaTsKt/S9Dir4mCBNW708lgkzXXj2V8Ny4fCWt
         OuMmFqZRuJrbXXRMDHSwIm9XxhX/tGmF0am+f2nzmU3Cx0e/zimLRwIrcnLNFjRTbHhU
         45tUGve99zHPcNutoKeTRuIgGwCKiy+ylV66QxXbLEKXG/SwtK7ZWpPNG3LDwGZbMNfm
         AKMw==
X-Forwarded-Encrypted: i=1; AL+hErFGItncpwM+4G4UPI4gkLmzKJ5YjRooAzdQnVFqP5YxesFiDmgRLW3ofMP1eXMiTsfcgftma5A=@lists.linux.dev
X-Gm-Message-State: APuU4Z+mfdAmOXQNngAemhV+zFqB5ZZkBAtQPXamfVCQP7PGGDSP9rBn
	nUdCk/BwStpXSwQdc7bz1zvyuD7lA+f3nGOLx25KJb19XOnwiUx7QEttqrXE9vVcpBilfJah+pw
	EBH1g44D9uDe5+sNAOA5g02qbrg==
X-Received: from ilbep9-n2.prod.google.com ([2002:a05:6e02:2a09:20b0:51f:7667:1233])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:35c:10b0:572:6ee:8b65 with SMTP id 5614622812f47-57fc5e86e30mr2721403b6e.3.1797013391751;
 Fri, 11 Dec 2026 10:23:11 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:29 +0000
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
Message-ID: <20261211182238.2460233-23-coltonlewis@google.com>
Subject: [PATCH v11 22/31] perf: arm_pmuv3: Handle IRQs for Partitioned PMU
 guest counters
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

Because ARM hardware does not directly inject PMU PPIs into guests,
overflows on partitioned guest counters raise physical PMU interrupts
that enter the host's armv8pmu_handle_irq() handler.

Update armv8pmu_handle_irq() to read PMOVSCLR_EL0 without blindly
clearing guest overflow bits:
- Pass pmovsr to kvm_pmu_handle_guest_irq(), which clears guest-reserved
  overflow bits in hardware and accumulates them atomically into
  vcpu->arch.pmu.pmovs_pending so vCPU context drains them into shadow
  PMOVSSET_EL0 outside interrupt/pseudo-NMI context.
- Mask out guest-reserved counter bits before clearing and processing
  host perf overflows, returning IRQ_HANDLED early when only guest
  counters overflowed or no host events are active.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm/include/asm/arm_pmuv3.h   |  6 ++++++
 arch/arm64/include/asm/arm_pmuv3.h |  5 +++++
 arch/arm64/kvm/pmu-direct.c        | 25 +++++++++++++++++++++++++
 drivers/perf/arm_pmuv3.c           | 29 ++++++++++++++++-------------
 include/kvm/arm_pmu.h              |  2 ++
 5 files changed, 54 insertions(+), 13 deletions(-)

diff --git a/arch/arm/include/asm/arm_pmuv3.h b/arch/arm/include/asm/arm_pmuv3.h
index 46bdf452b1844..8ad4b34bed7d7 100644
--- a/arch/arm/include/asm/arm_pmuv3.h
+++ b/arch/arm/include/asm/arm_pmuv3.h
@@ -180,6 +180,11 @@ static inline void write_pmintenset(u32 val)
 	write_sysreg(val, PMINTENSET);
 }
 
+static inline u32 read_pmintenset(void)
+{
+	return read_sysreg(PMINTENSET);
+}
+
 static inline void write_pmintenclr(u32 val)
 {
 	write_sysreg(val, PMINTENCLR);
@@ -232,6 +237,7 @@ static inline u64 kvm_pmu_guest_counter_mask(void)
 	return 0;
 }
 
+static inline void kvm_pmu_handle_guest_irq(u64 pmovsr) {}
 static inline bool kvm_pmu_host_start(void) { return false; }
 static inline bool kvm_pmu_host_stop(void) { return false; }
 
diff --git a/arch/arm64/include/asm/arm_pmuv3.h b/arch/arm64/include/asm/arm_pmuv3.h
index cf2b2212e00a2..9037a28365951 100644
--- a/arch/arm64/include/asm/arm_pmuv3.h
+++ b/arch/arm64/include/asm/arm_pmuv3.h
@@ -110,6 +110,11 @@ static inline void write_pmintenset(u64 val)
 	write_sysreg(val, pmintenset_el1);
 }
 
+static inline u64 read_pmintenset(void)
+{
+	return read_sysreg(pmintenset_el1);
+}
+
 static inline void write_pmintenclr(u64 val)
 {
 	write_sysreg(val, pmintenclr_el1);
diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 80105a40e690a..d7d54dccb9cb5 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -818,6 +818,31 @@ static void kvm_pmu_set_guest_owned(struct kvm_vcpu *vcpu)
 	}
 }
 
+/**
+ * kvm_pmu_handle_guest_irq() - Record IRQs in guest counters
+ * @pmovsr: Overflow flags reported by driver
+ *
+ * Clear hardware overflow flags for guest-reserved counters and accumulate
+ * them into pmovs_pending so vCPU context drains them into PMOVSSET_EL0
+ * without modifying vcpu->arch.ctxt.sys_regs from interrupt/NMI context.
+ */
+void kvm_pmu_handle_guest_irq(u64 pmovsr)
+{
+	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
+	u64 govf;
+
+	if (!vcpu || !vcpu->arch.pmu.loaded_on_cpu)
+		return;
+
+	govf = pmovsr & kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	if (!govf)
+		return;
+
+	write_pmovsclr(govf);
+	isb();
+	atomic64_or(govf, &vcpu->arch.pmu.pmovs_pending);
+}
+
 /**
  * kvm_pmu_host_start() - Publish host PMU enablement and enable host counters
  *
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index ff86dcf48c1cc..0550ccdd5081d 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -777,18 +777,9 @@ static void armv8pmu_disable_event_irq(struct perf_event *event)
 	armv8pmu_disable_intens(BIT(event->hw.idx));
 }
 
-static u64 armv8pmu_getreset_flags(void)
+static u64 armv8pmu_getovf_flags(void)
 {
-	u64 value;
-
-	/* Read */
-	value = read_pmovsclr();
-
-	/* Write to clear flags */
-	value &= ARMV8_PMU_CNT_MASK_ALL;
-	write_pmovsclr(value);
-
-	return value;
+	return read_pmovsclr() & ARMV8_PMU_CNT_MASK_ALL;
 }
 
 static void update_pmuserenr(u64 val)
@@ -913,9 +904,9 @@ static irqreturn_t armv8pmu_handle_irq(struct arm_pmu *cpu_pmu)
 	int idx;
 
 	/*
-	 * Get and reset the IRQ flags
+	 * Get the IRQ flags
 	 */
-	pmovsr = armv8pmu_getreset_flags();
+	pmovsr = armv8pmu_getovf_flags();
 
 	/*
 	 * Did an overflow occur?
@@ -923,6 +914,18 @@ static irqreturn_t armv8pmu_handle_irq(struct arm_pmu *cpu_pmu)
 	if (!armv8pmu_has_overflowed(pmovsr))
 		return IRQ_NONE;
 
+	kvm_pmu_handle_guest_irq(pmovsr);
+
+	pmovsr &= ~kvm_pmu_guest_counter_mask();
+	if (!pmovsr)
+		return IRQ_HANDLED;
+
+	write_pmovsclr(pmovsr);
+	isb();
+
+	if (bitmap_empty(cpuc->used_mask, ARMPMU_MAX_HWEVENTS))
+		return IRQ_HANDLED;
+
 	/*
 	 * Handle the counter(s) overflow(s)
 	 */
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 146828a9d3c6f..67c6452bb6953 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -110,6 +110,7 @@ void kvm_pmu_reload_part(struct kvm_vcpu *vcpu);
 u64 kvm_pmu_guest_counter_mask(void);
 void kvm_pmu_load(struct kvm_vcpu *vcpu);
 void kvm_pmu_put(struct kvm_vcpu *vcpu);
+void kvm_pmu_handle_guest_irq(u64 pmovsr);
 bool kvm_pmu_host_start(void);
 bool kvm_pmu_host_stop(void);
 
@@ -293,6 +294,7 @@ static inline u64 kvm_pmu_guest_counter_mask(void)
 	return 0;
 }
 
+static inline void kvm_pmu_handle_guest_irq(u64 pmovsr) {}
 static inline bool kvm_pmu_host_start(void) { return false; }
 static inline bool kvm_pmu_host_stop(void) { return false; }
 
-- 
2.56.1.987.g2ec0ab4260-goog

