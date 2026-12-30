Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622053;
	b=O4hlWraumGaxWAfh2gKBF39zkN34s0/C7wsXt0WosR4IuP+wHsKdAv7SwCftRozUNIK2
	 Lq7xgfgiu7P+AJqcaVqGjT+JcJlpSPC4XTRUN41udLeR5jt4XeCr4jxoaAo/oWis5OVUJ
	 w8pkgmMVPVeEZSU68k3++zxxmR4LwZyuQD+lY0Pv95OpaG7eR9Jx8PXdBReDwL8c9vD0p
	 NoPn2ucpbWX0Pm94DDIxByyCOu7Lpn8wAQ2UMEIi/cFOYdKVsmokSGIbsgiPU1QOWemWc
	 l/70HXfKXQ+AXwPI1lqbgby58H+IwWyZXMvLZhqpJu3TRpseRdM5m1CWfKmFXHJpekQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s37CBk3rYvW5bwOu4HZZkvVXPbf/YGwaYA6NC7gVGzA=;
	b=OWapHmiZwZ0wZ2JinliFvBe7WYvl7YKyX+tr0twH4v2fJWVrZH7o/IGNQoUoNlhGymAJ
	 Z1eO0qcWPJ98DoMR2nZrKiTMP4Zs/xkA+y0iCZPK7gIjIUFwy2s40V+L+7eIpr0Q3DI19
	 lckhiwXCuGMRxd7O4hS8r4kPee81hmSAezUkDcPyz4nnfjJueCxCV4olidEbLkBq3JUvZ
	 pq8eye4re7kYWudnkO+9K+p3blk356idw5L5EnXrwm1m6T/n47avLxq5ngS1zhPuKRrhR
	 MSRa1oeQZ0skizYE+gjxcZl5Rznmri8ikwhuQidTF9hyAJiUmWD5TzCSRAHbYxU/L3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvn6D4o7;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C599606A684
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C599606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvn6D4o7
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso45625205e9.3
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 01:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622051; x=1799226851; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s37CBk3rYvW5bwOu4HZZkvVXPbf/YGwaYA6NC7gVGzA=;
        b=xvn6D4o7XckanPshT5UC2dh+BoTFzyPORbhDBhOk6b/OmYU4xhqa2MoMKH7BxEBWtB
         QgU66jkEaZ7ZX25AW4WcCR36oArWu8VGlWPWZxhcCb5Lo3gWNwcQgkMcqV9/g+dY83vD
         MCnl+yBkWJmjp0ETrmXR0NhY5i3egdacZRH7LwN6w70FhDFkWcsriIvpCRt6PFaq3Gqr
         547kumNoDPyfy9vQwSp/SBGggbawPskorFUN3V9RxM21HE55Y7zorQ9XMC/VhruttKi/
         cYIFFxJblU1AI1xPfCmZXUhzCGoJg2mthFoSmQ46Ig/28Kn+y2qEIkkQzBg7OJTk12Ad
         8ewQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622051; x=1799226851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s37CBk3rYvW5bwOu4HZZkvVXPbf/YGwaYA6NC7gVGzA=;
        b=rW3xGdGD7aTwptywa1DA4DNTPRkE3fQ90kcNnhP8XR29zZ5FOeHeX1ceUDGy/CX9xg
         CVHFg1OyUoL3yc4f9CVr3HlJAKl6p5rpKgn0DWDz82KIFTr07Y+nVV+24Rb4ejxDW4/2
         qpWiQ9Y0DgHOGc3SNgguq0geri8AduyQ/U4pU3V/d9LPCHJG/+YOLrz5YgQoGm6OKWx3
         V25RSBWtwtZWnFMx40Lieqd98Epe5PAG0+gjKOlgZjznWjBONqmz9zXJecILuHbNX3tu
         A9V54Qwo16SafXO6ERwup4hGz95iX711DZ8wcGPjKzVN+yS35Bj7rAoN8SXk7K+JjY5S
         2evg==
X-Forwarded-Encrypted: i=1; AL+hErHFs3jG4zC2G1MBpxjMDtL4Khod/gJ/pqm8m6ZJHuNRQq6OPOYgccCcFFrHYjiQjd6duu9Id44=@lists.linux.dev
X-Gm-Message-State: AB4q+uG0fYWJ7O0EWEbdx7bVa0tvotJ9aI39NapAvC+wS3zqG7hAj3NF
	3LdzuIg6682RLCKTreIB4nOQjWKFN3LyTXi8xaVOGokqkBOwoeUGuJeY
X-Gm-Gg: AZFdTZcVrOYF7rUKZ4eomQc0pV/dn4MJ9o/P7OX/ewzVEzQe9Z5cdYWXvrqB84X2kRa
	SQgkmTel+t7udQ9mOvm88CuQFA08YQQG5bC+TLOBw3Y0CSlCsqF0DbQuQD3n/1+TB+5wyeRxkvT
	BtScNW4inYMaHaFTUUQF2+PPVduOBlLHlA525+vQ82ikUeQF2XNwGJB0pZJKo1Uwpj7eGP7607F
	lexWAp576ZIdJYIto4k9pLyXhm+II2oRZXH+zeG1YwBLmlVpQ4i2Jo1wxFMLxkLYvylngEK1Mho
	2bAA9D7KdwDosd2BnnRE/Sir1mYa6KXN+N6633ZbDhPB0+nXrv8Sg606ehbUQWys05Es5TODGIg
	By5qQZDVicoznfwl8hRsypEYaJz5fP/67eEYSdVmjFZ/nAzCRHcnyFx+o8PHVnVjq6IlrBNbJb/
	RfE3KAE3EphV/ybSduvGMPcD/ATJyJgYtcUOd6wmGtMTe/GuYe8D9pLCR/9zfVbVRp77W+52Okm
	bBh/jj/XgYtmPtsJN+/k5UeMXDuD2JgOksvux5mbG1lFGAffyG1wK/N1sLQufLltUN89ADMjsLx
	i/Dnm3ltvxoD2B+b97iI+ZqfEjdFOdMS94axnVilivIgMPnVW3rrWULcGNVRz35s2uKpFu76JLE
	hjE8TzVlm9VDyZw==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr411999345e9.27.1798622050500;
        Wed, 30 Dec 2026 01:14:10 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:09 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Wed, 30 Dec 2026 14:13:45 +0500
Message-ID: <20261230091347.346701-3-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

AmpereOne AC04 and AC04_1 r0p0 can invert the timer condition when the
compare value differs from the counter by 2^63 counts or more. An
enabled timer with an all-ones compare value can therefore assert its
interrupt instead of remaining pending.

Reuse the emulation that KVM has for a broken CNTVOFF_EL2 and a missing
CNTPOFF_EL2, and force it on these CPUs, also with a zero offset: the
timer registers trap, the vCPU keeps the guest's CVAL, and the hardware
gets a value derived from it by timer_apply_offset(). As for a broken
CNTVOFF_EL2, WFxT is hidden from the guests.

The new part is the distance limit in timer_apply_offset(). The hardware
compares CVAL with the counter correctly only when they are less than
2^63 counts apart, so it is given:

 - the current counter if the deadline has passed, which is met at once
   and stays met for 2^63 counts;
 - the deadline if it is less than 2^63 counts ahead;
 - the counter plus 2^63 - 1 if it is further, which is not met in the
   meantime. The value is derived again each time the timer is loaded
   or accessed, so the deadline is never close to being reached.

Counter wrap is not covered: if the guest counter wraps while a derived
value is loaded, the timer may be seen as met until the next trapped
access.

A guest hypervisor leaves the workaround to L0, as for a broken
CNTVOFF_EL2: only match CPUs with FEAT_VHE and FEAT_E2H0, which KVM does
not expose together to a guest hypervisor. This is a CPU capability as
has_cntpoff() needs it before kvm_timer_hyp_init(). Protected KVM is
handled in the next patch.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 20 +++++++
 arch/arm64/kernel/cpu_errata.c              | 34 ++++++++++++
 arch/arm64/kvm/arch_timer.c                 | 37 ++++++++++---
 arch/arm64/kvm/hyp/nvhe/timer-sr.c          |  7 ++-
 arch/arm64/kvm/hyp/vhe/switch.c             |  8 ++-
 arch/arm64/tools/cpucaps                    |  1 +
 include/kvm/arm_arch_timer.h                | 59 +++++++++++++++++++--
 8 files changed, 153 insertions(+), 15 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46..e4074f5 100644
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
index dc4292f..61184bf 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -440,6 +440,26 @@ config AMPERE_ERRATUM_AC03_CPU_38
 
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
+	  the hardware a value derived from it, as it does for a broken
+	  CNTVOFF_EL2. Accesses to the timer registers are slower in a
+	  guest with the workaround.
+
+	  If unsure, say Y.
+
 config AMPERE_ERRATUM_AC04_CPU_23
         bool "AmpereOne: AC04_CPU_23:  Failure to synchronize writes to HCR_EL2 may corrupt address translations."
 	default y
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d..d66079e 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -716,6 +716,31 @@ static const struct midr_range erratum_ac03_cpu_38_list[] = {
 };
 #endif
 
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+static const struct midr_range erratum_ac04_cpu_14_list[] = {
+	/* AmpereOne AC04 A0 and AC04_1 A0 */
+	MIDR_REV(MIDR_AMPERE1A, 0, 0),
+	{},
+};
+
+static bool
+has_ampere_ac04_cpu_14(const struct arm64_cpu_capabilities *entry, int scope)
+{
+	u64 mmfr1 = read_sysreg_s(SYS_ID_AA64MMFR1_EL1);
+	u64 mmfr4 = read_sysreg_s(SYS_ID_AA64MMFR4_EL1);
+
+	/*
+	 * As for the broken CNTVOFF_EL2 erratum, leave the erratum to L0 in a
+	 * guest hypervisor rather than trapping at every level. The affected
+	 * CPUs implement FEAT_VHE and FEAT_E2H0, which KVM never exposes
+	 * together to a guest hypervisor.
+	 */
+	return is_affected_midr_range_list(entry, scope) &&
+	       SYS_FIELD_GET(ID_AA64MMFR1_EL1, VH, mmfr1) &&
+	       !SYS_FIELD_GET(ID_AA64MMFR4_EL1, E2H0, mmfr4);
+}
+#endif
+
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 static const struct midr_range erratum_ac04_cpu_23_list[] = {
 	MIDR_ALL_VERSIONS(MIDR_AMPERE1A),
@@ -1086,6 +1111,15 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		ERRATA_MIDR_RANGE_LIST(erratum_ac03_cpu_38_list),
 	},
 #endif
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+	{
+		.desc = "AmpereOne erratum AC04_CPU_14",
+		.capability = ARM64_WORKAROUND_AMPERE_AC04_CPU_14,
+		.type = ARM64_CPUCAP_LOCAL_CPU_ERRATUM,
+		.matches = has_ampere_ac04_cpu_14,
+		.midr_range_list = erratum_ac04_cpu_14_list,
+	},
+#endif
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 	{
 		.desc = "AmpereOne erratum AC04_CPU_23",
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index f18c0f1..67afbcc 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -546,7 +546,7 @@ static void timer_save_state(struct arch_timer_context *ctx)
 	case TIMER_VTIMER:
 	case TIMER_HVTIMER:
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTV_CTL));
-		if (!has_broken_cntvoff() || !timer_get_offset(ctx))
+		if (!vtimer_cval_translated(timer_get_offset(ctx)))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTV_CVAL));
 
 		/* Disable the timer */
@@ -575,9 +575,10 @@ static void timer_save_state(struct arch_timer_context *ctx)
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTP_CTL));
 		/*
 		 * With an offset, memory already holds the guest's CVAL (the
-		 * trap handler or __deactivate_traps() wrote it).
+		 * trap handler or __deactivate_traps() wrote it), and it
+		 * does with AC04_CPU_14 as well.
 		 */
-		if (!timer_get_offset(ctx))
+		if (!has_broken_timer_cval() && !timer_get_offset(ctx))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTP_CVAL));
 
 		/* Disable the timer */
@@ -657,7 +658,7 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		offset = timer_get_offset(ctx);
 		if (has_broken_cntvoff()) {
 			set_cntvoff(0);
-			if (offset)
+			if (vtimer_cval_translated(offset))
 				cval = timer_apply_offset(cval, offset, kvm_phys_timer_read());
 		} else {
 			set_cntvoff(offset);
@@ -671,7 +672,7 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		cval = timer_get_cval(ctx);
 		offset = timer_get_offset(ctx);
 		set_cntpoff(offset);
-		if (offset)
+		if (offset || has_broken_timer_cval())
 			cval = timer_apply_offset(cval, offset, kvm_phys_timer_read());
 		write_sysreg_el0(cval, SYS_CNTP_CVAL);
 		isb();
@@ -840,16 +841,23 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, struct timer_map *map)
 	 * - or neither of these condition apply:
 	 *   we trap accesses to the HW, but still use it
 	 *   after correcting the physical offset
+	 *
+	 * AC04_CPU_14 also traps the registers, with a zero offset too.
 	 */
+	if (ptimer_cval_translated(timer_get_offset(map->direct_ptimer)))
+		tpt = true;
 	if (!has_cntpoff() && timer_get_offset(map->direct_ptimer))
-		tpt = tpc = true;
+		tpc = true;
 
 	/*
 	 * For the poor sods that could not correctly subtract one value
 	 * from another, trap the full virtual timer and counter.
+	 * AC04_CPU_14 traps the timer registers only, with any offset.
 	 */
+	if (vtimer_cval_translated(timer_get_offset(map->direct_vtimer)))
+		tvt = true;
 	if (has_broken_cntvoff() && timer_get_offset(map->direct_vtimer))
-		tvt = tvc = true;
+		tvc = true;
 
 	/*
 	 * Apply the enable bits that the guest hypervisor has requested for
@@ -1454,6 +1462,19 @@ static void kvm_timer_handle_errata(void)
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("Broken CNTVOFF_EL2, trapping virtual timer\n");
 	}
+
+	/*
+	 * AC04_CPU_14 is mitigated with the same emulation, even though
+	 * CNTVOFF_EL2 works on these CPUs. The capability only matches where L0
+	 * has to mitigate it, so there is nothing else to check here.
+	 */
+	if (has_broken_timer_cval()) {
+		static_branch_enable(&broken_cntvoff_key);
+		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
+	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
+		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected mode\n");
+	}
 }
 
 int __init kvm_timer_hyp_init(bool has_gic)
@@ -1656,7 +1677,7 @@ no_vgic:
 /* If we have CNTPOFF, permanently set ECV to enable it */
 void kvm_timer_init_vhe(void)
 {
-	if (cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF))
+	if (has_cntpoff())
 		sysreg_clear_set(cnthctl_el2, 0, CNTHCTL_ECV);
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/timer-sr.c b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
index 9930657..0f9e8f3 100644
--- a/arch/arm64/kvm/hyp/nvhe/timer-sr.c
+++ b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
@@ -61,10 +61,13 @@ void __timer_enable_traps(struct kvm_vcpu *vcpu)
 
 	/*
 	 * Trap the virtual counter/timer if we have a broken cntvoff
-	 * implementation and non zero offset as in timer_set_traps()
+	 * implementation and non zero offset as in timer_set_traps().
+	 * AC04_CPU_14 traps the timer registers only, with any offset.
 	 */
+	if (vtimer_cval_translated(timer_get_offset(vcpu_vtimer(vcpu))))
+		set |= CNTHCTL_EL1TVT;
 	if (has_broken_cntvoff() && timer_get_offset(vcpu_vtimer(vcpu)))
-		set |= CNTHCTL_EL1TVT | CNTHCTL_EL1TVCT;
+		set |= CNTHCTL_EL1TVCT;
 
 	sysreg_clear_set(cnthctl_el2, clr, set);
 }
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 5f7a46c..717d3b4 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -304,7 +304,9 @@ static bool kvm_hyp_handle_timer(struct kvm_vcpu *vcpu, u64 *exit_code)
 		break;
 	case SYS_CNTP_CVAL_EL0:
 		if (vcpu_el2_e2h_is_set(vcpu)) {
-			if (!has_cntpoff() && timer_get_offset(vcpu_hptimer(vcpu)))
+			u64 offset = timer_get_offset(vcpu_hptimer(vcpu));
+
+			if (ptimer_cval_translated(offset))
 				val = __vcpu_sys_reg(vcpu, CNTHP_CVAL_EL2);
 			else
 				val = read_sysreg_el0(SYS_CNTP_CVAL);
@@ -330,7 +332,9 @@ static bool kvm_hyp_handle_timer(struct kvm_vcpu *vcpu, u64 *exit_code)
 		break;
 	case SYS_CNTV_CVAL_EL0:
 		if (vcpu_el2_e2h_is_set(vcpu)) {
-			if (has_broken_cntvoff() && timer_get_offset(vcpu_hvtimer(vcpu)))
+			u64 offset = timer_get_offset(vcpu_hvtimer(vcpu));
+
+			if (vtimer_cval_translated(offset))
 				val = __vcpu_sys_reg(vcpu, CNTHV_CVAL_EL2);
 			else
 				val = read_sysreg_el0(SYS_CNTV_CVAL);
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee3..2645bb4 100644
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
index 80f96ea..97f7768 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -157,9 +157,40 @@ static inline bool has_broken_cntvoff(void)
 	return static_branch_unlikely(&broken_cntvoff_key);
 }
 
+/*
+ * AmpereOne AC04_CPU_14: the HW inverts the timer condition when CVAL is 2^63
+ * or more counts away from the counter. It is mitigated like a broken
+ * CNTVOFF_EL2 and a missing CNTPOFF_EL2, even with a zero offset: the timer
+ * registers trap, the vcpu holds the guest's CVAL, and the HW gets a value
+ * derived from it by timer_apply_offset().
+ */
+static inline bool has_broken_timer_cval(void)
+{
+	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+	       !is_protected_kvm_enabled() &&
+	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14);
+}
+
 static inline bool has_cntpoff(void)
 {
-	return (has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF));
+	return has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF) &&
+	       !has_broken_timer_cval();
+}
+
+/*
+ * Whether KVM applies the offset to the CVAL of a timer itself, and so holds
+ * the guest's CVAL: a broken CNTVOFF_EL2 or a missing CNTPOFF_EL2 with an
+ * offset, and AC04_CPU_14 with any offset. 'offset' is the offset of the
+ * timer, see timer_get_offset().
+ */
+static inline bool vtimer_cval_translated(u64 offset)
+{
+	return has_broken_timer_cval() || (has_broken_cntvoff() && offset);
+}
+
+static inline bool ptimer_cval_translated(u64 offset)
+{
+	return has_broken_timer_cval() || (!has_cntpoff() && offset);
 }
 
 #ifdef __KVM_NVHE_HYPERVISOR__
@@ -199,14 +230,36 @@ static inline void timer_set_offset(struct arch_timer_context *ctxt, u64 offset)
  * CVAL to program when the hardware won't apply the timer's offset, so that
  * its compare against the raw counter matches the guest's at 'now'. An
  * expired timer stays expired; one past the wrap never fires.
+ *
+ * AC04_CPU_14: the HW only compares CVAL with the counter correctly when
+ * they are less than 2^63 counts apart. So limit the distance:
+ *
+ * - expired: the current counter, which is met at once and stays met for
+ *   2^63 counts;
+ * - less than 2^63 counts ahead: the deadline itself;
+ * - further: the counter + 2^63 - 1, which is not met in the meantime. The
+ *   value is derived again on each load and trapped access, so it never gets
+ *   close to being reached.
+ *
+ * Counter wrap is not covered.
  */
 static inline u64 timer_apply_offset(u64 cval, u64 offset, u64 now)
 {
-	u64 hw = cval + offset;
+	bool expired = now - offset >= cval;
+	u64 hw;
 
-	if (now - offset >= cval)
+	if (has_broken_timer_cval()) {
+		if (expired)
+			return now;
+
+		return now + min_t(u64, cval - (now - offset), S64_MAX);
+	}
+
+	if (expired)
 		return 0;
 
+	hw = cval + offset;
+
 	return hw > now ? hw : U64_MAX;
 }
 
-- 
2.43.0

