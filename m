Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996727;
	b=K1ZUN6VnQgtzBmDSfJO8v16+U0oZt3jo2LZqk31P78iywstgyM8hrqLptA1CFROmcIP+
	 5ynZoQCD+Pdk6vU+RYsBXasiiPCa2h1aRNQz/anyT39yEvBoB8CgDcTeS5wxQJWBWgB9h
	 gDDQJ6FHMNtbROjgemKPlbH94DgdsPiQ7vVFMQFQDP/FapydeWQ75cqvqeRdQtA99Wcty
	 xMf35PdFnA2HgcoAhs59qWCW2T82o5dixGPCJVQ8ShLpD3f6sq8XSTtrMVd1kisNp71y0
	 umbeOTXsPSixoKUycPxWooknmUW5rrXlUGR19AvXMY4ulj/xC1Fz3k1al4t0AlcwjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996727;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tghBN/jABryGGxiyZKrS68ghLHXO5CMAZqnOZUdrFyM=;
	b=TL5dBjgDePxN61UHafpVKfVeApt4OkkvvndEvSTz8LKo13HemG5jFOqt4Qrl2kaPRygO
	 pSYh2zlpsTSdRYSP1CtdSJXxwJe3RjSMXxuxBIi4/TeT8vsGK5ehNDB5IAqHboAI16b3S
	 NOqMBxBYPwU+DoimWQKaXWqwGXldKfRe/kYZ2d2cL1qfn0zodOt9AwKq2xZ2og7kJVAU5
	 Jz8mRHFkiE92zZe8RAzHM3xS6fXX7331JsAaJrS/gVZYMp5ZJFmaOKaZQwR/2g2G7pe4x
	 Zjz8usiFwQiD9b1tAgN2XEC54qmpW4Ewh3J0h0R6CfrY9xA33YZWpsBTeFbrLupzg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="j/mvnXAL";
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68381606A685
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68381606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=j/mvnXAL
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=tghBN/jABryGGxiyZKrS68ghLHXO5CMAZqnOZUdrFyM=;
	b=j/mvnXALuPNXafR2RMVhn9mI+V1mC8zBGjPIO3yZncfGm34nqc1yOFlnzEPlO4ITj2rqe+mlv
	/dWDeg2sF69sKBD9BzZkAR2M6TnxJizVQPjjHFLfeiiVfYeu5lUayE/kjdHgirS/5RJLW7c/FD8
	LR0XHXlQu5TS+Dl7TBJ5LuY=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZG4sh6z12LDM;
	Wed, 23 Dec 2026 11:30:30 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 4A178202E6;
	Wed, 23 Dec 2026 11:32:04 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:02 +0800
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
Subject: [RFC PATCH 55/86] KVM: arm64: pvm: Write-protect shadow mappings after a dirty-log batch
Date: Wed, 23 Dec 2026 11:29:03 +0800
Message-ID: <20261223032939.2588-56-jiangkunkun@huawei.com>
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

One dirty bit can cover writable aliases of the same GFN in several
shadow roots. Protecting them as each bitmap word is cleared would
repeatedly walk every root.

Add a hook to write-protect the identity, user and kernel shadows
under the MMU lock after clearing the batch, then broadcast an EL1 TLB
invalidation. The hook defaults to a no-op on other architectures.

A write between clearing the bit and protecting the page could go
unrecorded. Userspace must pause all guest memory writers before reading
the bitmap and keep them paused until it has saved guest memory.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/virt/kvm/api.rst    |  5 +++
 arch/arm64/include/asm/kvm_host.h |  5 +++
 arch/arm64/kvm/hyp/pgtable.c      |  5 +++
 arch/arm64/kvm/mmu.c              | 55 +++++++++++++++++++++++++++++--
 include/linux/kvm_host.h          | 11 +++++++
 virt/kvm/kvm_main.c               |  4 +++
 6 files changed, 83 insertions(+), 2 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index e95c9cda085d..d61b0777abe5 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -385,6 +385,11 @@ The bits in the dirty bitmap are cleared before the ioctl returns, unless
 KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 is enabled.  For more information,
 see the description of the capability.
 
+Arm64 PVM supports dirty bitmap snapshots with the vCPUs and all other guest
+memory writers paused. Userspace must pause them before retrieving the bitmap
+and keep them paused while saving the guest memory. Dirty ring and manual dirty
+log protection are unavailable in this mode.
+
 Note that the Xen shared_info page, if configured, shall always be assumed
 to be dirty. KVM will not explicitly mark it such.
 
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 2cae37ca6f11..06a6d639dadd 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1604,6 +1604,11 @@ struct kvm *kvm_arch_alloc_vm(void);
 
 #define __KVM_HAVE_ARCH_FLUSH_REMOTE_TLBS_RANGE
 
+#define __KVM_HAVE_ARCH_FINISH_DIRTY_LOG
+struct kvm_memory_slot;
+void kvm_arch_finish_dirty_log(struct kvm *kvm,
+			       struct kvm_memory_slot *memslot);
+
 #ifdef __KVM_NVHE_HYPERVISOR__
 
 #define kvm_vm_is_protected(kvm)			\
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 70a4cea5b9ad..87671a34ebca 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1361,6 +1361,11 @@ static int stage2_update_leaf_attrs(struct kvm_pgtable *pgt, u64 addr,
 
 int kvm_pgtable_stage2_wrprotect(struct kvm_pgtable *pgt, u64 addr, u64 size)
 {
+	if (is_pvm_mode())
+		return stage2_update_leaf_attrs(pgt, addr, size,
+					       KVM_PTE_LEAF_ATTR_LO_S1_AP2, 0,
+					       NULL, NULL, KVM_PGTABLE_WALK_IGNORE_EAGAIN);
+
 	return stage2_update_leaf_attrs(pgt, addr, size, 0,
 					KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
 					NULL, NULL,
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index d133b656c769..c7a9cd5fc553 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1394,6 +1394,50 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 	stage2_apply_range_resched(mmu, addr, end, KVM_PGT_FN(kvm_pgtable_stage2_wrprotect));
 }
 
+static void pvm_wp_all(struct kvm *kvm)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_s2_mmu *mmu = &arch->suser_mmus[i]->mmu;
+
+		kvm_stage2_wp_range(mmu, 0, BIT_ULL(mmu->pgt->ia_bits));
+	}
+	for (i = 0; i < arch->skern_mmus_size; i++) {
+		struct kvm_s2_mmu *mmu = &arch->skern_mmus[i]->mmu;
+
+		kvm_stage2_wp_range(mmu, PVM_SHADOW_S1_KERNEL_BASE,
+				PVM_SHADOW_S1_KERNEL_BASE + BIT_ULL(PVM_GKERNEL_VA_BITS));
+	}
+	kvm_stage2_wp_range(&kvm->arch.mmu, 0,
+			min_t(u64, kvm_phys_size(&kvm->arch.mmu), PVM_SHADOW_S1_KERNEL_BASE));
+	/*
+	 * PVM's __kvm_tlb_flush_vmid() performs vmalle1is regardless of the
+	 * MMU passed in, so this also invalidates the user and kernel shadow
+	 * roots protected above.
+	 */
+	kvm_call_hyp(__kvm_tlb_flush_vmid, &kvm->arch.mmu);
+	arch->invalidate_seq++;
+	arch->invalidating--;
+}
+
+/*
+ * Re-arm dirty logging once the bitmap batch has been cleared.  PVM snapshot
+ * save and restore requires all vCPUs and other guest memory writers paused.
+ */
+void kvm_arch_finish_dirty_log(struct kvm *kvm,
+			       struct kvm_memory_slot *memslot)
+{
+	lockdep_assert_held_write(&kvm->mmu_lock);
+
+	if (is_pvm_mode())
+		pvm_wp_all(kvm);
+}
+
 /**
  * kvm_mmu_wp_memory_region() - write protect stage 2 entries for memory slot
  * @kvm:	The KVM pointer
@@ -1420,8 +1464,12 @@ static void kvm_mmu_wp_memory_region(struct kvm *kvm, int slot)
 	end = (memslot->base_gfn + memslot->npages) << PAGE_SHIFT;
 
 	write_lock(&kvm->mmu_lock);
-	kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
-	kvm_nested_s2_wp(kvm);
+	if (is_pvm_mode())
+		pvm_wp_all(kvm);
+	else {
+		kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
+		kvm_nested_s2_wp(kvm);
+	}
 	write_unlock(&kvm->mmu_lock);
 	kvm_flush_remote_tlbs_memslot(kvm, memslot);
 }
@@ -1475,6 +1523,9 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
 
+	if (is_pvm_mode())
+		return;
+
 	kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
 
 	/*
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index e7fc94e2910a..fdd1b46861a7 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1615,6 +1615,17 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 					unsigned long mask);
 void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot);
 
+/*
+ * Finish deferred write protection after clearing a dirty-log batch. Called
+ * with mmu_lock held, before the final TLB flush.
+ */
+#ifndef __KVM_HAVE_ARCH_FINISH_DIRTY_LOG
+static inline void kvm_arch_finish_dirty_log(struct kvm *kvm,
+					     struct kvm_memory_slot *memslot)
+{
+}
+#endif
+
 #ifndef CONFIG_KVM_GENERIC_DIRTYLOG_READ_PROTECT
 int kvm_vm_ioctl_get_dirty_log(struct kvm *kvm, struct kvm_dirty_log *log);
 int kvm_get_dirty_log(struct kvm *kvm, struct kvm_dirty_log *log,
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index cf4cb586f140..8f6fa9aef2c5 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -2324,6 +2324,8 @@ static int kvm_get_dirty_log_protect(struct kvm *kvm, struct kvm_dirty_log *log)
 			kvm_arch_mmu_enable_log_dirty_pt_masked(kvm, memslot,
 								offset, mask);
 		}
+		if (flush)
+			kvm_arch_finish_dirty_log(kvm, memslot);
 		KVM_MMU_UNLOCK(kvm);
 	}
 
@@ -2442,6 +2444,8 @@ static int kvm_clear_dirty_log_protect(struct kvm *kvm,
 								offset, mask);
 		}
 	}
+	if (flush)
+		kvm_arch_finish_dirty_log(kvm, memslot);
 	KVM_MMU_UNLOCK(kvm);
 
 	if (flush)
