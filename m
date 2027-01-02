Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873949;
	b=v4agZX0Is0Q1zZmONgHtzJH1qOK9dyOMEz11CUTdmLOUHseYxRINmBxlA8Tmh0WgNSJt
	 ZEmNOG7LvgFMhGtQ6DmRdz4Objblb98VTkI33LHeqoEufGYoKhezS0J7QELKafmjuSc3C
	 Dda1Gt88At00u09DCxHOZILvHv5+UjQFjgW3s16Nn477I5SM7VQs6pjFeoabIMsSDACHB
	 BI1rRmoEfPiShve4J+ZSivPpVodnr1TVHeQuJYHQoC1/ugkQdshQK6jofUYheR6EpiCeu
	 NrNzWUOVRA/8KnDkRof6rTYDjzSQjGjVVkurodaMkq1Gb2Ckxj423faHqFC3CdukQjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
	b=UX16JZ6UvGL6GCyBcezB2qpAw6KuKD6BMSo+PPEuC/SDxucD3/WPltyHXfkM+tW7m++f
	 mkG2HG4OtFOEemFLcy+T29+F/eYf+2TU1i0EDJbocp7000rXvK34nDJS6QX42iMzLNZb0
	 0Ga7XOkeGRI5M8kTtsSGYHnRvQkU3FvROqY/B5591wOCBpq+WWucrPC9/fjdd3wT6o3pv
	 G33ZNsVeAorPCsSaBsTGyIb88WFRvN8Em1MtfIm4M/0Rea/mAc4fJ2ghg7ohPgRS+QpH8
	 wxYWmJ/deLsxrJ3vMUs+T2NcR60CdSzNxhvlqCFt/p+4LnYWb1onEQVeJwYtm/75yMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B32kiyqt;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CC7606A683
	for <kvmarm@lists.linux.dev>; Sat,  2 Jan 2027 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CC7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B32kiyqt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so53705685e9.3
        for <kvmarm@lists.linux.dev>; Fri, 01 Jan 2027 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873947; x=1799478747; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=B32kiyqt/uNJBKt4lvap1OMN5X/SYzudKjBTY6FBFMu2cnia5tmFGXmnacQ8TphEe3
         y+hR5SIZyowfxIPWJk0GGsz9m02EV3M9Dc38igCZPyp9Zw4TIBY8xQmGice2L4uREG+S
         vCtVzyW6BOqYcASCWQUVZ/0/K9TCapvjkKM58OKVXGih1kZu4nk+ohwwj2R8mXF0IVMk
         3QOw4KD0tKdhOfjGYZ1K9xfk0Z2vh+Q/NfJa+GsHqNGgCzE0wtgbihWN8ISluB7amQ0t
         UDPfsFics1yqTXydEqaat1fGsSTyUAawUTsm17Rf7BTEGCUFRU5aBQXrMopEZ7+/k4fR
         MfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873947; x=1799478747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=THOYJwirrVNPLPEm1PC5YH0SnkI1pbCBhWcrFc73wPX6fQjiErugMB5+x9LH+N1PvR
         aJHwqdFIhvafR+VYhniZDWPB83/qcTfFlQFq77bcKebcLe/txe5SAH1RXEJN8M7DS530
         BaWh22Fqk8cOTlSwJ+LSe0Jot7CMU8ZKRB8DiywRnfhrCTPzsDPnf8sHPkWveXQJFlBx
         asyMLiHQXLoei/B0h1wLKYwMrkDn0ucOoG/bpkX0fhEsrHYjFyS7mixnENsArkgT5Wwh
         Fz1kwi2m/2vhpazbYlgGHswtXAdeKMKPp+V2hYVN3qzp0C91xKJkQBfPvGPnqoxLEec3
         Caxw==
X-Forwarded-Encrypted: i=1; AL+hErFneJhsgmyXHSgEFb+7r/DXGhzcdxBoQMmIiSeYDHqPaeB+hb1OV7gSrUAbLiRgE3A/02Rw6w8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHd/8NXoyvoCiqsIQQ1aGC+oVhGGd1velwVkKf1bg/UA09BXJdz
	AR1eCmwGMZmepv20itSN2hNhFLnXTVIeqNv94taHNHgtUOtVGSyr5Vwz
X-Gm-Gg: AZFdTZcnaxpr7K+G8L7byr8WlfgjuNLM9xwL7kUroVEU922PABBkJ3MXVl6byAU4mV/
	5fB1sX8MM1XfbDhDIg4GNtlCqiayD5sjZha83bABgAbtpY8W8GDVq/gHp7wxpQmB2WMSfuojZ3F
	IwncO1BlaTnEiRiAw/xE+Sz4lRyVGG5ngAJMpG6zej9/EZZEA5QpmA/iiL8+T2fgM7/WicPywiL
	oydWDir/KhQYh+rc1WKY59VhCpIt5mLLkTtweWjGAb1ZV2V9CEKlVAdKxw1BoJALhUTOrLaAvS9
	RoOG90iNEhEQ6nwKauAUlPCyBEKYCFkpUqIjJ0F+1fpoj4cCH4UNj0S/atHRz1dwkU/HDcNThsQ
	zY5OXjqiWjrYYB77ByHKRb6Y4j3hhmXQbjm3p5IeUPwOZ275luiNx//1jktunFK5nZ9axN+t3l2
	HHEpbLJD4CpvPbcFP52BSIR8jAPGqURrDt3Yi//bn/AcXoe0s1uTVU54VuWE1S65HGAMY0xHjf4
	/YfyzMSmNyHiBGL3IL2FrBCcN+7peBAJVzgc975zI1Fwyf+JVcQ91Iy+V479/OzTMfULa2b/sRO
	wgu6jlR8I9FHCmRFDsT21OnORC+pu+vkCuBxCMWGvGdwRM+36xwJvTaSdQFH8y802ht3vYe9gL/
	UoHn6YDiY6flF+TJ74WE5yUWPtbX4cI18/sE=
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr485613835e9.3.1798873946946;
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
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
Subject: [PATCH v4 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 12:11:57 +0500
Message-ID: <20270102071158.347246-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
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

The timer registers of a protected guest are not part of the protected
register set: the host already emulates its physical timer, and relies
on the virtual timer to emulate WFI. The AC04_CPU_14 workaround traps
the virtual timer registers, which pKVM turns into an UNDEF as it does
for any register that is not listed.

Hand these traps to the host, as is done for the physical timer, and
allow the workaround in protected mode. EL2 must then stop writing its
own copy of CVAL and CTL back to the hardware on each entry, which
would undo the emulation. Nothing changes without the erratum, as the
registers are not trapped.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 3 ---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 9 +++++++++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 3 +++
 include/kvm/arm_arch_timer.h       | 1 -
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index cff273f..547f1e6 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1472,9 +1472,6 @@ static void kvm_timer_handle_errata(void)
 	if (has_broken_timer_cval()) {
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
-	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
-		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected mode\n");
 	}
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..9f24916 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -594,6 +594,11 @@ static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
+
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
@@ -606,6 +611,10 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	/*
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..40fbb51 100644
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
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 891ff45..640a91c 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -167,7 +167,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14);
 }
 
-- 
2.43.0

