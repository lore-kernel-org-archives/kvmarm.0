Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996735;
	b=gH0oyqyG5HC4VrUfvh41EJi8Ik8gRYtBiOCFpMxzQthl8kQZMzEySBiwxToPe8bzIiFF
	 FDqDpMvpIb3ZMxw+r7viOAzW/oxWhV+9TGxea3KO6bw/5HoAHJonj4NZlzVU74qcxLSCl
	 8s7Uz6ch3GM4ewXi+ypJoz6qzJ08BtOVacemCqW7goOqFsQg4PV/RfQZkhzmfd7p/LnEn
	 4nT3Y5rHwdCLQ1UC5JF3AYsCK+BnMK+TL8jVGQb5I2a4uCvSJvXqDQzNw+fW5/ucAyfAf
	 McsTMqNw9WgvU+5gCjpYhyK2GNs/aS8jnOMthJ5L6IUg2fWfcGH6+y8h/OOjCXf3nWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996735;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+0kFc1uH72QcY8B53CzMX2EokDYNIFryAoqfTwIsuKM=;
	b=aqXcIz8d2ND16oeonggNuCtV4rXDE60Ry6nBx0c0nvjw7SDF5/Ex3QumwpBlOFYped8j
	 DY2vey37prUP+ucSbyfzjisNhn6o8IUjztryktOBpILVV1Dq/tHMyGMKpR8rSq7B8XXsj
	 1QsR23mT7vKMamxCBKXgTPpkUqeP0fu5OtyfYzHFcei6Z1nJEFv9F0qNAg2larWNFt521
	 K3pvBGuiHi1MxCz3bQ9Wu2MiV/oaQ0TTc97Q8/Iqv+hBdpFfB8NmmWd6a5P8hD0nK1vXP
	 8bCLEIpSFUGbMDpY/zjeK/ZUPLMCBQGHh/wIZtenLHY7LHVlH2KY8fMZnQmtBLcdMMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="BrFL/5Cv";
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35C5606A687
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35C5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BrFL/5Cv
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+0kFc1uH72QcY8B53CzMX2EokDYNIFryAoqfTwIsuKM=;
	b=BrFL/5Cv14OBccgIs75dx0egXuSA1LqqhAS8DnQtK7YCD+sc1QtT1g0OjsCcBymyu27KrV8lU
	V9nn7xiexe8LziPAd2akFOkc2gO4x9YHO2gzUUABcPojWVzt9j4+P7raFTtA0kDv58cc/f0W+rx
	YoUDVFVr3mJTTFiQcAl56uk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZN3Jw5z1K99M;
	Wed, 23 Dec 2026 11:30:36 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id ECE4140586;
	Wed, 23 Dec 2026 11:32:12 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:10 +0800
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
Subject: [RFC PATCH 59/86] KVM: arm64: pvm: Emulate basic EL1 TLBI operations
Date: Wed, 23 Dec 2026 11:29:07 +0800
Message-ID: <20261223032939.2588-60-jiangkunkun@huawei.com>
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

After a guest page table update, invalidating the hardware TLB alone
would allow stale shadow mappings to refill it. Handle the local and
Inner Shareable forms of the base EL1 TLBI instructions by discarding
the guest's user and kernel shadows and their cached translations.

The architecture allows a TLBI operation to invalidate additional
unlocked TLB entries (Arm ARM, R_KKDKL).

Preserve the identity mappings used with the guest MMU off, as they
do not depend on the guest page tables.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/insn.h |  1 +
 arch/arm64/kvm/Makefile       |  2 +-
 arch/arm64/kvm/handle_exit.c  |  7 +++++++
 arch/arm64/kvm/pvm/mmu.c      | 19 +++++++++++++++----
 arch/arm64/kvm/pvm/mmu.h      |  1 +
 arch/arm64/kvm/pvm/tlbi.c     | 34 ++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/tlbi.h     | 23 +++++++++++++++++++++++
 7 files changed, 82 insertions(+), 5 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/tlbi.c
 create mode 100644 arch/arm64/kvm/pvm/tlbi.h

diff --git a/arch/arm64/include/asm/insn.h b/arch/arm64/include/asm/insn.h
index 1bfcf0edb939..6a9255897722 100644
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@ -453,6 +453,7 @@ __AARCH64_INSN_FUNCS(clrex,	0xFFFFF0FF, 0xD503305F)
 __AARCH64_INSN_FUNCS(ssbb,	0xFFFFFFFF, 0xD503309F)
 __AARCH64_INSN_FUNCS(pssbb,	0xFFFFFFFF, 0xD503349F)
 __AARCH64_INSN_FUNCS(bti,	0xFFFFFF3F, 0xD503241f)
+__AARCH64_INSN_FUNCS(tlbi,	0xFFF8E000, 0xD5088000)
 
 #undef	__AARCH64_INSN_FUNCS
 
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 5478bcd9597d..cac942053ba4 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -28,7 +28,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic-sys-reg-v5.o
 
 kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
-	 pvm/mmu.o pvm/walk.o
+	 pvm/mmu.o pvm/walk.o pvm/tlbi.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 5bbc61837b30..4ad8cb0c16ba 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -25,6 +25,7 @@
 
 #include <kvm/arm_hypercalls.h>
 #include <pvm/pvm.h>
+#include <pvm/tlbi.h>
 
 #define CREATE_TRACE_POINTS
 #include "trace_handle_exit.h"
@@ -296,6 +297,12 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
+	if (aarch64_insn_is_tlbi(insn)) {
+		ret = kvm_pvm_emulate_tlbi(vcpu, insn);
+		if (ret)
+			return ret;
+	}
+
 	if (aarch64_insn_is_mrs(insn) || aarch64_insn_is_msr_reg(insn) ||
 	    aarch64_insn_is_msr_imm(insn) || aarch64_insn_is_sys(insn))
 		return kvm_pvm_emulate_sysreg(vcpu, insn);
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 5e749ee10974..d624b2c1150e 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -607,7 +607,7 @@ void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu)
 	write_unlock(&vcpu->kvm->mmu_lock);
 }
 
-void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
+static void pvm_unmap(struct kvm *kvm, bool identity, bool may_block)
 {
 	struct kvm_arch *arch = &kvm->arch;
 	size_t i;
@@ -642,9 +642,20 @@ void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
 		pvm_unmap_mmu(mmu, may_block);
 		pvm_put_mmu(mmu);
 	}
-	kvm_stage2_unmap_range(&kvm->arch.mmu, 0,
-			   min_t(u64, kvm_phys_size(&kvm->arch.mmu),
-				 PVM_SHADOW_S1_KERNEL_BASE), may_block);
+	if (identity)
+		kvm_stage2_unmap_range(&kvm->arch.mmu, 0,
+				   min_t(u64, kvm_phys_size(&kvm->arch.mmu),
+					 PVM_SHADOW_S1_KERNEL_BASE), may_block);
 	arch->invalidate_seq++;
 	arch->invalidating--;
 }
+
+void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
+{
+	pvm_unmap(kvm, true, may_block);
+}
+
+void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block)
+{
+	pvm_unmap(kvm, false, may_block);
+}
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index e816e4073e63..071444104d9f 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -103,6 +103,7 @@ int kvm_pvm_init_mmu(struct kvm *kvm);
 int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
+void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
 				  unsigned long walk_seq);
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
new file mode 100644
index 000000000000..05d6b1a9f290
--- /dev/null
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+
+#include <asm/insn.h>
+#include <asm/kvm_emulate.h>
+#include <asm/virt.h>
+
+#include "mmu.h"
+#include "tlbi.h"
+
+int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
+{
+	u32 crm = sys_reg_CRm(insn);
+	u32 op2 = sys_reg_Op2(insn);
+
+	/* Base EL1 operations; range and OS extensions are not advertised. */
+	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu) ||
+	    !aarch64_insn_is_tlbi(insn) || sys_reg_Op1(insn) != 0 ||
+	    sys_reg_CRn(insn) != 8 || (crm != 3 && crm != 7) ||
+	    !(op2 <= 3 || op2 == 5 || op2 == 7))
+		return 0;
+
+	/* Discard software translations too, or hardware can refill stale data. */
+	write_lock(&vcpu->kvm->mmu_lock);
+	kvm_pvm_unmap_shadows(vcpu->kvm, true);
+	write_unlock(&vcpu->kvm->mmu_lock);
+	kvm_incr_pc(vcpu);
+	return 1;
+}
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
new file mode 100644
index 000000000000..614f5494b347
--- /dev/null
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#ifndef __ARM64_KVM_PVM_TLBI_H__
+#define __ARM64_KVM_PVM_TLBI_H__
+
+#include <linux/types.h>
+
+struct kvm_vcpu;
+
+/*
+ * Validate base EL1 operations and perform conservative full invalidation.
+ * Range and Outer Shareable extensions are not accepted.
+ * Return one after full invalidation and PC advancement, or zero if rejected.
+ * Call from a sleepable host context without mmu_lock held. This function
+ * acquires mmu_lock, and the full unmap may drop the lock and reschedule.
+ */
+int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn);
+
+#endif /* __ARM64_KVM_PVM_TLBI_H__ */
