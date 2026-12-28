Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441496;
	b=bfZYbV/pGqj42D2TkaZUHhWooSq2zIMvMjpgstpfrPjJWh4r+BDlaOctWIV8LHMLNCIy
	 4bSz0ZIIJvc8NsHzWrGhO957nP4d3zUbQopbnbINiIBiIJdo68T9ohx6NqK6+dRcUJ/MS
	 A9fT8sdgNIc36ju8kAtWrgjMl0us5NbR7BQInRrGwV0DdogZxas440vyCuMmcWXEGAEl4
	 +H6GxPWrSVQipBYfJ1W6XXjVWT8hktn3dxXvxxAgZU8Cm/XVcDb2993bUSa1horveA8NK
	 yObgZmfDT5jvqVGLlMeUxAarpO5acODJDzU9FwWvTLkPgIj23lwjNffiNDfUvSTAQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
	b=rN02nSjjCyBnNlu15ox/c1UV0CmQ6+ReudCZWBKmLfaECErLg4qAd4PqHRz/3s8x6tXa
	 Bh2Gsyt5IW1vTnsRhzF2B6yym/Nv92oOdV+qz/Lk/zjpMIQ5t3SDLdW5iv5XEae1/aqO4
	 y8Dm0mPCuEbwMRvdA6lAvX+g+967F+j515a4z00LRs6/TGswHiQmri1dzlkvaJCeinbt4
	 ghrcinSvJCPpddngru+8oUThyBC1iMeHhrqXubOEwYdkpnFHnTA7MsFgm9BPQkFORGviB
	 pHjzvyNMi0y1n6Hwe5n66t2B9TsYglxQXUilxFLPrniiDCaxkXZjZWyxBDSuLg8EDjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aori0g60;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C1D606A683
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 07:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C1D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aori0g60
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso41984905e9.0
        for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 23:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441495; x=1799046295; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
        b=Aori0g60EmpAPmCR9VR7mtnZ7UOhrvVHs1bhKG/Cu2ubuiLW//9/G7zExRDQ4PdkuF
         zerq5mcwq3zEn0XMaDbi8q5g7fQAHfa1id8eV5PfQW3kXy0vA0D+kv2JTGh+3WuXmGbO
         kTUNOfZrrzloU9NbW9V8PJbDvkEji7syEtBQlviwN7SBIz+pVg82ejh80LtkzJEDu6Pw
         Qe4bluOxXth0p9FdgK6F1aAAxth+IOch3vmeCTIOVRXvioE985DLJHWj3nNTF4iPGAqc
         qSwblzrbH8p0y7thjFAIthbZ6EYWYKc0XOWEtsXbZHAWPzBLpXn1NohvcuNXKL4Dcl15
         HO6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441495; x=1799046295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
        b=b1bDJHWw4KQs31SoXo0OizFWsF9M8A6PhHjjdln7b2N1dSfCxYquuPojsSRS76IhYR
         bseWJtFZFWJK4bUPofjR74HcvUh8G6Sp2r0f76nmgnIoIZZLa99dWEbmwh7II4VlKj0/
         92p+q7JpU2oAOnSc689WUGDd6r0XsH3mtXOlZ9bDyrB30QiiTFPUSSQ6NIKRhFRjTnO1
         uVRv/RihRbEvDwIhFGP6lQ046d9l56QLjU3C/KGwcDkRTqSf3kG8AbgnixC5dA2HRmZF
         ZC0Lr4stXUL7OP0l7W7Chp/MSjUY15fXNop0ob+iE0w5l9SkmobIp2ykpFEamaCTCukB
         DC0Q==
X-Forwarded-Encrypted: i=1; AL+hErEJBYTTzh1Cyh914xR6XcKmr17tSivmFb6lmeNWzZzNlUljsaraQorD6JD5klB0iCierB+qoJ0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHR0mDF5Q5fytGt1ilOhO9h0EA/49B0gNtD5qJLBeLE3YbaV9ff
	QXl/28CbFvjtMWCgjM3x6ejShSzw2Iv1fFS5RIpc7q6sYfDRtdSxrrwt
X-Gm-Gg: AZFdTZeOjfXHIWttJnvJKgH3wDFGeK9fI9M4PlX4L6kGqnmNMrp8Svmpl2zD2stAHMw
	didMiGm/swqWStK6LiGJDUP212WvcAfuCEoyCl4VubgClJwVO/CNypmq2zGjZIMb32+QGNorL8u
	J6pA49ezJtYKpbyeucCeqfXWv0qSIn1zbD+/7eEkVe1c+nM/BNkymAfI52hhN0P/W4DjYDqo1nL
	vAc15faDcMRmPgEoQ8LU4k4peGZDW8/0AQ5I25wYuu+FHPMFsEuw3WFGyJ2gNoPvxYKxkCXXkO/
	fWf6+fE1RyjXP7d6oET6vL4plYSG8MH0WxHTTuuzjMuiFBbEXv+XwCbFOOUcbb/RZuCfPd+2w3i
	SXWnpJcW2ABzb+G8jNBSCOslauthJKNGgevb/t22+uU7/aCD0DbsL9YX/IG6ZX0ChCHsBblp6Eq
	ehtq++knY7AvULZqSaeeduoJR6E69dPgHlY9jOlyLaKFyEFsKFUaYZLL4bfaUbAvj/XvTeaWdU8
	BOG9tAGMwjge+lwsLzBt+UNBqIcoj/yuOKZ6OMq+mqTLZmXikJSM+9byWvnwCVHWQQK/BmJolyC
	d8514DpGiMmHP3iCMnI8W8pn6NOSjwW3fNW7c7bG+XeQZn3nqEELIpifCrQH9MbjakNcHEDC7Wo
	qwkGpBm8bqwE3rzNw9nJ0nNhlZhOyp82EIpg=
X-Received: by 2002:a05:600c:a087:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcf895ad1mr306166535e9.8.1798441494704;
        Sun, 27 Dec 2026 23:04:54 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:54 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 3/5] KVM: arm64: pkvm: Handle the protected vtimer in EL2
Date: Mon, 28 Dec 2026 12:04:14 +0500
Message-ID: <ae4d37f2a5f479bcb71fd74b45c52216b4ca27d6.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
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

Protected guests also use the hardware virtual timer. Their CVAL must
be constrained on affected CPUs, but protected timer state belongs to
EL2 and cannot be emulated by forwarding the accesses to the host.

Handle protected CNTV CVAL, TVAL and CTL accesses in EL2. Keep the
guest's CVAL in the protected vCPU, program its translated value on
writes and entry, and do not replace it with hardware CVAL on exit.
Protected vCPUs have no timer offset.

The host learns the virtual timer of a protected vCPU only from the
hardware registers when the vCPU is put, for its background timer and
the timer interrupt level. Keep reading the hardware CVAL there for
protected vCPUs: the translated value expires at the same time as the
guest's.

Use the ordered physical-counter accessor for timer emulation. As in
read_timer_ctl(), report the timer condition in ISTATUS even when
disabled, where its architectural value is UNKNOWN.

When AC04_CPU_14 is absent, the Oryon CNTVOFF workaround may still trap
CNTV accesses. pKVM does not support that path, so inject UNDEF and
preserve the behavior before these descriptors were added.

Enable the common workaround in protected mode now that both the
virtual timer traps and EL2-owned register handling are available.

Cc: Will Deacon <will@kernel.org>
Cc: Quentin Perret <qperret@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 11 ++++--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 10 ++++-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 62 ++++++++++++++++++++++++++++++
 include/kvm/arm_arch_timer.h       |  1 -
 4 files changed, 77 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 032b6b3..315d112 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -552,8 +552,13 @@ static void timer_save_state(struct arch_timer_context *ctx)
 	case TIMER_VTIMER:
 	case TIMER_HVTIMER:
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTV_CTL));
-		/* With AC04_CPU_14 the HW CVAL is a translation: keep ours */
-		if (!has_broken_timer_cval() &&
+		/*
+		 * With AC04_CPU_14 the HW CVAL is a translation: keep ours. EL2
+		 * owns the CVAL of a protected vCPU, and the HW value, which
+		 * expires at the same time, is the host's only view of it.
+		 */
+		if ((!has_broken_timer_cval() ||
+		     vcpu_is_protected(timer_context_to_vcpu(ctx))) &&
 		    (!has_broken_cntvoff() || !timer_get_offset(ctx)))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTV_CVAL));
 
@@ -1488,8 +1493,6 @@ static void kvm_timer_handle_errata(void)
 	    cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
 		if (has_broken_timer_cval())
 			kvm_info("AmpereOne AC04_CPU_14, translating the guest timer CVAL\n");
-		else if (cpus_have_final_cap(ARM64_HAS_ECV))
-			kvm_err("AmpereOne AC04_CPU_14: workaround unavailable in this KVM mode\n");
 		else
 			kvm_err("AmpereOne AC04_CPU_14: FEAT_ECV missing, workaround not applied, guest timers remain affected\n");
 	}
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..00e30bd 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -12,6 +12,7 @@
 #include <linux/irqchip/arm-gic-v3.h>
 #include <uapi/linux/psci.h>
 
+#include <asm/arch_timer.h>
 #include <asm/pgtable-types.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
@@ -588,13 +589,17 @@ static void sync_hyp_vgic_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 {
 	struct kvm_vcpu *vcpu = &hyp_vcpu->vcpu;
+	u64 cval;
 
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
-	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
+	cval = __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
+	if (has_broken_timer_cval())
+		cval = timer_hw_cval(cval, arch_timer_read_cntpct_el0());
+	write_sysreg_el0(cval, SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
 }
@@ -610,7 +615,8 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
 	 */
-	__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, read_sysreg_el0(SYS_CNTV_CVAL));
+	if (!has_broken_timer_cval())
+		__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, read_sysreg_el0(SYS_CNTV_CVAL));
 	__vcpu_assign_sys_reg(vcpu, CNTV_CTL_EL0, read_sysreg_el0(SYS_CNTV_CTL));
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..92ea8f7 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -6,6 +6,8 @@
 
 #include <linux/irqchip/arm-gic-v3.h>
 
+#include <clocksource/arm_arch_timer.h>
+#include <asm/arch_timer.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_mmu.h>
 
@@ -372,6 +374,63 @@ static bool pvm_idst_access(struct kvm_vcpu *vcpu,
 	return false;
 }
 
+static bool pvm_access_vtimer(struct kvm_vcpu *vcpu,
+			      struct sys_reg_params *p,
+			      const struct sys_reg_desc *r)
+{
+	u64 now, cval, ctl;
+
+	/*
+	 * Without AC04_CPU_14, the Oryon CNTVOFF workaround may trap these
+	 * accesses. pKVM does not support that path, so preserve the old UNDEF.
+	 */
+	if (!has_broken_timer_cval()) {
+		inject_undef64(vcpu);
+		return false;
+	}
+
+	/* Order the counter sample with respect to the trapped access. */
+	now = arch_timer_read_cntpct_el0();
+	cval = __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
+	ctl = __vcpu_sys_reg(vcpu, CNTV_CTL_EL0);
+
+	switch (reg_to_encoding(r)) {
+	case SYS_CNTV_TVAL_EL0:
+		if (p->is_write)
+			cval = now + (s32)p->regval;
+		else
+			p->regval = (u32)(cval - now);
+		break;
+	case SYS_CNTV_CTL_EL0:
+		/* Match read_timer_ctl(): disabled ISTATUS is architecturally UNKNOWN. */
+		if (p->is_write)
+			ctl = p->regval & (ARCH_TIMER_CTRL_ENABLE | ARCH_TIMER_CTRL_IT_MASK);
+		else
+			p->regval = (ctl & ~ARCH_TIMER_CTRL_IT_STAT) |
+				    (cval <= now ? ARCH_TIMER_CTRL_IT_STAT : 0);
+		break;
+	case SYS_CNTV_CVAL_EL0:
+		if (p->is_write)
+			cval = p->regval;
+		else
+			p->regval = cval;
+		break;
+	default:
+		inject_undef64(vcpu);
+		return false;
+	}
+
+	if (p->is_write) {
+		__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, cval);
+		__vcpu_assign_sys_reg(vcpu, CNTV_CTL_EL0, ctl);
+		write_sysreg_el0(timer_hw_cval(cval, now), SYS_CNTV_CVAL);
+		isb();
+		write_sysreg_el0(ctl, SYS_CNTV_CTL);
+	}
+
+	return true;
+}
+
 /* Mark the specified system register as an AArch32 feature id register. */
 #define AARCH32(REG) { SYS_DESC(REG), .access = pvm_access_id_aarch32 }
 
@@ -524,6 +583,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	{ SYS_DESC(SYS_CNTV_TVAL_EL0), .access = pvm_access_vtimer },
+	{ SYS_DESC(SYS_CNTV_CTL_EL0), .access = pvm_access_vtimer },
+	{ SYS_DESC(SYS_CNTV_CVAL_EL0), .access = pvm_access_vtimer },
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index da2014f..32a150b 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -166,7 +166,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14) &&
 	       cpus_have_final_cap(ARM64_HAS_ECV);
 }
-- 
2.43.0

