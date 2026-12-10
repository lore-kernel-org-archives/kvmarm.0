Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912033;
	b=qm2vzToy18AZgoFnu+ezAa+juc93UMZ+N/iKU9gJW6BkwdBCyEmYY2xu2MYQcjGeJR1X
	 k+Jzv4bEYWC1pbU0D3oZH5BIh9SplaHwrI8fT/F8efZiUDb1/oBdeKQxSCkECge12mnar
	 6IsPCbwBH+qsbNZxSfH8kIyf0NzOt+znw6XfHDo0skMdO7+I8ZpHGhXYffjRUygxuF//p
	 GsnzOsbvQQ8w3juIRyigf21MY1npoRuDh04LgDBNF02S2iWeZOlBFlECl564LLK+Zg/5X
	 RpImgqYob/mevdcm33wQROXPgC+Ju5Q6runazyj5bDh1QGM5BWBxbQq4/KTwA0ZDeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yxfpdr9Wx8dXekuKkwFy065ThOwHcT6DRG8piApTGeM=;
	b=rsnwlQ5vESn0z7+iqJ8VKPrUVUFj+5QB1UzkJyWB1RzdQ5AebL9YpN7xQyTtxx8LouH0
	 cEqh08RKMfs+G4FR/7ht4YHT+PkCLE7WFs9PvQKpJteOtP0AzU+ApS4fvjTVDBY5VfA8Q
	 Qh01Ard+IKTknCDcclljiV+t+N1ywb+NYaViBYMT28E1ex0q0V/swNCGe1tT9yI8KDh41
	 QqPc62yv6hJ8hc4H2DTFyjU2wclYTL0xNbPDSiOet88Rkc5z6rxlHNPjoozgBhpHLzWkJ
	 s/a0VmGmuoKzyLlj9jNOfZBkFeBU+FVjt00cMud00P16nNbVVZDbWOcUBs1C4PYWtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzjPO3zM;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90099606A32E
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90099606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzjPO3zM
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso6487925e9.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 06:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912031; x=1797516831; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxfpdr9Wx8dXekuKkwFy065ThOwHcT6DRG8piApTGeM=;
        b=UzjPO3zMEIlmE0lXIwScOcvCEYOVJwQViIiMv0Hv7gc4gRo3bU643zeoZV0IELH+ig
         HmDmWTujKTbbTk1YffgsiNl3BswBuV6VIH4ZcroSKzXUVNmZN3+wcfJIAfUVL12/ueYs
         M2XzeweIeQ3Z8s9EPLWkY1nNTeljxDSja/cHmxxFaLOMFeQjXxNYL7CCMO8GnYR6tAGt
         /SUD7DnwMJM1I3RzR+6gx31e8jjMsj3HINCu3Zrk18QLmCV7mz+jWX1yGcroAc9vqbAb
         FZ/ZCJ+18EBV7EPPZS9HXN85NbMALrETlNZ8T3zctGOIhCxZpzp+LL5IMvilbTQwNLUG
         ROJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912031; x=1797516831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxfpdr9Wx8dXekuKkwFy065ThOwHcT6DRG8piApTGeM=;
        b=DTJA/bYYZ9ksOxs0sCVEpWxg0BIKUTcSNkcCkOPX7WAySieXPuGrv5abs7fRU/yw1q
         U/XGqp3naqw68KyOyzielOuy1M/W5EEr30OwS7hBbqGz6FDvxRlJY9ddMd1r4wHZ6cN0
         qep1kX5FS13dX7Jxfv1/C2+1OiC4taDV193vBvXXHEZMEvAostJvYarxsHrs7PSIUUHG
         bLZ4ELGayUeTMX0/zI6g1/21OohChC+B8AH8PmOu+NisET40CFViOYgTGfocdxVHlyhZ
         +SG2qM/6Yw19pdt8QO4a63E/+26Gtn2Nva3y4G7KRZEwMH/NiaI56PE74IrTddf4wHot
         ofXw==
X-Forwarded-Encrypted: i=1; AL+hErFcswJuqpNBzrJsX780iM0iuDGFbuTrR4FELc0/T7a2BIIqnQ8hblFVcm18HTzDRInWRQ8mE7w=@lists.linux.dev
X-Gm-Message-State: APuU4Z93l/IzBvAQ+pNJ+IHsq4sR3pGjkayaYwX85Sk629QNSAzPc4Li
	OYGALUiK4j2ImIg9mxC2C+QRvQ2TCg5fBdQrCmKQW1hf+RzQ7fSQGLjf
X-Gm-Gg: AZFdTZd1eJRC04D4WrQrCdot8ygC4vURaYD0TnuvQToNLwYMVdk3Aahd05CFTlSoYxW
	wySr6Rj+3E1HHKCFKtwchC5fOzpKbcnBlbpZBr7ee70GLOviBaHyhn4TSjQVI5T6avJSS1itNgO
	RSaDOzcXimKHkI0aQEtOFxW4QgXUqnBiL4L1uNTWMfNlFGZJgwEmeY0IOCnQwNL4BWyFu/UI57O
	HDN7jOfM6IMB0tOfFFXSL5t4ub0IVII7m6KRWTuPO+w+HdaknwrZyt2/zGdzNQ89X4HWDiv/4/N
	E2gcNPRHKOSvdrcby0OTu4CZh4NF9U4wbbP8YNThOqBwBjC+fSse/35TxS3483UqI2WGrQxpuVH
	8E6h2YS1ftXL6vkiTW3zUo1O+pGHI1OwhoQHTmtMULf3BlGn2oNW3VBVt82uTFWrtvf+K8aLDuN
	fE48k2gUY8O2Z1jNpmLbhRK7Oa6f8zJVM2cOPol7Qs7+PMmW5F3WWWBnFyeUjZoDZ6oc6z8rCpC
	ze9IVBJDgrGTKp2ZwIgCHnUn+nX5VU/BPlR4EKkG6UdmHfOwiEkoSDfX7t2mBa53ugdcMizW81c
	6nKnwssC6Z/i1hPL314FZCCo+Kc3SvG4fRJyV1I68xkdodbDpfo16r442T5B/y2maJvMOpHqIPg
	IFAFttAZ5LnQvjqQ4N98hNrrCSRdi
X-Received: by 2002:a05:600c:a316:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bc0ed34c5dmr89892735e9.16.1796912030687;
        Thu, 10 Dec 2026 06:13:50 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:13:49 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 2/5] KVM: arm64: timer: Work around AmpereOne AC04_CPU_14
Date: Thu, 10 Dec 2026 19:13:25 +0500
Message-ID: <34da1cfaa87a26731de166c04156d98ddce66ca5.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

On AmpereOne AC04 and AC04_1 r0p0 (MIDR 0xc00fac40) the timer
condition is inverted when the compare value is 2^63 or more counts
away from the counter. A guest that writes CNTV_CVAL_EL0 = UINT64_MAX
and enables the timer gets an interrupt that never goes away. The
guest writes the HW registers directly, so sanitising the state when
a timer is restored cannot fix that.

Add the CONFIG option, the CPU capability and the MIDR match. On
affected systems with FEAT_ECV, trap CNT{P,V}_{CTL,CVAL,TVAL}_EL0 in
all contexts, keep the guest's CVAL in the vcpu, and program the HW
with timer_hw_cval(): the guest's CVAL if it is at most 2^63 - 1
counts ahead of the counter the HW compares it with, else that counter
plus 2^63 - 1, and the counter itself for an expired timer. KVM never
reads the HW CVAL back, so it only has to give the same timer state.
ISTATUS is worked out from the guest's CVAL and counter, and
CNTPOFF_EL2 is not used: CNTHCTL_EL2.ECV is kept clear and
CNTPOFF_EL2 at 0. The AArch32 CNTV registers and the CNTV traps of
protected VMs are handled like the CNTP ones.

The value is derived again whenever the vcpu is loaded and on every
trapped access, so it stays right for the next 2^63 - 1 counts
whatever the counter, unless the counter wraps within that span. A
vcpu that waits with such a deadline relies on the previous patch.

Without FEAT_ECV the workaround cannot be applied: a warning is
printed and guest timers remain affected.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 21 +++++++++
 arch/arm64/include/asm/sysreg.h             |  3 ++
 arch/arm64/kernel/cpu_errata.c              | 15 +++++++
 arch/arm64/kvm/arch_timer.c                 | 49 ++++++++++++++++++---
 arch/arm64/kvm/hyp/nvhe/sys_regs.c          |  3 ++
 arch/arm64/kvm/hyp/nvhe/timer-sr.c          |  4 ++
 arch/arm64/kvm/hyp/vhe/switch.c             | 11 +++++
 arch/arm64/kvm/sys_regs.c                   |  6 +++
 arch/arm64/tools/cpucaps                    |  1 +
 include/kvm/arm_arch_timer.h                | 37 +++++++++++++++-
 11 files changed, 144 insertions(+), 8 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46c664b..e4074f51f63d 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -62,6 +62,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne AC04  | AC04_CPU_10     | AMPERE_ERRATUM_AC03_CPU_38  |
 +----------------+-----------------+-----------------+-----------------------------+
+| Ampere         | AmpereOne AC04  | AC04_CPU_14     | AMPERE_ERRATUM_AC04_CPU_14  |
++----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne AC04  | AC04_CPU_23     | AMPERE_ERRATUM_AC04_CPU_23  |
 +----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne AC04  | AC04_CPU_29     | N/A                         |
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..7c1a4430d07a 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -441,6 +441,27 @@ config AMPERE_ERRATUM_AC03_CPU_38
 
 	  If unsure, say Y.
 
+config AMPERE_ERRATUM_AC04_CPU_14
+	bool "AmpereOne: AC04_CPU_14: Incorrect timer condition for far away compare values"
+	default y
+	help
+	  This option adds a workaround for Ampere erratum AC04_CPU_14 on
+	  AmpereOne AC04 and AC04_1 r0p0.
+
+	  The generic timer can invert its condition when the compare value
+	  is 2^63 or more counts away from the counter, so that a guest
+	  that programs CNTV_CVAL_EL0 to UINT64_MAX and enables the timer
+	  gets an interrupt that never goes away.
+
+	  The workaround makes KVM trap the guest accesses to the timer
+	  registers, keep the guest's compare value in the vcpu, and give
+	  the hardware a value derived from it. It needs FEAT_ECV to trap
+	  the virtual timer registers, and is not applied (with a warning)
+	  on systems that lack it. Accesses to the timer registers are
+	  slower in a guest with the workaround.
+
+	  If unsure, say Y.
+
 config AMPERE_ERRATUM_AC04_CPU_23
         bool "AmpereOne: AC04_CPU_23:  Failure to synchronize writes to HCR_EL2 may corrupt address translations."
 	default y
diff --git a/arch/arm64/include/asm/sysreg.h b/arch/arm64/include/asm/sysreg.h
index 7cba1216efd2..9fa96597f9f4 100644
--- a/arch/arm64/include/asm/sysreg.h
+++ b/arch/arm64/include/asm/sysreg.h
@@ -473,9 +473,12 @@
 
 #define SYS_AARCH32_CNTP_TVAL		sys_reg(0, 0, 14, 2, 0)
 #define SYS_AARCH32_CNTP_CTL		sys_reg(0, 0, 14, 2, 1)
+#define SYS_AARCH32_CNTV_TVAL		sys_reg(0, 0, 14, 3, 0)
+#define SYS_AARCH32_CNTV_CTL		sys_reg(0, 0, 14, 3, 1)
 #define SYS_AARCH32_CNTPCT		sys_reg(0, 0, 0, 14, 0)
 #define SYS_AARCH32_CNTVCT		sys_reg(0, 1, 0, 14, 0)
 #define SYS_AARCH32_CNTP_CVAL		sys_reg(0, 2, 0, 14, 0)
+#define SYS_AARCH32_CNTV_CVAL		sys_reg(0, 3, 0, 14, 0)
 #define SYS_AARCH32_CNTPCTSS		sys_reg(0, 8, 0, 14, 0)
 #define SYS_AARCH32_CNTVCTSS		sys_reg(0, 9, 0, 14, 0)
 
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7cbec..b05550e17daf 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -716,6 +716,14 @@ static const struct midr_range erratum_ac03_cpu_38_list[] = {
 };
 #endif
 
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+static const struct midr_range erratum_ac04_cpu_14_list[] = {
+	/* AmpereOne AC04 A0 and AC04_1 A0 */
+	MIDR_REV(MIDR_AMPERE1A, 0, 0),
+	{},
+};
+#endif
+
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 static const struct midr_range erratum_ac04_cpu_23_list[] = {
 	MIDR_ALL_VERSIONS(MIDR_AMPERE1A),
@@ -1086,6 +1094,13 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		ERRATA_MIDR_RANGE_LIST(erratum_ac03_cpu_38_list),
 	},
 #endif
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+	{
+		.desc = "AmpereOne erratum AC04_CPU_14",
+		.capability = ARM64_WORKAROUND_AMPERE_AC04_CPU_14,
+		ERRATA_MIDR_RANGE_LIST(erratum_ac04_cpu_14_list),
+	},
+#endif
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 	{
 		.desc = "AmpereOne erratum AC04_CPU_23",
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index da5546fb71f7..385da9149d75 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -552,7 +552,9 @@ static void timer_save_state(struct arch_timer_context *ctx)
 	case TIMER_VTIMER:
 	case TIMER_HVTIMER:
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTV_CTL));
-		if (!has_broken_cntvoff() || !timer_get_offset(ctx))
+		/* With AC04_CPU_14 the HW CVAL is a translation: keep ours */
+		if (!kvm_timer_cval_quirk() &&
+		    (!has_broken_cntvoff() || !timer_get_offset(ctx)))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTV_CVAL));
 
 		/* Disable the timer */
@@ -581,9 +583,10 @@ static void timer_save_state(struct arch_timer_context *ctx)
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTP_CTL));
 		/*
 		 * With an offset, memory already holds the guest's CVAL (the
-		 * trap handler or __deactivate_traps() wrote it).
+		 * trap handler or __deactivate_traps() wrote it). So it does with
+		 * AC04_CPU_14, where the HW CVAL is a translation.
 		 */
-		if (!timer_get_offset(ctx))
+		if (!kvm_timer_cval_quirk() && !timer_get_offset(ctx))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTP_CVAL));
 
 		/* Disable the timer */
@@ -668,6 +671,9 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		} else {
 			set_cntvoff(offset);
 		}
+		/* The HW applies the offset: it compares with the guest's counter */
+		if (kvm_timer_cval_quirk())
+			cval = timer_hw_cval(cval, kvm_phys_timer_read() - offset);
 		write_sysreg_el0(cval, SYS_CNTV_CVAL);
 		isb();
 		write_sysreg_el0(timer_get_ctl(ctx), SYS_CNTV_CTL);
@@ -679,6 +685,9 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		set_cntpoff(offset);
 		if (offset)
 			cval = timer_apply_offset(cval, offset, kvm_phys_timer_read());
+		/* Without CNTPOFF_EL2 the HW compares with the raw counter */
+		if (kvm_timer_cval_quirk())
+			cval = timer_hw_cval(cval, kvm_phys_timer_read());
 		write_sysreg_el0(cval, SYS_CNTP_CVAL);
 		isb();
 		write_sysreg_el0(timer_get_ctl(ctx), SYS_CNTP_CTL);
@@ -837,6 +846,12 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, struct timer_map *map)
 			tvt = tpt = true;
 	}
 
+	/* AC04_CPU_14: trap the timer registers, whatever the context */
+	if (kvm_timer_cval_quirk()) {
+		tvt = true;
+		tpt = true;
+	}
+
 	/*
 	 * We have two possibility to deal with a physical offset:
 	 *
@@ -1183,7 +1198,7 @@ static u64 read_timer_ctl(struct arch_timer_context *timer)
 	 * UNKNOWN when ENABLE bit is 0, so we chose to set ISTATUS bit
 	 * regardless of ENABLE bit for our implementation convenience.
 	 */
-	u32 ctl = timer_get_ctl(timer);
+	u32 ctl = timer_get_ctl(timer) & ~ARCH_TIMER_CTRL_IT_STAT;
 
 	if (!kvm_timer_compute_delta(timer))
 		ctl |= ARCH_TIMER_CTRL_IT_STAT;
@@ -1460,6 +1475,14 @@ static void kvm_timer_handle_errata(void)
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("Broken CNTVOFF_EL2, trapping virtual timer\n");
 	}
+
+	if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+	    cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
+		if (kvm_timer_cval_quirk())
+			kvm_info("AmpereOne AC04_CPU_14, translating the guest timer CVAL\n");
+		else
+			pr_warn("kvm: AmpereOne AC04_CPU_14: FEAT_ECV missing, workaround not applied, guest timers remain affected\n");
+	}
 }
 
 int __init kvm_timer_hyp_init(bool has_gic)
@@ -1663,11 +1686,23 @@ int kvm_timer_enable(struct kvm_vcpu *vcpu)
 	return 0;
 }
 
-/* If we have CNTPOFF, permanently set ECV to enable it */
+/*
+ * If we have CNTPOFF, permanently set ECV to enable it. Not with AC04_CPU_14,
+ * where it is not used: nothing else sets CNTPOFF_EL2, so keep ECV clear and
+ * the offset at 0, and it cannot apply to a guest.
+ */
 void kvm_timer_init_vhe(void)
 {
-	if (cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF))
-		sysreg_clear_set(cnthctl_el2, 0, CNTHCTL_ECV);
+	if (!cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF))
+		return;
+
+	if (kvm_timer_cval_quirk()) {
+		sysreg_clear_set(cnthctl_el2, CNTHCTL_ECV, 0);
+		write_sysreg_s(0, SYS_CNTPOFF_EL2);
+		return;
+	}
+
+	sysreg_clear_set(cnthctl_el2, 0, CNTHCTL_ECV);
 }
 
 int kvm_arm_timer_set_attr(struct kvm_vcpu *vcpu, struct kvm_device_attr *attr)
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5651b0..40fbb511b158 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -524,6 +524,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_TVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_CTL_EL0),
+	HOST_HANDLED(SYS_CNTV_CVAL_EL0),
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/arch/arm64/kvm/hyp/nvhe/timer-sr.c b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
index 993065716913..41590b710185 100644
--- a/arch/arm64/kvm/hyp/nvhe/timer-sr.c
+++ b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
@@ -66,5 +66,9 @@ void __timer_enable_traps(struct kvm_vcpu *vcpu)
 	if (has_broken_cntvoff() && timer_get_offset(vcpu_vtimer(vcpu)))
 		set |= CNTHCTL_EL1TVT | CNTHCTL_EL1TVCT;
 
+	/* AC04_CPU_14: trap the virtual timer registers (the physical ones are) */
+	if (kvm_timer_cval_quirk())
+		set |= CNTHCTL_EL1TVT;
+
 	sysreg_clear_set(cnthctl_el2, clr, set);
 }
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 5f7a46c4f516..d54146c7b190 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -289,6 +289,17 @@ static bool kvm_hyp_handle_timer(struct kvm_vcpu *vcpu, u64 *exit_code)
 	if ((esr & ESR_ELx_SYS64_ISS_DIR_MASK) != ESR_ELx_SYS64_ISS_DIR_READ)
 		return false;
 
+	/* With AC04_CPU_14 the HW CVAL and status are not the guest's: slow path */
+	if (kvm_timer_cval_quirk() && vcpu_el2_e2h_is_set(vcpu)) {
+		switch (esr_sys64_to_sysreg(esr)) {
+		case SYS_CNTP_CTL_EL0:
+		case SYS_CNTV_CTL_EL0:
+		case SYS_CNTP_CVAL_EL0:
+		case SYS_CNTV_CVAL_EL0:
+			return false;
+		}
+	}
+
 	switch (esr_sys64_to_sysreg(esr)) {
 	case SYS_CNTP_CTL_EL02:
 		val = compute_emulated_cntx_ctl_el0(vcpu, CNTP_CTL_EL0);
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..8845f5b6272f 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1640,6 +1640,7 @@ static bool access_arch_timer(struct kvm_vcpu *vcpu,
 		treg = TIMER_REG_TVAL;
 		break;
 
+	case SYS_AARCH32_CNTV_TVAL:
 	case SYS_CNTV_TVAL_EL02:
 		tmr = TIMER_VTIMER;
 		treg = TIMER_REG_TVAL;
@@ -1677,6 +1678,7 @@ static bool access_arch_timer(struct kvm_vcpu *vcpu,
 		treg = TIMER_REG_CTL;
 		break;
 
+	case SYS_AARCH32_CNTV_CTL:
 	case SYS_CNTV_CTL_EL02:
 		tmr = TIMER_VTIMER;
 		treg = TIMER_REG_CTL;
@@ -1714,6 +1716,7 @@ static bool access_arch_timer(struct kvm_vcpu *vcpu,
 		treg = TIMER_REG_CVAL;
 		break;
 
+	case SYS_AARCH32_CNTV_CVAL:
 	case SYS_CNTV_CVAL_EL02:
 		tmr = TIMER_VTIMER;
 		treg = TIMER_REG_CVAL;
@@ -4772,6 +4775,8 @@ static const struct sys_reg_desc cp15_regs[] = {
 	/* Arch Tmers */
 	{ SYS_DESC(SYS_AARCH32_CNTP_TVAL), access_arch_timer },
 	{ SYS_DESC(SYS_AARCH32_CNTP_CTL), access_arch_timer },
+	{ SYS_DESC(SYS_AARCH32_CNTV_TVAL), access_arch_timer },
+	{ SYS_DESC(SYS_AARCH32_CNTV_CTL), access_arch_timer },
 
 	/* PMEVCNTRn */
 	PMU_PMEVCNTR(0),
@@ -4859,6 +4864,7 @@ static const struct sys_reg_desc cp15_64_regs[] = {
 	{ SYS_DESC(SYS_AARCH32_CNTVCT),	      access_arch_timer },
 	{ Op1( 2), CRn( 0), CRm(12), Op2( 0), access_gic_sgi }, /* ICC_SGI0R */
 	{ SYS_DESC(SYS_AARCH32_CNTP_CVAL),    access_arch_timer },
+	{ SYS_DESC(SYS_AARCH32_CNTV_CVAL),    access_arch_timer },
 	{ SYS_DESC(SYS_AARCH32_CNTPCTSS),     access_arch_timer },
 	{ SYS_DESC(SYS_AARCH32_CNTVCTSS),     access_arch_timer },
 };
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..2645bb44aeed 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -111,6 +111,7 @@ WORKAROUND_2658417
 WORKAROUND_4193714
 WORKAROUND_4311569
 WORKAROUND_AMPERE_AC03_CPU_38
+WORKAROUND_AMPERE_AC04_CPU_14
 WORKAROUND_AMPERE_AC04_CPU_23
 WORKAROUND_TRBE_OVERWRITE_FILL_MODE
 WORKAROUND_TSB_FLUSH_FAILURE
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 80f96ea59f1a..c688781c6c58 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -157,9 +157,44 @@ static inline bool has_broken_cntvoff(void)
 	return static_branch_unlikely(&broken_cntvoff_key);
 }
 
+/*
+ * AmpereOne AC04_CPU_14: the HW inverts the timer condition when CVAL is 2^63
+ * or more counts away from the counter. The guest timer registers trap (the
+ * virtual ones need FEAT_ECV), the vcpu holds the guest's CVAL, and the HW
+ * gets a value derived from it: see timer_hw_cval().
+ */
+static inline bool kvm_timer_cval_quirk(void)
+{
+	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14) &&
+		   cpus_have_final_cap(ARM64_HAS_ECV);
+}
+
+/*
+ * Not with AC04_CPU_14: CNTPOFF_EL2 needs the HW CVAL to be the guest's, so
+ * the physical timer takes the path of HW that doesn't have it.
+ */
 static inline bool has_cntpoff(void)
 {
-	return (has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF));
+	return (has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF) &&
+		!kvm_timer_cval_quirk());
+}
+
+/*
+ * CVAL to program for a guest CVAL, where 'now' is the counter that the HW
+ * compares it with. The HW inverts its condition when CVAL differs from the
+ * counter by 2^63 or more counts. Use the guest's CVAL for a future deadline
+ * closer than that, the farthest safe value for a later deadline, and the
+ * counter itself for an expired timer. KVM never reads the HW CVAL back.
+ * The translated value remains valid for 2^63 - 1 counts unless the counter
+ * wraps; KVM derives it again on a timer restore or trapped access.
+ */
+static inline u64 timer_hw_cval(u64 cval, u64 now)
+{
+	if (cval <= now)
+		return now;
+
+	return cval - now < BIT_ULL(63) ? cval : now + BIT_ULL(63) - 1;
 }
 
 #ifdef __KVM_NVHE_HYPERVISOR__
-- 
2.43.0

