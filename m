Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622059;
	b=FiMboXFCJTwCV+1rNZIn/k9mtC1FSE9Io/Li1Zf+FEb/v+PywFS2wQOfdgrFbrJI2oR5
	 GHgLddJl4vSiXXjQHrXHrYDy+UtZMYgmd4ywFjDu4RlmcvgcrDsexa1IUXgwHvbPqQ8ng
	 84qBZS06ZCkyLUslDGGwJ/OPgg1zFv/AdKBMv/PfKA1lQ47An8/PZzIkTUttd0gFVIekP
	 6NMq06lMdx0wjBnM+qBffLbARXGhtUNvf3D2NxpcuZJ4F4ithevG99yv9mVV9XIddUDHv
	 mKXRm7fsF9fVl+Aa83gvrnzqdM6rhsbjhGGd0IOcUK9olnKobJu6AwLBlpVSuT78j3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
	b=tTrwRIrVzr3c/zCpwQgZ1NXgeHyNfuNNQtuC9gpmBkkkpOdGxsKAyRkp5JHoUujfj6y9
	 zRLl6gqyjuKyYjxAZPmUr+wo4i3ZDq+WxKjWvsVjTahfORwPno3TpEvBOGH4ymBovOILy
	 lXJOb/veyYJWbqcZ18JZkNTZM4uI0KKK0SCooJZw24p0ifwUdpUoIQyJAD3NaEbVU0CQW
	 5M9RsJmMVNliv5GAEeLo5RqLXI329YdxnhGI8eXfhGdJTGoQxYlfOdA18s+BQybIlwujV
	 hVIHwg0Vu0mX0tFIz6hppO936oyHI/mdfUByF2pDhrN8e7G6CZFynIilkrksK5t3PRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsbeuzSJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24E3606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsbeuzSJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so45513915e9.1
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 01:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622057; x=1799226857; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=zsbeuzSJ13KRASbGIFQqAMYllxKrFDNgVzKD68dk9+ALRkq3NzECIYRbW2qBO9mJ2p
         6qw7E1RRVkMpCOOO2Mp6g5NpbQzl94j8zm1F1jjeYzG5wdMevW/ZN/1Bv5x2m1U1T3U+
         taZHKzZWNlbRIiLbh00HZgsb+JGGwVxrvrehKb+xmPWBaDdKZ13bm0HonGB9xzxlQj03
         2NABLNXQwaJltlWchNFdP+k3Og6DqXV1hzk3vYNEDFOlyfS714Iv07S9Ka5Og79LHUqy
         xsZwsXVDoV2RdYw3et9UQrI2PMd8raftiB0Q4qJshJAR5Szd/YHHA/nmU27MgxzpkLhm
         Vlww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622057; x=1799226857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=IgjwoAXSmhOTl9Mt1sruHPIzUUIk5B1OrpiPdoxnWCFOaNGExCU5m29huglzFMhfsb
         CWBDe3I/tHUyuyT8S7sRnRoZG0UUoHqf50JhSvD985+NeaQBNcUozQx0rohNZMXUlqH5
         utSVjoftMvn4F6utPw+U3XxqsVIeVi7CpLryUuIMnfjInxkg9TAPso2ao6Cpi2b+uzRT
         ZAV+baYq8vLks2NEz4/zUIi/0sfcCsGMo0AZc25pXfq3NubThLCzUdmkmePs7N4dZfcV
         Xi87gG9IL6qJJ2Xmxsy3G9js4euSuwhS2Owt86Y0MGKCUJd/xP36/cpLFFEDGtmo0BHL
         aNqA==
X-Forwarded-Encrypted: i=1; AL+hErEaAnkd9NAZAnnHueyRrdOHCtWccKSt47Flbsxqb/s4jItooAXS62x/qmmWOLzEhRgI1vBPBgM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGK1kHKNxNrHxosGg0Z+nteRJ5rdvPjBJRyYJ73EbAgbXiRMCM2
	af0emK0hw4Sy5YDkVou7RLfX/S68p71ZFPcgUlR2grR9gjeUXPuc49xV
X-Gm-Gg: AZFdTZf3qLzv6iotdqAFTtHJeM43l/N54f4Kr74Vz1C4O2Z9MRD3dSwbOf5CwBTXGsw
	aLQBGENHhReZTWaGDN6wiLa/m41KomLdogtEjxfeT0qOiLs2fD2Qbk6tSwqpbF3Apt6IrHT03an
	fWiCIkE3Ua7EdqS1ORgGetms0GGCR0NE+ULzGiWy02RwFXrUUdLnGgysYgIRL2akE7JUHcJaRgf
	31B+XRX0uGHFEoLZUpBvD3y4VfXvR+MLwIeGisha+mQixy4+1O1MInWykKpBhA3TKRr/1vFtq3x
	vfm6FYtJGDINkvEqyWh62ehI9KDMML9xJaGgGuoytkwb8zUELWI3+HFE/QVG/fTj7ZOBMQ4f9Um
	2l0dwGDFEGmyEtiVLrkCJJa/916saDCtiW6332ZJkIzW+E0Q5XOv1u/KhxzJtqpsMNgK2wcxu2h
	7PocrEu6P3fgJnAfQzAGM/my31hajWy6+h0/O9hh0UuI1VGX9al92caOe5psmakVfYIh3mZ6qsM
	QRW2hXV1RilFOeYo5Hi7yKh3llkOmBY+aliyl0IqA8Mt2KCbWHelpJa4zHIxnRw5kCHuyHoNUyJ
	qHjW78ihowbrFpnMD3b+ycgaBjJYgu+bQDHcalwqt7jrYUTt9MyFElMPN694BqqXt3uqnQIGBpM
	TmUABDj6KZLA4mg==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr417535695e9.34.1798622056909;
        Wed, 30 Dec 2026 01:14:16 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:15 -0800 (PST)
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
Subject: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Wed, 30 Dec 2026 14:13:46 +0500
Message-ID: <20261230091347.346701-4-haseebashraf091@gmail.com>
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
index 67afbcc..c5a51f4 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1471,9 +1471,6 @@ static void kvm_timer_handle_errata(void)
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
index 97f7768..8a1bf35 100644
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

