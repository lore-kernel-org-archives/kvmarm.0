Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621090;
	b=vpPFw0nfgHpWYOb848ZWVnwxxdUOpX+5oT4U4J7+FF9vN8JrqODGRnkmR20ojGX5rpJk
	 gHvFj/IxTKlT2MDAATuTgI3yB1D1ZHVn53AbhxfeBFfsuM7W174Q7uUqBlb7bEScZZcVv
	 z2OOI2xGbuMUBgUF8H6w3JqSVmzHD3vZaCuMUV/+ckjCeJFnwMKiCW7AvstsDMZMjmaQy
	 0Zv1YXNdQiw0Opo8IBkqGmIGtMnx2FKmI0SmytCRZKH/OUehO8zCv//lVcAcOvdTPzYT0
	 yYSQqt0nau3ahPHU/zP52B1d7Se/NXWSROJnuHMapWrDWOH80xeagM8oT7lyfVchNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621090;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:In-Reply-To:X-CPGS-Detection:X-Drm-Type:
	 X-Msg-Generator:X-Msg-Type:X-Reply-Demand:Message-ID:Date:
	 X-CMS-MailID:Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:
	 CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=2kuWFraWNxDAUy32QzNv0Y9JPsaB5AM7SiSbdk1FOXM=;
	b=d0u2/ZqElnIkIfBHXpeC1NLQeu6f3VryR4YTGT7GiDkZ815leZ9VjbXmqHzACsOUOQNZ
	 uTGvK1yUgDPZZoh4Mxcuza23LT9GqY3RzMr4Wc6wdTKlX+zzBtuIuBZ12f/Q8gaHsGcFU
	 ot+ojpFvrHGqmJfGZeIzqnC6kaVGN1OgX4PPSVmS/yEJbyxZc0y/bJzih/Yo2rFUYFmsW
	 9aMlKgDkjerJS0TqEfkokKZ5jLwiUrJcbeS7xZaFwZkgIsADLtkez8ENxgb2m74kN+iHD
	 C2jTTOZ8ojGnbFpkHyn8rlsh5pRX8bXxzhe/rhnVHi6bkvFTX07A6IJhPm4PYAsV+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=NPCjAu8t;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE10606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 08:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=NPCjAu8t
Received: from epcas1p1.samsung.com (unknown [182.195.41.45])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261230085801epoutp030eb862a3a154056a1397b763eed310a7~1-FgwNSgX0888008880epoutp03W
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 08:58:01 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261230085801epoutp030eb862a3a154056a1397b763eed310a7~1-FgwNSgX0888008880epoutp03W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798621081;
	bh=2kuWFraWNxDAUy32QzNv0Y9JPsaB5AM7SiSbdk1FOXM=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=NPCjAu8tFMoq2c8ta3u25bBUMH3WVLiLTyY+PnOkcTZPn20f+osWZC3qVQ/6R4jyL
	 Qfm5iLWTrRcmS9J8fncRD/CIvu0riaJ3uK8UA2ocVt0h9KKgLHoYAXxaLWAlVmSzzw
	 n88rQDgJo4C2nmnlEBrmB7J/SHfUT7x95sg5Wy6A=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas1p2.samsung.com (KnoxPortal) with ESMTPS id
	20261230085801epcas1p29b6a429a342979f2ffa0f97a9872513f~1-FgEnu8z2999129991epcas1p2H;
	Wed, 30 Dec 2026 08:58:01 +0000 (GMT)
Received: from epcas1p2.samsung.com (unknown [182.195.38.205]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jzkVw5ly9z2SSKX; Wed, 30 Dec
	2026 08:58:00 +0000 (GMT)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH RFC 1/3] KVM: arm64: Skip the hVHE replay on CPU_ON and
 CPU_SUSPEND entry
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
Message-ID: <20261230085800epcms1p29d209a0db5ae2eb7c1df310b6ae5c1aa@epcms1p2>
Date: Wed, 30 Dec 2026 17:58:00 +0900
X-CMS-MailID: 20261230085800epcms1p29d209a0db5ae2eb7c1df310b6ae5c1aa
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

On a hVHE system the CPU entry path runs __kvm_init_el2_state() with
HCR_EL2.E2H clear, and ___kvm_hyp_init() then replays it once the E2H bit
has been written, so that the EL2 state is set up twice with the MMU and
the caches off.

The init params already say whether the host runs as hVHE. Use that to set
E2H before the first run and enter a variant of ___kvm_hyp_init() that
skips the replay, so that __kvm_init_el2_state() runs once. This also
avoids probing the CPU for VHE-only support on this path. nVHE keeps the
existing sequence.

Assisted-by: LLM
Signed-off-by: Donghyun Cha <dhyun.cha@samsung.com>
---
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 42 ++++++++++++++++++++++++++++--
 1 file changed, 40 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
index 49127e03cf93..318598e41f3a 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
@@ -104,7 +104,7 @@ SYM_CODE_START_LOCAL(___kvm_hyp_init)
 
 	mov	x2, #HCR_EL2_E2H
 	and	x2, x1, x2
-	cbz	x2, 1f
+	cbz	x2, .Lhyp_init_after_replay
 
 	/*
 	 * hVHE: Replay the EL2 setup to account for the E2H bit
@@ -120,7 +120,7 @@ SYM_CODE_START_LOCAL(___kvm_hyp_init)
 	mrs	lr, far_el2
 	mrs	x0, tpidr_el2
 
-1:
+.Lhyp_init_after_replay:
 	ldr	x1, [x0, #NVHE_INIT_TPIDR_EL2]
 	msr	tpidr_el2, x1
 
@@ -170,6 +170,23 @@ alternative_else_nop_endif
 	ret
 SYM_CODE_END(___kvm_hyp_init)
 
+/*
+ * Same as ___kvm_hyp_init, for a CPU whose __kvm_init_el2_state() already ran
+ * with HCR_EL2.E2H set. The hVHE replay is not needed.
+ */
+SYM_CODE_START_LOCAL(___kvm_hyp_init_hvhe_resume)
+	ldr	x1, [x0, #NVHE_INIT_STACK_HYP_VA]
+	mov	sp, x1
+
+	ldr	x1, [x0, #NVHE_INIT_MAIR_EL2]
+	msr	mair_el2, x1
+
+	ldr	x1, [x0, #NVHE_INIT_HCR_EL2]
+	msr_hcr_el2 x1
+
+	b	.Lhyp_init_after_replay
+SYM_CODE_END(___kvm_hyp_init_hvhe_resume)
+
 /*
  * PSCI CPU_ON entry point
  *
@@ -197,6 +214,26 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 
 	msr	SPsel, #1			// We want to use SP_EL2
 
+	/*
+	 * On a hVHE system E2H must be set before running
+	 * __kvm_init_el2_state(), or the replay in ___kvm_hyp_init() is needed.
+	 * The init params already tell whether this is hVHE, so use them
+	 * instead of probing the CPU.
+	 */
+	ldr	x1, [x28, #NVHE_INIT_HCR_EL2]
+	mov	x0, #HCR_EL2_E2H
+	tst	x1, x0
+	b.eq	.Lhyp_init_cpu_nvhe
+
+	msr_hcr_el2 x0
+	bl	__kvm_init_el2_state
+
+	/* Enable MMU, set vectors and stack. */
+	mov	x0, x28
+	bl	___kvm_hyp_init_hvhe_resume	// Clobbers x0..x2
+	b	.Lhyp_init_cpu_leave
+
+.Lhyp_init_cpu_nvhe:
 	init_el2_hcr	0
 
 	bl	__kvm_init_el2_state
@@ -205,6 +242,7 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 	mov	x0, x28
 	bl	___kvm_hyp_init			// Clobbers x0..x2
 
+.Lhyp_init_cpu_leave:
 	/* Leave idmap -- using BLR is OK, LR is restored from host context */
 	blr	x29
 
-- 
2.34.1

