Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272166;
	b=V2VC8oW+hEvSrjTRB+O5CyXHQJ9/vvggHvcJQLVbYl7T9uGuPwB21CbaxO2fFyhif86B
	 M9sVysJjAJOwI367sCQu4ou2TpSK0QBKsjMn8+dZcUFQb8wb/HdQx4YPlWmR6oKWtPabO
	 oRKNe2nZvswXnU3hksYjyw5IwIqJ207S8/PzGfDi4CaydQ+m1kPyV6t6dMIhc6A/G9+E5
	 7AYl9VnB3SgRw3dX26DlRui0dFb+dqvL53mD0c6v808jfCMVNv8MSRNeLLA2fvlEH+xE9
	 WA+EQ72g4MSgppVqDjClUMhY88aM/YRqpi24Jsuy1U7Vv6W+FGq5uk2UOUXwcMOi1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272166;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=5IjEXp363S14ViGzVUiJgul/+lQ2blzBMW3p3wPH1iw=;
	b=5XWSnYGLIAUJEabxk9mNBExEBxoUq4y0Imq36F7b3unsTlLh0KR4zhascu1CCVpqhMyr
	 qYCLsD9hvZNxnau/LUtZYJog4aKVHwZShRLeYBH08YXt4D4ujBTPKIc8G+x5mmG8vRd7G
	 IobUHW/PINDu0BbI4xLIZqKXXeWkqX+5I3opmruv2y/M/r2ZV+uLr1smhNP0v6nBPPpha
	 wJH3AR4FAJJHjOQOVinr8u2bIoAXwgV1t1l0UUdSA/IZzpBCZl+CS0feVZFdB+cJ/dm23
	 xhKSANoQ5wa8QPCMTApAAqG6s3YJCzjH+H+USg8I+P/1uZcTBXlRcOqLi41IbjDUaLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S+NxGROI;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD5560A6F4F
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 08:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD5560A6F4F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S+NxGROI
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=5IjEXp363S14ViGzVUiJgul/+lQ2blzBMW3p3wPH1iw=;
	b=S+NxGROIKnDSK87N2Oo39okWuNEj1/h7JKOQdcYll43T4J4kFjroN5rKmE1JUn4iOLdSUaJEa
	rwaTZbPZ6xqUn/e1WW5oJ3p25y+WGxt+sNRJVZ6m+EP7RWGTcTmKiyuuxb64eRvPw0A+CXDR0mN
	/7itf/NpV5YIBAIkHNG1OUQ=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQn0LM3zLlSd;
	Sat, 26 Dec 2026 16:00:49 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id 0E24540586;
	Sat, 26 Dec 2026 16:02:34 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:32 +0800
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
Subject: [PATCH v6 09/13] KVM: arm64: Derive the HDBSS buffer size from the dirty ring
Date: Sat, 26 Dec 2026 16:02:19 +0800
Message-ID: <20261226080223.1666764-10-zhengtian10@huawei.com>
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

In dirty-ring mode the buffer size must follow the ring, as a full
drain pushes its whole capacity into the ring at once.

Give the buffer half the ring's entries and keep the ring's half as
accumulation space above the soft limit, so both exit rates stay
bounded and a full drain fits by construction.  The size is a
logical size (HDBSSBR_EL2.SZ), independent of the kernel page size,
clamped to [SZ_4K, SZ_2M].

The 4KB minimum can exceed a small ring's reservation.  Keep the
4KB buffer for those VMs and start HDBSSPROD_EL2.INDEX at an offset,
so the usable range is exactly the reserved half.  INDEX and the
SZ-derived full point are start-independent, so no new
architectural behavior is needed.  Rings of 16KB and up are never
clamped and get no offset.

The ring reserves the usable range through kvm_cpu_dirty_log_size(),
which returns 0 until the ring is enabled, as the ring-enable
validation runs before dirty_ring_size is recorded.

Suggested-by: Leonardo Bras <leo.bras@arm.com>
Link: https://lore.kernel.org/all/axGOdB0ZfoJEZsvD@LeoBrasDK/
Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/include/asm/kvm_dirty_bit.h |  4 +++
 arch/arm64/include/asm/kvm_host.h      |  2 ++
 arch/arm64/kvm/arm.c                   |  7 +++++
 arch/arm64/kvm/dirty_bit.c             | 40 +++++++++++++++++++++++---
 arch/arm64/kvm/mmu.c                   | 12 ++++++++
 5 files changed, 61 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_dirty_bit.h b/arch/arm64/include/asm/kvm_dirty_bit.h
index 0b5c0f98a518..a24ef3f2fd99 100644
--- a/arch/arm64/include/asm/kvm_dirty_bit.h
+++ b/arch/arm64/include/asm/kvm_dirty_bit.h
@@ -12,8 +12,11 @@
 #include <asm/kvm_pgtable.h>
 #include <asm/sysreg.h>
 #include <linux/kvm_host.h>
+#include <linux/sizes.h>

 #define KVM_ARM_HDBSS_DEFAULT_SIZE  PAGE_SIZE
+#define KVM_ARM_HDBSS_MIN_SIZE      SZ_4K
+#define KVM_ARM_HDBSS_MAX_SIZE      SZ_2M

 #define HDBSS_ENTRY_VALID	BIT(0)
 #define HDBSS_ENTRY_IPA	GENMASK_ULL(55, 12)
@@ -25,6 +28,7 @@ static inline bool kvm_hdbss_enabled(struct kvm *kvm)

 void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu);
 int kvm_handle_hdbss_fault(struct kvm_vcpu *vcpu);
+void kvm_arch_update_hdbss_buffer_size(struct kvm *kvm);

 int kvm_arm_vcpu_alloc_hdbss(struct kvm_vcpu *vcpu);
 void kvm_arm_vcpu_free_hdbss(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 802192c13f1c..0f4570984544 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -515,6 +515,8 @@ struct kvm_arch {

 	/* HDBSS: per-VM buffer size in bytes (0 = system without HDBSS) */
 	u32 hdbss_buffer_size;
+	/* HDBSS: PROD start index - unused entries below it (ring mode) */
+	u32 hdbss_prod_offset;

 #ifdef CONFIG_PTDUMP_STAGE2_DEBUGFS
 	/* Nested virtualization info */
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 4c3579117127..230485056b75 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -613,6 +613,13 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	if (err)
 		kvm_vgic_vcpu_destroy(vcpu);

+	/*
+	 * Derive the HDBSS buffer size from the dirty ring size before
+	 * the generic ring allocation computes its soft limit from the
+	 * reservation.
+	 */
+	kvm_arch_update_hdbss_buffer_size(vcpu->kvm);
+
 	return err;
 }

diff --git a/arch/arm64/kvm/dirty_bit.c b/arch/arm64/kvm/dirty_bit.c
index c1dee79c401b..113dc1daa212 100644
--- a/arch/arm64/kvm/dirty_bit.c
+++ b/arch/arm64/kvm/dirty_bit.c
@@ -34,7 +34,7 @@ int kvm_arm_vcpu_alloc_hdbss(struct kvm_vcpu *vcpu)
 		return -ENOMEM;

 	vcpu->arch.hdbss.hdbssbr_el2 = HDBSSBR_EL2(page_to_phys(hdbss_pg), sz_encoded);
-	vcpu->arch.hdbss.hdbssprod_el2 = 0;
+	vcpu->arch.hdbss.hdbssprod_el2 = vcpu->kvm->arch.hdbss_prod_offset;
 	vcpu->arch.hdbss.buddy_order = buddy_order;
 	/* Publish the buffer last: lockless readers gate on hdbss_pg. */
 	WRITE_ONCE(vcpu->arch.hdbss.hdbss_pg, hdbss_pg);
@@ -87,14 +87,15 @@ void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu)
 	prod = read_sysreg_s(SYS_HDBSSPROD_EL2);
 	curr_idx = HDBSSPROD_IDX(prod);

-	if (curr_idx == 0)
+	if (curr_idx == kvm->arch.hdbss_prod_offset)
 		return;

 	hdbss_buf = page_address(pg);

+	/* Entries live at [offset, curr_idx). */
 	/* kvm_vcpu_mark_page_dirty() resolves the memslot under SRCU. */
 	srcu_idx = srcu_read_lock(&kvm->srcu);
-	for (idx = 0; idx < curr_idx; idx++) {
+	for (idx = kvm->arch.hdbss_prod_offset; idx < curr_idx; idx++) {
 		u64 gpa;

 		gpa = hdbss_buf[idx];
@@ -106,7 +107,8 @@ void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu)
 	}
 	srcu_read_unlock(&kvm->srcu, srcu_idx);

-	prod &= ~HDBSSPROD_EL2_INDEX_MASK;
+	prod = (prod & ~HDBSSPROD_EL2_INDEX_MASK) |
+	       kvm->arch.hdbss_prod_offset;
 	write_sysreg_s(prod, SYS_HDBSSPROD_EL2);
 	vcpu->arch.hdbss.hdbssprod_el2 = prod;
 	isb();
@@ -136,3 +138,33 @@ int kvm_handle_hdbss_fault(struct kvm_vcpu *vcpu)
 	write_sysreg_s(prod & ~HDBSSPROD_EL2_FSC_MASK, SYS_HDBSSPROD_EL2);
 	return -EFAULT;
 }
+
+void kvm_arch_update_hdbss_buffer_size(struct kvm *kvm)
+{
+	unsigned long usable_entries;
+
+	if (!system_supports_hdbss())
+		return;
+
+	if (!kvm->dirty_ring_size)
+		return;
+
+	/*
+	 * Half the ring's entries, rounded down to keep the size a
+	 * power of two for the HDBSSBR_EL2.SZ encoding.
+	 */
+	usable_entries = rounddown_pow_of_two(kvm->dirty_ring_size /
+					      (2 * sizeof(struct kvm_dirty_gfn)));
+
+	kvm->arch.hdbss_buffer_size =
+		clamp(usable_entries * sizeof(u64), KVM_ARM_HDBSS_MIN_SIZE,
+		      KVM_ARM_HDBSS_MAX_SIZE);
+
+	/*
+	 * A small ring can reserve fewer entries than the 4KB minimum
+	 * buffer (512 entries), so start the producer at an offset and
+	 * keep the usable range equal to the reservation.
+	 */
+	kvm->arch.hdbss_prod_offset =
+		kvm->arch.hdbss_buffer_size / sizeof(u64) - usable_entries;
+}
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c1f733d7d2a4..b3edec08c42b 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -3176,3 +3176,15 @@ static int kvm_vm_init_vm_s2_ops(struct kvm *kvm)
 		return -EINVAL;
 	return 0;
 }
+
+int kvm_cpu_dirty_log_size(struct kvm *kvm)
+{
+	if (!kvm->dirty_ring_size)
+		return 0;
+
+	if (!system_supports_hdbss())
+		return 0;
+
+	return kvm->arch.hdbss_buffer_size / sizeof(u64) -
+	       kvm->arch.hdbss_prod_offset;
+}
--
2.33.0

