Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620944;
	b=ZKb+xu1HMKVa2nf/o2IeY+m6CPvsRNnBtnDVdO4dNRFm2RkRadvRDvZY6dinIGmhOAYb
	 HycI0lUwsmVsJdhTQyK4kxe9F6n8hqVMRpcTvn22o+GaQ5JAMT/2Yn/y3mqHSKegrXpJL
	 sbm0y6JGJlQ3Z8YWAeOeq8o9+nBtxJZfJKebi064ch8HoMcjRjGD8FK9c+rVXQJDlqe+x
	 Ei1lo68IezOnl0kIhma8FLnke2w1ipoMcqz3ruCzHssAbsROEbK+mmukdMSIDlPqSsQDE
	 nlyUZFBX1as1H9dt+pNHWriO2tGYo+Gpy9b765FVApx9XloYnV+uMd3mfg+pYefpgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620944;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:X-CPGS-Detection:X-Drm-Type:X-Msg-Generator:
	 X-Msg-Type:X-Reply-Demand:Message-ID:Date:X-CMS-MailID:
	 Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=qE2cHVWpRhUxOlG/71mdVY0RCY9IH45nh/4wCf8Tptk=;
	b=D8zXApSRI3g2Fboq5mEG7QPTlDgqjE063NJHJgYdqkDqThuLMPJ2Mfu7C6XlhxPwYUIf
	 CFvVQpB5YBWGmIsNsUfDKoRxEiAmPQOYKJOu8OaPsw9yFapqJXvrvDi/WizNJNWt0CXF0
	 HZjTj4MtUEjXiz60WuOzgJYsnvIFCeUwlUxkIvmwG5PleX/KBdshNvXaghLomUxsUY1jJ
	 oGoBH+o0JVv2WbLG2yRy7BI+lj1BTDZjRB+NREm1Z6TRUMXEteg4VgcTJ/3veeRhMAL+I
	 URGx4AIaYy3fwSHbq2zVIHb9m4/OigNxKqcajlRC/RfXMH17RPEtqV2NKQ3ErAj5vSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PwruzxdP;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B39606A686
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 08:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B39606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PwruzxdP
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261230085534epoutp012f26d5e0843765d8bd8f7bed441ceaf2~1-DXbhXeP0416004160epoutp01q
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 08:55:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261230085534epoutp012f26d5e0843765d8bd8f7bed441ceaf2~1-DXbhXeP0416004160epoutp01q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798620934;
	bh=qE2cHVWpRhUxOlG/71mdVY0RCY9IH45nh/4wCf8Tptk=;
	h=Subject:Reply-To:From:To:CC:Date:References:From;
	b=PwruzxdPz/mG274fhJsbRDlVgjIO/Bz0rRTF5oiXUgpVeuIa+X1nRP1s9WHO0BVmn
	 onIaSEoT/qLtuO0lnCbZFYzbCUT5mtLY4qje2t1/Pi+5n/tEJt6Ea1PG/4EIcOpUep
	 KUceFWnMxD40kvs/D5dDVIwAPC+0AwTh9zBHIvd4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas1p3.samsung.com (KnoxPortal) with ESMTPS id
	20261230085533epcas1p385f47b557d4b3535aad871ef965669ad~1-DWz4RGL3145831458epcas1p3_;
	Wed, 30 Dec 2026 08:55:33 +0000 (GMT)
Received: from epcas1p1.samsung.com (unknown [182.195.38.207]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jzkS52Y4rz3hhT9; Wed, 30 Dec
	2026 08:55:33 +0000 (GMT)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH RFC 0/3] KVM: arm64: Speed up the hVHE CPU_ON/CPU_SUSPEND
 entry path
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
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
Date: Wed, 30 Dec 2026 17:55:32 +0900
X-CMS-MailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
References: <CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>

When a CPU enters pKVM through CPU_ON or through a deep CPU_SUSPEND, EL2 starts
with the MMU and the caches off, as PSCI requires. On a hVHE system the entry
path then runs __kvm_init_el2_state() twice in that state: once with
HCR_EL2.E2H clear, and once more as a "replay" in ___kvm_hyp_init() after the
E2H bit has been written. Each run is a long sequence of system register
accesses executed one instruction at a time from DRAM.

This RFC has three small changes, mainly for the hVHE case:

 1. Use the E2H bit of the init params to tell hVHE from nVHE, set E2H before
    the first run and skip the replay, so that __kvm_init_el2_state() runs
    once. nVHE keeps the existing sequence.
 2. Turn the MMU and the caches on first and run __kvm_init_el2_state() from
    the hyp mapping, with VTTBR_EL2 saved and restored around it since
    init_el2_state resets it.
 3. Enable the EL2 I-cache at the start of the entry path, as it does not
    depend on the MMU.

Results: on an arm64 SoC running an Android based kernel, fewer instructions
are executed in the NS-EL2 part of a CPU_SUSPEND wakeup with these changes,
and that part takes less time.

Open questions:
 - Is it safe to rely on the I-cache holding no stale lines at this point, or
   should an IC IALLU precede enabling it?
 - Is it acceptable to rely on the E2H bit of kvm_nvhe_init_params->hcr_el2
   to decide hVHE here?
 - Running init_el2_state with the MMU on changes the order of the entry
   path. Is there anything in init_el2_state that must run with the MMU off?

Testing: built arm64 defconfig with clang and booted on QEMU (virt,
virtualization=on, gic-version=3, -cpu max, 4 CPUs) as protected hVHE and as
protected nVHE. In both modes, 20 rounds of offlining and onlining CPU1-3
passed, which takes the CPU_ON entry path. QEMU does not model the caches, so
this says nothing about the cache related safety of patches 2 and 3. The
power-down CPU_SUSPEND resume path was not exercised on this tree, as QEMU's
PSCI does not power the CPU down.

Variants of these changes for an Android 7.3 based kernel were also run on real
arm64 hardware, where the system booted and suspend/resume worked. They differ
from this series: patch 1 there assumes hVHE instead of checking the init
params, and patch 2 also preserves Android specific register state.
The series is based on v7.4-rc5.

Donghyun Cha (3):
  KVM: arm64: Skip the hVHE replay on CPU_ON and CPU_SUSPEND entry
  KVM: arm64: Run __kvm_init_el2_state() with the MMU on on hVHE CPU
    entry
  KVM: arm64: Enable the EL2 I-cache early on CPU entry

 arch/arm64/include/asm/el2_setup.h |  8 ++++
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 75 +++++++++++++++++++++++++++++-
 2 files changed, 81 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.34.1

