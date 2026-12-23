Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996709;
	b=xkJiGZWyYIr9FwZGBMXpfJpyARy/tuvBEwHTmzOkU8g555oHbijnBcItyo+/K8AfLF6k
	 HqnSNkzCLWLXrkrw83RdN46Zm2aSEBKlKrxcLZlt7DP4BA6EgkSn7tmWHK3Sxp6iDRRub
	 vJh3NqaUzuxbODIG2y5lqqfKdCYxJqKww0+4BV5ye8hqYuYdSXnE1sVomwIQB9o+OPf97
	 RHOemIsAWlIpbdDfNmv96EH/HfZD8yvMDXgxd8P7Mf+/Vtc8cf9OBJWf+/JWBvTi2+GMK
	 ivSXcQG4vfS+hM3oSY+tcsOMBHT4PoN+xG+VLeTu/1splZnl4Y1dVwh9Gn1QxIy2sAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996709;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=NVM3V20zpHjjlRAnMjoHqTQS39z2eXTsfAN+V6YC0wM=;
	b=jS6U+6iMkrxd3pr0zVDQQLlKDBAFP0vjQmg1LffYo84cctzF/vpSsmw25Z5JKKx8JqL+
	 YfW28oK+vXm9v1AP8rbVxD+HL+LlyFoZGvBkRkzOBzpLnXNTOyuH5OXhEuvWd0IngPSSe
	 WiVrMSqUGUKjeAhI86gLKWIg1caa8wt2ZlD5jPuXI5Us+0GtZziCLFY3/8xQcz6B37lN3
	 DWlf0nmnclzjdFiBg/mmsISVsvR3jKFr9UYgLLTm/aW19PrqUl/uCApJmr6gS6amJLRcj
	 9BPlsHVm8q7zNsLlBmHrYdr3SIOcvkRqT/4iLKE/X+gthauU+dzcqWFrevatKluICkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jH8x8b+6;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABED3606A33B
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABED3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jH8x8b+6
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=NVM3V20zpHjjlRAnMjoHqTQS39z2eXTsfAN+V6YC0wM=;
	b=jH8x8b+6poFAmQlHTBMiYxtAzDwBn6MNB8IFTAFn9dT/VzE/B7369KJagETO7xhBOFlXwazeT
	ij+u3ACVTtZsFl9UTJY4cvsy+ybjHCNcYkZ/oR+lzxj4iMfiLg6/wiNhPU8eVuxkY8v2smMAwzY
	Fbj5mOKjfsTbNl+oxPgxOg8=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYs0TLRzKmVL;
	Wed, 23 Dec 2026 11:30:09 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id EEC0E40586;
	Wed, 23 Dec 2026 11:31:46 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:44 +0800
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
Subject: [RFC PATCH 47/86] KVM: arm64: pvm: Manage the lifetime of the user shadow MMU pool
Date: Wed, 23 Dec 2026 11:28:55 +0800
Message-ID: <20261223032939.2588-48-jiangkunkun@huawei.com>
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

A VM can have more guest address spaces than vCPUs running at once.
Give it a shared pool of user shadow roots. Initialize the extra MMUs
with the VM's existing IPA configuration.

Userspace can create all vCPUs before initializing any of them. Grow
the pool at KVM_ARM_VCPU_INIT to cover all vCPUs created so far.

Publish the new array under the MMU lock once all roots are ready.
Free only the new allocations on failure and release the pool after
destroying the vCPUs.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |   2 +
 arch/arm64/include/asm/kvm_mmu.h  |   3 +-
 arch/arm64/kvm/Makefile           |   3 +-
 arch/arm64/kvm/arm.c              |  12 +++-
 arch/arm64/kvm/mmu.c              |  39 ++++++++++--
 arch/arm64/kvm/pvm/mmu.c          | 101 ++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/mmu.h          |  21 +++++++
 7 files changed, 174 insertions(+), 7 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/mmu.c
 create mode 100644 arch/arm64/kvm/pvm/mmu.h

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 668fda057be4..edc2f83ba2b8 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -515,6 +515,8 @@ struct kvm_arch {
 
 	/* PVM state */
 	u64 pvm_timer_offset;
+	struct kvm_pvm_mmu **suser_mmus;
+	size_t suser_mmus_size;
 };
 
 struct kvm_vcpu_fault_info {
diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 9263df863e8e..cd20c68852a1 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -192,6 +192,7 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
+int kvm_init_shadow_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu);
 void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
@@ -372,7 +373,7 @@ static inline bool kvm_is_nested_s2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
 	 * Be careful, mmu may not be fully initialised so do look at
 	 * *any* of its fields.
 	 */
-	return &kvm->arch.mmu != mmu;
+	return kvm->arch.vm_flavor != VM_PVM && &kvm->arch.mmu != mmu;
 }
 
 static inline void kvm_fault_lock(struct kvm *kvm)
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 6bbbbe4a27ea..8cb6faf9e35d 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -27,7 +27,8 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic/vgic-v5.o vgic/vgic-v5-tables.o vgic/vgic-irs-v5.o \
 	 vgic-sys-reg-v5.o
 
-kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o
+kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
+	 pvm/mmu.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 858b39e9a998..0dcc367fb6fb 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -54,6 +54,7 @@
 
 #include "vgic/vgic.h"
 #include "sys_regs.h"
+#include "pvm/mmu.h"
 #include "pvm/pvm.h"
 
 static enum kvm_mode kvm_mode = KVM_MODE_DEFAULT;
@@ -355,12 +356,18 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
-	kvm_uninit_stage2_mmu(kvm);
+	if (!is_pvm_mode())
+		kvm_uninit_stage2_mmu(kvm);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
 	kvm_destroy_vcpus(kvm);
 
+	if (is_pvm_mode()) {
+		kvm_pvm_destroy_mmu(kvm);
+		kvm_uninit_stage2_mmu(kvm);
+	}
+
 	kvm_unshare_hyp(kvm, kvm + 1);
 
 	kvm_destroy_nested(kvm);
@@ -1855,6 +1862,9 @@ static int kvm_setup_vcpu(struct kvm_vcpu *vcpu)
 	    !kvm_vcpu_has_pmuv3_strict(vcpu))
 		ret = kvm_arm_set_default_pmu(kvm);
 
+	if (!ret && is_pvm_mode())
+		ret = kvm_pvm_init_vcpu_mmu(vcpu);
+
 	/* Prepare for nested if required */
 	if (!ret && vcpu_has_nv(vcpu))
 		ret = kvm_vcpu_init_nested(vcpu);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index bd9f1a8968cc..3048b2d0516e 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -26,6 +26,7 @@
 #include <asm/virt.h>
 
 #include "trace.h"
+#include "pvm/mmu.h"
 
 static struct kvm_pgtable *hyp_pgtable;
 static DEFINE_MUTEX(kvm_hyp_pgd_mutex);
@@ -1043,7 +1044,7 @@ static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
  *   guests, and the caller must hold kvm->lock as this is called on a
  *   per-vcpu basis.
  */
-int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type)
+static int __kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
 {
 	int cpu, err;
 	struct kvm_pgtable *pgt;
@@ -1072,9 +1073,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 		return -EINVAL;
 	}
 
-	err = kvm_init_ipa_range(mmu, type);
-	if (err)
-		return err;
 
 	pgt = kzalloc_obj(*pgt, GFP_KERNEL_ACCOUNT);
 	if (!pgt)
@@ -1119,6 +1117,39 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 	return err;
 }
 
+/**
+ * kvm_init_stage2_mmu - Initialise a stage-2 MMU structure
+ * @kvm: The VM that owns the MMU
+ * @mmu: The stage-2 MMU structure
+ * @type: The machine type of the virtual machine
+ *
+ * Establish the VM-wide IPA configuration before allocating its root.
+ */
+int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu,
+			unsigned long type)
+{
+	int ret;
+
+	ret = kvm_init_ipa_range(mmu, type);
+	if (ret)
+		return ret;
+
+	return __kvm_init_stage2_mmu(kvm, mmu);
+}
+
+/**
+ * kvm_init_shadow_mmu - Allocate an additional shadow MMU root
+ * @kvm: The VM that owns the MMU
+ * @mmu: The shadow MMU structure
+ *
+ * Use the IPA configuration already established for the VM.
+ */
+int kvm_init_shadow_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
+{
+	mmu->vtcr = kvm->arch.mmu.vtcr;
+	return __kvm_init_stage2_mmu(kvm, mmu);
+}
+
 void kvm_uninit_stage2_mmu(struct kvm *kvm)
 {
 	kvm_free_stage2_pgd(&kvm->arch.mmu);
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
new file mode 100644
index 000000000000..800b3cfe75b0
--- /dev/null
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -0,0 +1,101 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+#include <linux/mm.h>
+
+#include <asm/kvm_mmu.h>
+
+#include "mmu.h"
+
+#define PVM_SUSER_MMUS_PER_VCPU 8
+
+/*
+ * KVM_ARM_VCPU_INIT runs after KVM_CREATE_VCPU has accounted the vCPU in
+ * online_vcpus. Size the shared pool for all vCPUs created so far, whether
+ * userspace initializes them one at a time or after creating the full set.
+ */
+int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_arch *arch = &kvm->arch;
+	struct kvm_pvm_mmu **old = arch->suser_mmus;
+	struct kvm_pvm_mmu **new;
+	size_t old_size = arch->suser_mmus_size;
+	size_t new_size, i;
+	int ret;
+
+	lockdep_assert_held(&kvm->arch.config_lock);
+
+	new_size = atomic_read(&kvm->online_vcpus) *
+		   PVM_SUSER_MMUS_PER_VCPU;
+	if (new_size <= old_size)
+		return 0;
+
+	new = kvcalloc(new_size, sizeof(*new), GFP_KERNEL_ACCOUNT);
+	if (!new)
+		return -ENOMEM;
+
+	if (old_size)
+		memcpy(new, old, size_mul(old_size, sizeof(*old)));
+	for (i = old_size; i < new_size; i++) {
+		new[i] = kzalloc_obj(*new[i], GFP_KERNEL_ACCOUNT);
+		if (!new[i]) {
+			ret = -ENOMEM;
+			goto err_free_new_mmus;
+		}
+
+		ret = kvm_init_shadow_mmu(kvm, &new[i]->mmu);
+		if (ret) {
+			kfree(new[i]);
+			goto err_free_new_mmus;
+		}
+	}
+
+	write_lock(&kvm->mmu_lock);
+	arch->suser_mmus = new;
+	arch->suser_mmus_size = new_size;
+	write_unlock(&kvm->mmu_lock);
+	kvfree(old);
+	return 0;
+
+err_free_new_mmus:
+	while (i-- > old_size) {
+		kvm_free_stage2_pgd(&new[i]->mmu);
+		kfree(new[i]);
+	}
+	kvfree(new);
+	return ret;
+}
+
+void kvm_pvm_destroy_mmu(struct kvm *kvm)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	size_t i;
+
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		kvm_free_stage2_pgd(&arch->suser_mmus[i]->mmu);
+		kfree(arch->suser_mmus[i]);
+	}
+
+	kvfree(arch->suser_mmus);
+	arch->suser_mmus = NULL;
+	arch->suser_mmus_size = 0;
+}
+
+void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
+{
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	if (!kvm->arch.mmu.pgt)
+		return;
+	for (i = 0; i < kvm->arch.suser_mmus_size; i++)
+		kvm_stage2_unmap_range(&kvm->arch.suser_mmus[i]->mmu, 0,
+				   BIT_ULL(kvm->arch.suser_mmus[i]->mmu.pgt->ia_bits),
+				   may_block);
+	kvm_stage2_unmap_range(&kvm->arch.mmu, 0, kvm_phys_size(&kvm->arch.mmu), may_block);
+}
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
new file mode 100644
index 000000000000..3a1a67ab6100
--- /dev/null
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#ifndef __ARM64_KVM_PVM_MMU_H__
+#define __ARM64_KVM_PVM_MMU_H__
+
+#include <linux/kvm_host.h>
+
+/* A shadow translation context and its PVM-specific state. */
+struct kvm_pvm_mmu {
+	struct kvm_s2_mmu mmu;
+};
+
+int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
+void kvm_pvm_destroy_mmu(struct kvm *kvm);
+void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
+
+#endif /* __ARM64_KVM_PVM_MMU_H__ */
