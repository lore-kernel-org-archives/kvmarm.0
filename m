Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621219;
	b=ibaD7bbBn2dP5tsy0PjwUO4JWWzrTzwC2iLq9CjmCPiKmtFIhzmJJa+mnNvCQM17MjsG
	 oVDQegcjuG82SZYBsgEfseskdfcw7vbWv9lh/+YrUnZNZOxOkB4TpuvaJQK94EhZmOaWQ
	 Egt5nXGwuOHjuTJlYUljqHl2i3N0cRhdI5nvoDiAr4ayDv7sT5D+BLMkT/qS0dIGjEuMe
	 h9kzxvL/YaXhLZmcHS27xB/o2a3k8ZLUldjC1v+koIy7PLEoHkMJNB7iYSFJsSMV1/I99
	 bKFmEPz4+SkhanP782oLSk4hNlgiu+dfvVWTtcsxIcFovn4nHQVd7mrruTyqRMWiwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621219;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:In-Reply-To:X-CPGS-Detection:X-Drm-Type:
	 X-Msg-Generator:X-Msg-Type:X-Reply-Demand:Message-ID:Date:
	 X-CMS-MailID:Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:
	 CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=x3XfGeZg5yuFqY0yfLhQRDVBwvXwVuEpUJpohDCc0ZI=;
	b=2lTB1n5KPh9AWEK3FV0G8juDoVsK9onpWLOx5a8mQTejCvebtpGgC2L3H9Fp2Odw627T
	 rFnJ27kV/Vo7TdQzu++lrJueSZs4OPY8J2eqa9Wy709z6HNABn10zXRONV74pTRHAtUn/
	 kdMN9IzbG8ZcJWIeh4l+C3+DviiV0W0a8Rf98LB44ECgBrskUgsSMQIKxko1309jze0Pu
	 0DzOqO5+qznLTDcXLcD8WCoPRH1v9MjxNRQNFTeO8YK2XposFpwmBTgFVY3mmY2+TlPj9
	 0oRhKhTHoeYY5YgrAQEFjBvnlIXcSUJuGJFZ5CxAzGAqF9qthjsj5+kzG6M9n4sYQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=iREWyh7w;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042E1606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=iREWyh7w
Received: from epcas1p1.samsung.com (unknown [182.195.41.45])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261230090011epoutp040286e9c24b10dea0da3f3900f9b867e8~1-HZJ9mTx0832808328epoutp04U
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:00:11 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261230090011epoutp040286e9c24b10dea0da3f3900f9b867e8~1-HZJ9mTx0832808328epoutp04U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798621211;
	bh=x3XfGeZg5yuFqY0yfLhQRDVBwvXwVuEpUJpohDCc0ZI=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=iREWyh7wq0DYvhXy9nNFfetLjt3uhLPCRvlBnjNBTHVx1GRY5K9YiH8qrgsNXLHp0
	 lrDHaPo/L93aA79HQTmx6LR9bmUZ9k7oWVxTI8l8Wu+FqdD1rCaWLosey2mzX7KwZQ
	 T/hjS6ndQG1iwmJp7e3GgqafaJShmd1D8NCj2y1U=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas1p1.samsung.com (KnoxPortal) with ESMTPS id
	20261230090010epcas1p1336890dc5418b2134230b30c1a766571~1-HYMw04Z2137421374epcas1p1I;
	Wed, 30 Dec 2026 09:00:10 +0000 (GMT)
Received: from epcas1p2.samsung.com (unknown [182.195.38.207]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jzkYP5jlCz3hhTH; Wed, 30 Dec
	2026 09:00:09 +0000 (GMT)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH RFC 3/3] KVM: arm64: Enable the EL2 I-cache early on CPU
 entry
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
Message-ID: <20261230090009epcms1p5a14f25fcebfeee773979b116a2d14e9b@epcms1p5>
Date: Wed, 30 Dec 2026 18:00:09 +0900
X-CMS-MailID: 20261230090009epcms1p5a14f25fcebfeee773979b116a2d14e9b
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
References: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
	<CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p5>

From: Donghyun Cha <dhyun.cha@samsung.com>

CPU_ON and CPU_SUSPEND enter EL2 with the MMU off, and the I-cache stays
disabled until ___kvm_hyp_init() turns it on together with the MMU. The
I-cache does not depend on the MMU, so enable it as soon as the CPU has
been checked to be at EL2.

On the hVHE path nothing rewrites SCTLR_EL2 before the MMU is enabled, so
the I-cache stays on. On nVHE, init_el2_state still resets SCTLR_EL2 and
turns it off again.

Assisted-by: LLM
Signed-off-by: Donghyun Cha <dhyun.cha@samsung.com>
---
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
index d7c3245b57ce..0ab97ec9b0dc 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
@@ -214,6 +214,15 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 
 	msr	SPsel, #1			// We want to use SP_EL2
 
+	/*
+	 * The I-cache does not need the MMU, so turn it on for the rest of the
+	 * MMU-off part of this path.
+	 */
+	mrs	x0, sctlr_el2
+	orr	x0, x0, #SCTLR_ELx_I
+	msr	sctlr_el2, x0
+	isb
+
 	/*
 	 * On a hVHE system E2H must be set before running
 	 * __kvm_init_el2_state(), or the replay in ___kvm_hyp_init() is needed.
-- 
2.34.1

