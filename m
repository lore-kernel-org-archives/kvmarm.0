Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157910;
	b=d5Q+w4cPDo/PNqkEEZtoudbTgCQIUxvrBYbuqyDejOZoUykjDo5pPLYvu9gksSpAsG04
	 WN+Oy11QnXD/WMQ7bM5WuNUJtMa6AwygikxzhXVhz7SxJAa4QY0V8GVjo3/4OUQNpPyma
	 T4MkthGiLYVixIJrmSJ3k5iKmtkQ+iuh+hdSbtGZJGGDEKAwBhm7WfInVuKGfqh6ECriw
	 CVFJiNTdKIuC5Hri34vuYLWSd5n/Mz71bQTRQuHE8quH4TXvDsLNIxxCVP90SPYxt/Pc8
	 uaQGm3OOclgG5lU5snQ4xVP4FbDpX0C8m4Nm+tPX0nIJ1zno3m95gGVvljAjbPfgvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GFOVGNruKHT0YKo1tl7eqjCDom6aOavqPJV8Rb3Cr8w=;
	b=O39o9VyVyQqW4cyLlRuOWufx+B7aTJLRh3bcH90i/UHEZUp8YeiBRgasSk9URLrPC/1f
	 MKYDNQUxuoUUjeH2LpLKRgd3iyH6QJS7jooKNsv4pHhlNZJuGIrNu4yZ6jX2QSp4BXFEz
	 PS88urFXPmqYicdGRmZrXqK5v0TWMr9lfM6x+WBID01qYziTBMRUNaUNLN/VGwF/TN3rP
	 i+BvbtaLfSgavBU6wSgiXkUFxvH9yihZ6lRfkCJnF/ZvNQ9WEJtRAaoGWIjp8+PWDfKEL
	 5N4kCJzZ+EVOJONt0fYOSYvqKZzCF9WmGk5Zp7gxL2g/678a63djY2xUPrJrRrc+ZIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBeLXXLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C45E606A32E;
	Tue,  1 Dec 2026 20:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBeLXXLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1E51F00924;
	Tue,  1 Dec 2026 20:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157910;
	bh=GFOVGNruKHT0YKo1tl7eqjCDom6aOavqPJV8Rb3Cr8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lBeLXXLbd5MKy872HL/0rMqcwUVTdPqQmWGVBDkHVVY5EzsFydzGqnMwYwtV7i4CG
	 hhZgKoRlUOegaZ0qlzaIQzuHmLBNMm7OnS7SywKCGYTRVKbHh0tr3ip+NGyBxu5VsB
	 ivgrIedhUB3cFylUnrEB4KVghUhDMwz8agxAIXpDj/d4njIfq4pSPTorV6TfqrgcvV
	 2rMdSAGPDcwt+jmOFPb85jlOlV55BC2T8/tr8SmiKO+CDhwFxyeOXv2q0tcEmcp92W
	 v1LzS3tlTYxOlP9QZhawyhamgfmRSRy8SioBCDnxPU6/bC0BN0qdBQ+f8JgF3t74qp
	 TzlkyuoJqbi4w==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Neal Gompa <neal@gompa.dev>,
	Radu Rendec <radu@rendec.net>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-perf-users@vger.kernel.org
Subject: [PATCH 1/4] KVM: arm64: Track IRQ and FIQ exceptions separately
Date: Tue,  1 Dec 2026 12:44:59 -0800
Message-ID: <20261201204502.1813335-2-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201204502.1813335-1-oupton@kernel.org>
References: <20261201204502.1813335-1-oupton@kernel.org>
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

Use separate exception codes for IRQs and FIQs so KVM can apply an
FIQ-specific workaround on broken hardware.

Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/include/asm/kvm_asm.h        | 12 ++++++++----
 arch/arm64/kvm/arm.c                    |  2 +-
 arch/arm64/kvm/handle_exit.c            |  1 +
 arch/arm64/kvm/hyp/entry.S              |  6 ++++++
 arch/arm64/kvm/hyp/hyp-entry.S          |  6 +++++-
 arch/arm64/kvm/hyp/include/hyp/switch.h |  4 ++--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c      |  2 ++
 7 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_asm.h b/arch/arm64/include/asm/kvm_asm.h
index abda476e023d..6c9103e29e9e 100644
--- a/arch/arm64/include/asm/kvm_asm.h
+++ b/arch/arm64/include/asm/kvm_asm.h
@@ -12,15 +12,18 @@
 #include <asm/virt.h>
 #include <asm/sysreg.h>
 
-#define ARM_EXIT_WITH_SERROR_BIT  31
-#define ARM_EXCEPTION_CODE(x)	  ((x) & ~(1U << ARM_EXIT_WITH_SERROR_BIT))
-#define ARM_EXCEPTION_IS_TRAP(x)  (ARM_EXCEPTION_CODE((x)) == ARM_EXCEPTION_TRAP)
-#define ARM_SERROR_PENDING(x)	  !!((x) & (1U << ARM_EXIT_WITH_SERROR_BIT))
+#define ARM_EXIT_WITH_SERROR_BIT  	31
+#define ARM_EXCEPTION_CODE(x)	  	((x) & ~(1U << ARM_EXIT_WITH_SERROR_BIT))
+#define ARM_EXCEPTION_IS_TRAP(x)  	(ARM_EXCEPTION_CODE((x)) == ARM_EXCEPTION_TRAP)
+#define ARM_EXCEPTION_IS_INTERRUPT(x)	((ARM_EXCEPTION_CODE((x)) == ARM_EXCEPTION_IRQ) || \
+					 (ARM_EXCEPTION_CODE((x)) == ARM_EXCEPTION_FIQ))
+#define ARM_SERROR_PENDING(x)	  	!!((x) & (1U << ARM_EXIT_WITH_SERROR_BIT))
 
 #define ARM_EXCEPTION_IRQ	  0
 #define ARM_EXCEPTION_EL1_SERROR  1
 #define ARM_EXCEPTION_TRAP	  2
 #define ARM_EXCEPTION_IL	  3
+#define ARM_EXCEPTION_FIQ	  4
 /* The hyp-stub will return this for any kvm_call_hyp() call */
 #define ARM_EXCEPTION_HYP_GONE	  HVC_STUB_ERR
 
@@ -28,6 +31,7 @@
 	{ARM_EXCEPTION_IRQ,		"IRQ"		},	\
 	{ARM_EXCEPTION_EL1_SERROR, 	"SERROR"	},	\
 	{ARM_EXCEPTION_TRAP, 		"TRAP"		},	\
+	{ARM_EXCEPTION_FIQ,		"FIQ"		},	\
 	{ARM_EXCEPTION_HYP_GONE,	"HYP_GONE"	}
 
 /*
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b81202..a6123defd7e6 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1547,7 +1547,7 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		 * context synchronization event) is necessary to ensure that
 		 * pending interrupts are taken.
 		 */
-		if (ARM_EXCEPTION_CODE(ret) == ARM_EXCEPTION_IRQ) {
+		if (ARM_EXCEPTION_IS_INTERRUPT(ret)) {
 			local_irq_enable();
 			isb();
 			local_irq_disable();
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 9931192735d4..c0b5c6460ded 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -459,6 +459,7 @@ int handle_exit(struct kvm_vcpu *vcpu, int exception_index)
 
 	switch (exception_index) {
 	case ARM_EXCEPTION_IRQ:
+	case ARM_EXCEPTION_FIQ:
 		return 1;
 	case ARM_EXCEPTION_EL1_SERROR:
 		return 1;
diff --git a/arch/arm64/kvm/hyp/entry.S b/arch/arm64/kvm/hyp/entry.S
index 9709905f21b5..7d38bae49d31 100644
--- a/arch/arm64/kvm/hyp/entry.S
+++ b/arch/arm64/kvm/hyp/entry.S
@@ -48,7 +48,13 @@ alternative_else_nop_endif
 	// synchronization event so that callers don't need ISBs for anything
 	// that would usually be synchronized by the ERET.
 	isb
+
+	// Both a FIQ and IRQ could be pending. Arbitrarily give precedence
+	// to reporting a pending FIQ.
 	mov	x0, #ARM_EXCEPTION_IRQ
+	mov	x2, #ARM_EXCEPTION_FIQ
+	tst	x1, #ISR_EL1_F
+	csel	x0, x2, x0, ne
 	ret
 
 1:
diff --git a/arch/arm64/kvm/hyp/hyp-entry.S b/arch/arm64/kvm/hyp/hyp-entry.S
index 03f97d71984c..66fd9e78ad25 100644
--- a/arch/arm64/kvm/hyp/hyp-entry.S
+++ b/arch/arm64/kvm/hyp/hyp-entry.S
@@ -80,11 +80,15 @@ el1_trap:
 	b	__guest_exit
 
 el1_irq:
-el1_fiq:
 	get_vcpu_ptr	x1, x0
 	mov	x0, #ARM_EXCEPTION_IRQ
 	b	__guest_exit
 
+el1_fiq:
+	get_vcpu_ptr	x1, x0
+	mov	x0, #ARM_EXCEPTION_FIQ
+	b	__guest_exit
+
 el1_error:
 	get_vcpu_ptr	x1, x0
 	mov	x0, #ARM_EXCEPTION_EL1_SERROR
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index e0c55644224c..900515ac99cb 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -923,11 +923,11 @@ static inline void synchronize_vcpu_pstate(struct kvm_vcpu *vcpu)
 static inline bool __fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code,
 				      const exit_handler_fn *handlers)
 {
-	if (ARM_EXCEPTION_CODE(*exit_code) != ARM_EXCEPTION_IRQ)
+	if (!ARM_EXCEPTION_IS_INTERRUPT(*exit_code))
 		vcpu->arch.fault.esr_el2 = read_sysreg_el2(SYS_ESR);
 
 	if (ARM_SERROR_PENDING(*exit_code) &&
-	    ARM_EXCEPTION_CODE(*exit_code) != ARM_EXCEPTION_IRQ) {
+	    !ARM_EXCEPTION_IS_INTERRUPT(*exit_code)) {
 		u8 esr_ec = kvm_vcpu_trap_get_class(vcpu);
 
 		/*
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 179d7c8277b8..c12a0d68862f 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -732,6 +732,7 @@ static void flush_hyp_vcpu(struct pkvm_hyp_vcpu *hyp_vcpu)
 
 	switch (ARM_EXCEPTION_CODE(hyp_vcpu->exit_code)) {
 	case ARM_EXCEPTION_IRQ:
+	case ARM_EXCEPTION_FIQ:
 	case ARM_EXCEPTION_EL1_SERROR:
 	case ARM_EXCEPTION_IL:
 		break;
@@ -787,6 +788,7 @@ static void sync_hyp_vcpu(struct pkvm_hyp_vcpu *hyp_vcpu, u32 exit_reason)
 
 	switch (ARM_EXCEPTION_CODE(exit_reason)) {
 	case ARM_EXCEPTION_IRQ:
+	case ARM_EXCEPTION_FIQ:
 		break;
 	case ARM_EXCEPTION_TRAP:
 		/* SError pending: not handled at EL2, the guest replays it. */
-- 
2.47.3

