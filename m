Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996613;
	b=D4sTrxB2iqVmbGHpeNCJx8U4C91aI43nyodhXYnlav1d0FB5xg2iX/6/ASR8Ex7bRTS4
	 7yRhA746Z87Ug5WPcY1SBBjyclC1RqXMRmEdqrdV8i78gvdYTt/rh8x6KradJCqHeKSny
	 ZwslQWUuQQKJ9yfMwjaHS6gTkwXc+hliG5ebA8l9+9ud1ZTVIVNQ6IZ91sQYhsbKuRJUa
	 ixyCg0UQqGCuezN9myPhesY+ZWgcGgXX140iRH2Ec6Tcw6G4z4ZznzQrbu2CE8hjVZwST
	 rl5rOLf5VNOZUWfgJ1lysl6QRC0LzqRD7S4qMIyVU+Pa2lHW91NR6+bTWLiC3ClUvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996613;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=R3OSlxB+pSY/txeLF9Wkkm3MrCglapim/UOliOKDseU=;
	b=gbO/Ce8FUOG6vGcggGwhYyas6sn+GKPhNluzsaTEvwgVRiODYEsoKUSQ325FDGmm1Q7S
	 VmVSOyfXfhBa+fleUr24PKTB3TCaHu+Hq9WP3Mhb1bnhWAuSXhpijme+m88jM8BpVuj3C
	 2TkRTmo9kgpxQ6lZ7SVczvP5mvjoQvRg+quZdR4Wq3Ucniq8qcaJQ/rbsuKdjLmbYLHvJ
	 bXinzs7N1R3wLDTVFklSdv9U7k2iM4A7qhsFD36tG2bYGQYMUK6d0mGfkaySYh3nYQnEP
	 S4dPkVIzgw2uHaP3tJBVI1yGzeox82aHa/J9/agXMDDEA0soKqs848OZchK2LORHZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wWITznD4;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59E7606A334
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59E7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wWITznD4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=R3OSlxB+pSY/txeLF9Wkkm3MrCglapim/UOliOKDseU=;
	b=wWITznD4XDW5XsVVCkeAu6faa48dO16Sso7szgNj55gB7ObLB8Pim1WRDyONpFiI9zcpNNbvf
	vKdDwVc7sb42KG4FmHxnXQ14L3c8/0raGljEAGyEvnMHRzBUK7tZENUW4nFLhQemIyYU32ySu/h
	iOm/nMYMmiTPU/IVI4LyWVU=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvHWm42g6zmVCj;
	Wed, 23 Dec 2026 11:28:20 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 039C140561;
	Wed, 23 Dec 2026 11:30:04 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:01 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 01/86] KVM: arm64: pvm: Add a static key for PVM mode
Date: Wed, 23 Dec 2026 11:28:09 +0800
Message-ID: <20261223032939.2588-2-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

Pagetable-based Virtual Machine (PVM) lets an arm64 host run an
AArch64 guest without a usable EL2. The host kernel runs at EL1.
Both the guest kernel and its userspace execute at physical EL0.

An nVHE host kernel also runs at EL1. It can issue a hypercall to EL2,
whereas a PVM host must call the host implementation directly. Add an
initially disabled static key and an is_pvm_mode() helper so KVM can
select the call path. The helper returns false in nVHE hypervisor code.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/virt.h |  9 +++++++++
 arch/arm64/kvm/Makefile       |  2 ++
 arch/arm64/kvm/pvm/pvm.c      | 11 +++++++++++
 3 files changed, 22 insertions(+)
 create mode 100644 arch/arm64/kvm/pvm/pvm.c

diff --git a/arch/arm64/include/asm/virt.h b/arch/arm64/include/asm/virt.h
index b546703c3ab9..9631fd16662c 100644
--- a/arch/arm64/include/asm/virt.h
+++ b/arch/arm64/include/asm/virt.h
@@ -87,6 +87,7 @@ void __hyp_reset_vectors(void);
 bool is_kvm_arm_initialised(void);
 
 DECLARE_STATIC_KEY_FALSE(kvm_protected_mode_initialized);
+DECLARE_STATIC_KEY_FALSE(kvm_pvm_is_available);
 
 static inline bool is_pkvm_initialized(void)
 {
@@ -175,6 +176,14 @@ static inline bool is_hyp_nvhe(void)
 	return is_hyp_mode_available() && !is_kernel_in_hyp_mode();
 }
 
+static __always_inline bool is_pvm_mode(void)
+{
+	if (is_nvhe_hyp_code())
+		return false;
+
+	return static_branch_likely(&kvm_pvm_is_available);
+}
+
 #endif /* __ASSEMBLER__ */
 
 #endif /* ! __ASM__VIRT_H */
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 7aaeeb84e788..eedee13f4bcb 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -27,6 +27,8 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic/vgic-v5.o vgic/vgic-v5-tables.o vgic/vgic-irs-v5.o \
 	 vgic-sys-reg-v5.o
 
+kvm-y += pvm/pvm.o
+
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
 kvm-$(CONFIG_PTDUMP_STAGE2_DEBUGFS) += ptdump.o
diff --git a/arch/arm64/kvm/pvm/pvm.c b/arch/arm64/kvm/pvm/pvm.c
new file mode 100644
index 000000000000..302b20b2ff58
--- /dev/null
+++ b/arch/arm64/kvm/pvm/pvm.c
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+
+#include <asm/virt.h>
+
+DEFINE_STATIC_KEY_FALSE(kvm_pvm_is_available);
