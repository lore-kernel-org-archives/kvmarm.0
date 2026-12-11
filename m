Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013362;
	b=aoMW7yqa1EBlZXkcffg84DQ7MJ9IMZOi8MYIwJKlzcsJ4SgDas13zWJnJ6RAcX4ncnoA
	 JdquZGH4Hw2SfPw7q+7Ovk7JbQbQLsWWH7cCOyfwk60UnUjVaEIZGGZz9Dhc/BBG4Ot+m
	 1TMWmg1ELFXLTorbJ8o02JwP5sovgBbxqxNXAY7YwT7DOfgxmP84rYdMCjaS3wWdH4H1U
	 Y+dOTyvbvlyv+aWHRwalno4P0HtwnTScARm0w4Q5rzF+V2BfnEnqBpfkUZhPenfnou/V8
	 42hjkEn1tA2Ko/FBhIQnx6TdkYTeBRzI5KhY1LT/5lTYs1viGgC5UfXeBM7IZufBkNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
	b=detnuM8u0hqYOEYPhk2UdjaJNsjIA0R96l4PPIsm1jgHjc7/ZAEqRyuWaQajky7e9SP2
	 wHSXe60i6PUs9We31Xi6tl5iYdwE7hpd5U3EXHwoFF6M9JeYYJfj2QOAdyqHua/eDm5yZ
	 ONwoDL5KBSr5uYwwkF2YPospV9U7v71fP6MMcxZM4KThiSQIsxPtEur6WwXkXNTJOWKQb
	 aP+iaYtdyoiFHgc5rrAG5nZ98eGWqB4p47r4dSLVAsjpQIrGNollJNvr7/z8Daez7sjLT
	 gTOkKE+wkhuF2cdDUPEoCzTiy7oZFnItomY6PQDJFAu3DxVDs/0ZannRyt/w8W4Z9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TaGlj7va;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FE9606A33A
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FE9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TaGlj7va
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-448d51840c4so532410fac.1
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013361; x=1797618161; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
        b=TaGlj7va1QSEnogORk+y9qTnKELBVVQT33tRCq59DvqKJPZ1+JBuJSM6OkyEFSgE+J
         mRavtl7pFmD7yZ1B+zr8rxkBVgsSUcsglnDzkrqEOrAE+FfCyxUvcsQpczcOHDBJA91v
         M6nXkBqmoD6WE6HB4Y6+d3btRDNcAbUUAwLFMWlK+tn5d59WR9wj35/GVcr16/AwUOS3
         92q6pL4ZqOkYnFGYOncs8433YkfLkEiGxPbZCjHqfPnjoQRMmw4sFJjwyhdKCNI8dwck
         R0EhnBCfADWV6MvKVHduIgnFZ5bLdKxcanL4YccNOxFOTli+ZEb+FWuW+W4rowxHKA6k
         iGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013361; x=1797618161;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
        b=0lkLefLMIBehuOtAWXZKAGRV8veOPUsPOmnJPj8AftNDgRjuiFGnMMErCbNNm3VmS0
         Rg0aBL5NU+uI2lbCIUxvxVs+4KxG8B4GXe8/+OXIsfIF9xplg+CXtMihXSAcXGZ7szlj
         eaT4qi4xuyQkAX5TxvOudkeWJtBhR+wqJm4cDpf8JhVoIIV6hao49XWD3uvDVbZz5/9d
         sc33YfIixPyGGe3/rMQjzAxxMu0YMDVbQjYnSSl8tpzDTOkTshKwNrq2bjH7xnbbn1Wk
         v7ebr++srQqdfLX/A5YZOE4qFI7f+csciTUxXjG5Cp68dSwavJ1Hw4YhXDJOdaUdRNji
         yoOw==
X-Forwarded-Encrypted: i=1; AL+hErFQ4NpphYcN8I08fGlPnJXJfrWk5FaAMczR/8v6gFh4hXExYMjrLrnkxIDu447zewDLWQe0EZc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHlooLJlZ1vR3ppZK3reuxyGLtI2Pj0Tz1DQkryssDUrXtYhqq7
	sMOKp1npvk3RlpKkx/3oIsVp0/rHN6wRHW1UEpT2RqHIxmNywQ3NIA1yClppzMb/cI1e2NO38VE
	XJZqosz0Tyab5BIbR5WxTo2jwvg==
X-Received: from oacpx11-n1.prod.google.com ([2002:a05:6871:290b:10b0:4a4:2256:e2bd])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:219b:b0:4bc:2973:2516 with SMTP id 586e51a60fabf-4fac4d28ed3mr2937742fac.39.1797013360608;
 Fri, 11 Dec 2026 10:22:40 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:08 +0000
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
Message-ID: <20261211182238.2460233-2-coltonlewis@google.com>
Subject: [PATCH v11 01/31] arm64: cpufeature: Add cpucap for HPMN0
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

Add a capability for FEAT_HPMN0, whether MDCR_EL2.HPMN can specify 0
counters reserved for the guest.

This required changing HPMN0 to an UnsignedEnum in tools/sysreg
because otherwise not all the appropriate macros are generated to add
it to arm64_cpu_capabilities_arm64_features.

Acked-by: Mark Rutland <mark.rutland@arm.com>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kernel/cpufeature.c | 11 ++++++++++-
 arch/arm64/kvm/sys_regs.c      |  5 ++++-
 arch/arm64/tools/cpucaps       |  1 +
 arch/arm64/tools/sysreg        |  6 +++---
 4 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b490eb7..afeb4cf9fa470 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -77,7 +77,7 @@
 #include <linux/percpu.h>
 #include <linux/sched/isolation.h>
 
-#include <asm/arm_pmuv3.h>
+#include <linux/perf/arm_pmuv3.h>
 #include <asm/cpu.h>
 #include <asm/cpufeature.h>
 #include <asm/cpu_ops.h>
@@ -566,6 +566,7 @@ static const struct arm64_ftr_bits ftr_id_mmfr0[] = {
 };
 
 static const struct arm64_ftr_bits ftr_id_aa64dfr0[] = {
+	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_HPMN0_SHIFT, 4, 0),
 	S_ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_DoubleLock_SHIFT, 4, 0),
 	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_PMSVer_SHIFT, 4, 0),
 	ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_CTX_CMPs_SHIFT, 4, 0),
@@ -730,6 +731,7 @@ static const struct arm64_ftr_bits ftr_id_dfr0[] = {
 };
 
 static const struct arm64_ftr_bits ftr_id_dfr1[] = {
+	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_DFR1_EL1_HPMN0_SHIFT, 4, 0),
 	S_ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_DFR1_EL1_MTPMU_SHIFT, 4, 0),
 	ARM64_FTR_END,
 };
@@ -2872,6 +2874,13 @@ static const struct arm64_cpu_capabilities arm64_features[] = {
 		.matches = has_cpuid_feature,
 		ARM64_CPUID_FIELDS(ID_AA64MMFR0_EL1, FGT, FGT2)
 	},
+	{
+		.desc = "HPMN0",
+		.type = ARM64_CPUCAP_SYSTEM_FEATURE,
+		.capability = ARM64_HAS_HPMN0,
+		.matches = has_cpuid_feature,
+		ARM64_CPUID_FIELDS(ID_AA64DFR0_EL1, HPMN0, IMP)
+	},
 #ifdef CONFIG_ARM64_SME
 	{
 		.desc = "Scalable Matrix Extension",
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a77107..1c67f0e2bc7a7 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2218,6 +2218,8 @@ static u64 sanitise_id_aa64dfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
 	if (kvm_vcpu_has_pmu(vcpu))
 		val |= SYS_FIELD_PREP(ID_AA64DFR0_EL1, PMUVer,
 				      kvm_arm_pmu_get_pmuver_limit());
+	else
+		val &= ~ID_AA64DFR0_EL1_HPMN0_MASK;
 
 	/* Hide SPE from guests */
 	val &= ~ID_AA64DFR0_EL1_PMSVer_MASK;
@@ -3434,7 +3436,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 		    ID_AA64DFR0_EL1_DoubleLock_MASK |
 		    ID_AA64DFR0_EL1_WRPs_MASK |
 		    ID_AA64DFR0_EL1_PMUVer_MASK |
-		    ID_AA64DFR0_EL1_DebugVer_MASK),
+		    ID_AA64DFR0_EL1_DebugVer_MASK |
+		    ID_AA64DFR0_EL1_HPMN0_MASK),
 	ID_SANITISED(ID_AA64DFR1_EL1),
 	ID_UNALLOCATED(5,2),
 	ID_UNALLOCATED(5,3),
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd097..71a94e7166aac 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -43,6 +43,7 @@ HAS_GIC_PRIO_MASKING
 HAS_GIC_PRIO_RELAXED_SYNC
 HAS_ICH_HCR_EL2_TDIR
 HAS_HCR_NV1
+HAS_HPMN0
 HAS_HCX
 HAS_LDAPR
 HAS_LPA2
diff --git a/arch/arm64/tools/sysreg b/arch/arm64/tools/sysreg
index 28d319e63d8f1..13647b1fc751e 100644
--- a/arch/arm64/tools/sysreg
+++ b/arch/arm64/tools/sysreg
@@ -1726,9 +1726,9 @@ EndEnum
 EndSysreg
 
 Sysreg	ID_AA64DFR0_EL1	3	0	0	5	0
-Enum	63:60	HPMN0
-	0b0000	UNPREDICTABLE
-	0b0001	DEF
+UnsignedEnum	63:60	HPMN0
+	0b0000	NI
+	0b0001	IMP
 EndEnum
 UnsignedEnum	59:56	ExtTrcBuff
 	0b0000	NI
-- 
2.56.1.987.g2ec0ab4260-goog

