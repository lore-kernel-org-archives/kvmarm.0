Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621159;
	b=AHnjNH2VWNsaV0O03u8IwLOsIH30jxg5cxKsjG4Nqr07Jh4eOcVt0mTXgqjEVJ5UZNnQ
	 mSCNXu4ZuCtLkcSInTRQYFH/aTelbVfrPpAumtq9yQtrX7gU7NLs52jVaR4R05EPXIRrq
	 mnQOTF6v5nw4EKUqoJfnyqbdYGbRi9RQoDKtyhOCYwKUEAesbte4XLNIfWH8rHW8tPDxW
	 bHNfQM4HjF2udFtXbtkIO8h9jhbFAxhn1TmTrVBu+1y9quBR9mxeL9FvYudcq0+el9ORK
	 JVf2+WJkimy9mCcGqANwZv0GZN5g5VQpBgGxFit+pBDp4EZVslpSiNE5+DJgoHWYT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621159;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:In-Reply-To:X-CPGS-Detection:X-Drm-Type:
	 X-Msg-Generator:X-Msg-Type:X-Reply-Demand:Message-ID:Date:
	 X-CMS-MailID:Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:
	 CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=c3uy6E1SslCgBSaM4Fr6HM9VS3TRrvBpb35GuiGWcZY=;
	b=I5ztENSSsGxu/2IvQveV/brpsXtPd96Mc5NSMBFU1fDUR326HKhbEHzp7d2bZroh8acB
	 VopbWwWKsOHS+/KK4L6sd+gmt1oay/7OPau7erjqrSV6sFabBYx2RyvrmlkIAq7rldp2r
	 syz+MzS2lb55UOiY8uKwTKqKxiOAOK3+tryVUk7xoQaNLG8JYi7hs/E/8hafo5+LgHXYc
	 IQy8cp8LqcH4nqLa63rbGk1vHfop0CN6GZLi8OhbTWdGXzo0RsFZogW0wkXvI5rS7Kntq
	 AEyt0ZCNgvRvGhsDRetRnJ25RZdkhnkWWzSOot3huXoZqFI6ZRE0hCungpPzE9Uvolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Mjy7WhYn;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4830606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 08:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4830606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Mjy7WhYn
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261230085917epoutp0373c67d01990eb9f81bc76302d7bf1d03~1-Gmuv51j0888208882epoutp03n
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 08:59:17 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261230085917epoutp0373c67d01990eb9f81bc76302d7bf1d03~1-Gmuv51j0888208882epoutp03n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798621157;
	bh=c3uy6E1SslCgBSaM4Fr6HM9VS3TRrvBpb35GuiGWcZY=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=Mjy7WhYnwb4lffkoSAt/x9DFYQVyXGdE/4pVdkpuWvNnKVt2cU+rXIUUdy8JZ1Hqq
	 6zGsS+34nFabdg4y8Prbdi2XjnDaydvSD/3gKLYbzIxpWLO9C9oSFZg0fT/tbG5Tb8
	 NHq9EylQ6xN64pLZz0EFWLAE3Y4RlWgcyhXxM1hE=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas1p1.samsung.com (KnoxPortal) with ESMTPS id
	20261230085916epcas1p185a23ed29e51273c6c1248cb844eda71~1-GmAcXJR3079030790epcas1p1Y;
	Wed, 30 Dec 2026 08:59:16 +0000 (GMT)
Received: from epcas1p1.samsung.com (unknown [182.195.38.212]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jzkXM6ZBSz6B9mB; Wed, 30 Dec
	2026 08:59:15 +0000 (GMT)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH RFC 2/3] KVM: arm64: Run __kvm_init_el2_state() with the MMU
 on on hVHE CPU entry
Reply-To: dhyun.cha@samsung.com
Sender: =?UTF-8?B?7LCo64+Z7ZiE?= <dhyun.cha@samsung.com>
From: =?UTF-8?B?7LCo64+Z7ZiE?= <dhyun.cha@samsung.com>
To: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "maz@kernel.org"
	<maz@kernel.org>, "oupton@kernel.org" <oupton@kernel.org>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "catalin.marinas@arm.com"
	<catalin.marinas@arm.com>, "will@kernel.org" <will@kernel.org>,
	"mark.rutland@arm.com" <mark.rutland@arm.com>, "fuad.tabba@linux.dev"
	<fuad.tabba@linux.dev>, "joey.gouly@arm.com" <joey.gouly@arm.com>,
	"seiden@linux.ibm.com" <seiden@linux.ibm.com>, "suzuki.poulose@arm.com"
	<suzuki.poulose@arm.com>, "yuzenghui@huawei.com" <yuzenghui@huawei.com>,
	"qperret@google.com" <qperret@google.com>, =?UTF-8?B?7LCo64+Z7ZiE?=
	<dhyun.cha@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
In-Reply-To: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261230085915epcms1p2981f5054c7c5cae4fdde1ee0947860e3@epcms1p2>
Date: Wed, 30 Dec 2026 17:59:15 +0900
X-CMS-MailID: 20261230085915epcms1p2981f5054c7c5cae4fdde1ee0947860e3
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
References: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
	<CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>

From: Donghyun Cha <dhyun.cha@samsung.com>

The CPU_ON and CPU_SUSPEND entry path runs __kvm_init_el2_state() with the
MMU and the caches off, one instruction at a time from DRAM. It does not
need that, so enable the MMU first with ___kvm_hyp_init_hvhe_resume() and
run it from the hyp mapping through __kvm_init_el2_state_late().

init_el2_state resets VTTBR_EL2, which ___kvm_hyp_init_hvhe_resume() has
already set from the init params, so keep it in a register across the call
and write it back. SCTLR_EL2 is left out of the late variant since
__init_el2_sctlr would turn the MMU back off.

Assisted-by: LLM
Signed-off-by: Donghyun Cha <dhyun.cha@samsung.com>
---
 arch/arm64/include/asm/el2_setup.h |  8 ++++++++
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 26 +++++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/el2_setup.h b/arch/arm64/include/asm/el2_setup.h
index 12a500181291..4b419edd606e 100644
--- a/arch/arm64/include/asm/el2_setup.h
+++ b/arch/arm64/include/asm/el2_setup.h
@@ -464,6 +464,14 @@
  */
 .macro init_el2_state
 	__init_el2_sctlr
+	__init_el2_state_no_sctlr
+.endm
+
+/*
+ * Same as init_el2_state, but leaves SCTLR_EL2 alone for callers that run with
+ * the MMU on.
+ */
+.macro __init_el2_state_no_sctlr
 	__init_el2_hcrx
 	__init_el2_timers
 	__init_el2_debug
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
index 318598e41f3a..d7c3245b57ce 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
@@ -226,11 +226,24 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 	b.eq	.Lhyp_init_cpu_nvhe
 
 	msr_hcr_el2 x0
-	bl	__kvm_init_el2_state
+
+	/*
+	 * Run __kvm_init_el2_state() with the MMU and the caches on. It
+	 * overwrites VTTBR_EL2, which ___kvm_hyp_init_hvhe_resume() sets from
+	 * the init params, so keep the value in x24 (free on this path) and
+	 * write it back afterwards.
+	 */
+	ldr	x24, [x28, #NVHE_INIT_VTTBR]
 
 	/* Enable MMU, set vectors and stack. */
 	mov	x0, x28
 	bl	___kvm_hyp_init_hvhe_resume	// Clobbers x0..x2
+
+	/* The init code reads hyp data, so run it from the hyp mapping. */
+	ldr	x1, =__kvm_init_el2_state_late
+	blr	x1				// Clobbers x0..x2
+
+	msr	vttbr_el2, x24
 	b	.Lhyp_init_cpu_leave
 
 .Lhyp_init_cpu_nvhe:
@@ -336,3 +349,14 @@ alternative_else_nop_endif
 SYM_FUNC_END(__pkvm_init_switch_pgd)
 
 	.popsection
+
+/*
+ * Same as __kvm_init_el2_state(), for callers that run with the MMU on from
+ * the hyp mapping. SCTLR_EL2 is left alone, as __init_el2_sctlr writes
+ * INIT_SCTLR_EL2_MMU_OFF.
+ */
+SYM_FUNC_START_LOCAL(__kvm_init_el2_state_late)
+	__init_el2_state_no_sctlr		// Clobbers x0..x2
+	finalise_el2_state
+	ret
+SYM_FUNC_END(__kvm_init_el2_state_late)
-- 
2.34.1

