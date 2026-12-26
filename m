Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272164;
	b=oeuElGbh6OScifI8WamZoXxQC9z7sD0lN3RvBhtdlSjV66L+VfJFoSG1uV9g51pXGd4W
	 3xHjB22uMOUNKf/z3lQZ4aCzQ1/dZtva31NzHN4Ldf8E7FzUEJt53mJgPOIMXkmHtM7pw
	 XtWDiG+aTMvrHJEL0f7bgzl2FdZqxDagQ5nsL3jAZ6S1d8DB9PwM0WqmGjBKPlD3x9QOa
	 LZ+GmxcZgQd2lNlrvf3MZFg6IpRvjXvQ4Tx0uXY25ktxtEeD7NNOF7lbrZ/xb1DvB2nWw
	 PvXLXMHA14WuIp3kdQAszdDmSn1J6MdKe0TndVQbnCrBYEWWD+ngmeJRJvm9KXDE82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272164;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+5FjXA0OEH3YBDDSCUareH8Sc/kz5MNszrMrlkUivy4=;
	b=gOHnLqDDVho4r22gLZwbuwK6BPwnL6Xl2ymGzefiDUW1pleS72Q16VGdA1XfiL/owYVk
	 No014deKesxBWuAYhojOgjAezR9LrZqZV9Jth8VpY5KAS26DiRfibk8IlNb3qa4G5ScVq
	 7EJdIXoDGwCrPYbIUPAf2Dsh4S4gCMPRKnX3z1K8aw6n9HcFwgxF+lPUDm6TQ4dEVaCOf
	 JvVhPXaAH1DikuCRfSiAIYy9lzxdjae084TdfYx11r/RbOs9TW1PFB7qWUKpd2OAC5aPq
	 1tZz3kmAUnjXLIxE4TAU9B1/SE3UQ6p2S9EoQMpEcoSMGGcKT0laj1N0dpR6Br/syHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wil4y+F9;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056E960A3838
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 08:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056E960A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wil4y+F9
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+5FjXA0OEH3YBDDSCUareH8Sc/kz5MNszrMrlkUivy4=;
	b=wil4y+F9us955hiiO56v4wH1Bx89Qm+tTdOdU59lWtfSOg1mZb4cT0O8lGSto/BUlusxB7gs2
	8nX7WK3YFccCPZMoaCNJPjSEAkFq+NxGKN2RkRFB1gPQixh34C0/MuoCdANr9HRJzFiXo25zpqR
	tlVpFKE5RQWVubl+7l24+b8=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jxFR32Fg7z12LGX;
	Sat, 26 Dec 2026 16:01:03 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id 1357E40537;
	Sat, 26 Dec 2026 16:02:35 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:33 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 10/13] KVM: arm64: Derive the VM hardware dirty mode from dirty logging
Date: Sat, 26 Dec 2026 16:02:20 +0800
Message-ID: <20261226080223.1666764-11-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)

Add kvm_arch_update_hw_dirty_mode(), deriving the hardware dirty
mode from the number of logging memslots.

  - logging && HDBSS-capable  -> HD|HA|HDBSS
  - otherwise                 -> HA (the kvm_get_vtcr() default)

HDBSS arms only while dirty logging is active, on a VHE, non-nested
VM, as keeping hardware dirty-state management (HD) enabled outside
dirty tracking was measured to buy nothing [1], and nested VMs reserve
no ring space.

Arming allocates the per-vCPU buffers before the VTCR flip; a
failure degrades to the software write-protect model.  VCPU_INIT
also ensures each vCPU has a buffer before it can run, closing the
race with vCPU creation.  Disarming frees each buffer in the RELOAD
handler, re-checked under config_lock so a racing re-arm cannot
leave HDBSSBR_EL2 pointing at freed memory.  The switch also issues
a VMID-wide TLB invalidation, as the RELOAD request only reloads
VTCR_EL2.

Also factor kvm_has_nv() out of vcpu_has_nv().

Rework of Leonardo Bras' "Enable HAFDBS for guests not on migration";
the HAFDBS-always-on behavior was dropped by his own measurements [1], and
the lazy allocation and in-handler free follow his suggestions [2].

Suggested-by: Leonardo Bras <leo.bras@arm.com>
Link: https://lore.kernel.org/all/20260901171558.2674031-6-leo.bras@arm.com/
[1]: https://lore.kernel.org/all/as-mH36YSMxAosND@LeoBrasDK/
[2]: https://lore.kernel.org/all/axKzq_4xl-lky4Hc@LeoBrasDK/
Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/include/asm/kvm_mmu.h    |  9 ++++-
 arch/arm64/include/asm/kvm_nested.h |  9 ++++-
 arch/arm64/kvm/arm.c                | 12 ++++++
 arch/arm64/kvm/mmu.c                | 62 ++++++++++++++++++++++++++++-
 4 files changed, 88 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 69de28228c7f..f0caa5ecc0f5 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -332,7 +332,7 @@ static __always_inline u64 kvm_get_vttbr(struct kvm_s2_mmu *mmu)
  */
 static __always_inline void __load_stage2(struct kvm_s2_mmu *mmu)
 {
-	write_sysreg(mmu->vtcr, vtcr_el2);
+	write_sysreg(READ_ONCE(mmu->vtcr), vtcr_el2);
 	write_sysreg(kvm_get_vttbr(mmu), vttbr_el2);

 	/*
@@ -402,6 +402,13 @@ static inline bool kvm_supports_cacheable_pfnmap(void)
 	       cpus_have_final_cap(ARM64_HAS_CACHE_DIC);
 }

+static inline bool kvm_supports_hdbss(struct kvm *kvm)
+{
+	return system_supports_hdbss() && !kvm_has_nv(kvm);
+}
+
+void kvm_arch_update_hw_dirty_mode(struct kvm *kvm);
+
 #ifdef CONFIG_PTDUMP_STAGE2_DEBUGFS
 void kvm_s2_ptdump_create_debugfs(struct kvm *kvm);
 void kvm_nested_s2_ptdump_create_debugfs(struct kvm_s2_mmu *mmu, int idx);
diff --git a/arch/arm64/include/asm/kvm_nested.h b/arch/arm64/include/asm/kvm_nested.h
index 5d174e18d8ae..af3b443d2015 100644
--- a/arch/arm64/include/asm/kvm_nested.h
+++ b/arch/arm64/include/asm/kvm_nested.h
@@ -7,11 +7,16 @@
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_pgtable.h>

-static inline bool vcpu_has_nv(const struct kvm_vcpu *vcpu)
+static inline bool kvm_has_nv(const struct kvm *kvm)
 {
 	return (!__is_defined(__KVM_NVHE_HYPERVISOR__) &&
 		cpus_have_final_cap(ARM64_HAS_NESTED_VIRT) &&
-		vcpu_has_feature(vcpu, KVM_ARM_VCPU_HAS_EL2));
+		kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_HAS_EL2));
+}
+
+static inline bool vcpu_has_nv(const struct kvm_vcpu *vcpu)
+{
+	return kvm_has_nv(vcpu->kvm);
 }

 /* Translation helpers from non-VHE EL2 to EL1 */
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 230485056b75..e3346221457c 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1274,7 +1274,16 @@ static void kvm_handle_reload_stage2(struct kvm_vcpu *vcpu)

 	local_irq_save(flags);
 	__load_stage2(vcpu->arch.hw_mmu);
+	__load_hdbss(vcpu);
 	local_irq_restore(flags);
+
+	if (READ_ONCE(vcpu->arch.hdbss.hdbss_pg) &&
+	    !kvm_hdbss_enabled(vcpu->kvm)) {
+		mutex_lock(&vcpu->kvm->arch.config_lock);
+		if (!kvm_hdbss_enabled(vcpu->kvm))
+			kvm_arm_vcpu_free_hdbss(vcpu);
+		mutex_unlock(&vcpu->kvm->arch.config_lock);
+	}
 }

 /**
@@ -1909,6 +1918,9 @@ static int __kvm_vcpu_set_target(struct kvm_vcpu *vcpu,
 	/* Now we know what it is, we can reset it. */
 	kvm_reset_vcpu(vcpu);

+	/* Keep HDBSS off for nested. */
+	kvm_arch_update_hw_dirty_mode(kvm);
+
 	set_bit(KVM_ARCH_FLAG_VCPU_FEATURES_CONFIGURED, &kvm->arch.flags);
 	vcpu_set_flag(vcpu, VCPU_INITIALIZED);
 	ret = 0;
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index b3edec08c42b..49e051628bfc 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2760,6 +2759,61 @@ int __init kvm_mmu_init(u32 hyp_va_bits)
 	return err;
 }

+void kvm_arch_update_hw_dirty_mode(struct kvm *kvm)
+{
+	unsigned long cur, target, vtcr;
+	bool logging = atomic_read(&kvm->nr_memslots_dirty_logging) != 0;
+
+	lockdep_assert_held(&kvm->arch.config_lock);
+
+	if (!kvm_supports_hafdbs())
+		return;
+
+	if (logging && kvm_supports_hdbss(kvm))
+		target = VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS;
+	else
+		target = VTCR_EL2_HA;
+
+	vtcr = READ_ONCE(kvm->arch.mmu.vtcr);
+	cur = vtcr & (VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS);
+	if (cur == target)
+		return;
+
+	if (target & VTCR_EL2_HDBSS) {
+		struct kvm_vcpu *vcpu;
+		unsigned long i;
+		int err = 0;
+
+		kvm_for_each_vcpu(i, vcpu, kvm) {
+			err = kvm_arm_vcpu_alloc_hdbss(vcpu);
+			if (err)
+				break;
+		}
+		if (err) {
+			pr_warn_once("kvm: HDBSS buffer allocation failed, falling back to write-protect tracking\n");
+			/*
+			 * VTCR is left unarmed. Let each vCPU drop any
+			 * buffer (new or stale) and disarm in its own reload
+			 * context.
+			 */
+			kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2);
+			return;
+		}
+	}
+
+	WRITE_ONCE(kvm->arch.mmu.vtcr,
+		   (vtcr & ~(VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS)) |
+		   target);
+
+	kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2);
+
+	/*
+	 * The request only reloads VTCR_EL2; cached translations keep
+	 * the old permissions until invalidated.
+	 */
+	kvm_flush_remote_tlbs(kvm);
+}
+
 void kvm_arch_commit_memory_region(struct kvm *kvm,
 				   struct kvm_memory_slot *old,
 				   const struct kvm_memory_slot *new,
@@ -2767,6 +2822,10 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 {
 	bool log_dirty_pages = new && new->flags & KVM_MEM_LOG_DIRTY_PAGES;

+	mutex_lock(&kvm->arch.config_lock);
+	kvm_arch_update_hw_dirty_mode(kvm);
+	mutex_unlock(&kvm->arch.config_lock);
+
 	/*
 	 * At this point memslot has been committed and there is an
 	 * allocated dirty_bitmap[], dirty pages will be tracked while the
@@ -3182,7 +3241,7 @@ int kvm_cpu_dirty_log_size(struct kvm *kvm)
 	if (!kvm->dirty_ring_size)
 		return 0;

-	if (!system_supports_hdbss())
+	if (!kvm_supports_hdbss(kvm))
 		return 0;

 	return kvm->arch.hdbss_buffer_size / sizeof(u64) -
--
2.33.0

