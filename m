Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996746;
	b=2L8mwh2Z37gisl5ZsuLnxzIr/qZDk0lqW8FayhKOuWwX+glDUL5KgZm/Q8cO/7lIAUwU
	 Ycyk2QM+8J3VyfAQm7sfbIaQM3YvJKWOYBeuFrZBvZqrhMin0QlQ7MbWWEg6N3CwZPf8E
	 KIkokOIQoON+g/ZcwqiVy05am6sdMRAXxKx78omWDCySSnX7R3LpSfUBauxZ+qkSj3Yds
	 FuTgRbV6Diy2FV1PfYR6yHAeSc2Qs7XMVk/rzrDPAFmcsYt26zgghnlx9IaSHBjoKW6ZT
	 DGps2NfOGxsXrrWB2yAAGZRwW4ir+XcNidypKJgrwPazjS3kY9YQ7TcPsqXRvs5LBHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996746;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bJ1SnldedpRAVU1UubRVHwAB8WkYZpvkfGpi5LSgQlU=;
	b=3yzguo17O+p1hS37vMpu4enzlLjDKaRKWf7l8P4M3fRbeNfzU70reoy2iZxyApzUkW7x
	 fUvPeZurBY/5W3CuqPGBL+de6QttlpR9ruaRzC57502TE4kwUZHnK9rG/eToM92bR0+0b
	 t45qaaLEMQ/nqG6DmL9/J5mi4axWFUbaKRWGsOqedqmc55ToA+Jt+yDipqs/gmWxcf3gX
	 UBsbrtREkEyjCtX8pWP+u9YZUbRM++1of21oPx6ONFEBvHL8rJhGQX9tjO+WspIFLOtXP
	 3ngmR2bYRNu1TuLVCHbXbXfY1fYFm+UyCgBaDsUE9YTpaFuarFI6Zb2YZ5H6WuQySwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fqfgjTqV;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C830260A6F71
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C830260A6F71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fqfgjTqV
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=bJ1SnldedpRAVU1UubRVHwAB8WkYZpvkfGpi5LSgQlU=;
	b=fqfgjTqVjFRtSZ3cKnZ++9UtsrgcpgkVVls/cJQPjczkX8Yt1D8YqWLmXKhCb8y2qRZWknToI
	XpGRAVD+xoDKP0TGEXiGJ878ionoEgp5/BRvWrLeJG2/EPPzCmd/tr+8a1zXyD5KLy99AYEY0sy
	ZfcTAMatFNzH8zADV1nBk7Q=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZk24zvz1T4Gw;
	Wed, 23 Dec 2026 11:30:54 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id C543840538;
	Wed, 23 Dec 2026 11:32:23 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:21 +0800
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
Subject: [RFC PATCH 64/86] KVM: arm64: pvm: Restrict memory backing and pre-fault requests
Date: Wed, 23 Dec 2026 11:29:12 +0800
Message-ID: <20261223032939.2588-65-jiangkunkun@huawei.com>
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

The guest page-table walker reads descriptors through userspace
mappings. It cannot read private pages backed by guest_memfd.

Let architectures opt out of guest_memfd without changing the default.
In PVM mode, hide the capabilities and reject both file creation and
memslots backed by guest_memfd.

Reject memslots that overlap the 512 GiB reserved for the guest
kernel at the top of the shadow address space. This affects only VMs
with 48-bit IPAs.

PVM installs only 4 KiB leaves. Report just that size and check
eager split requests against the same bitmap. Zero still disables
eager splitting.

A pre-fault request supplies a guest physical address. Building a
shadow mapping also requires the guest VA and the translation in
effect at fault time. Return zero for KVM_CAP_PRE_FAULT_MEMORY and
reject pre-fault requests with -EOPNOTSUPP.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/virt/kvm/api.rst       |  7 +++++++
 arch/arm64/include/asm/kvm_host.h    |  1 +
 arch/arm64/include/asm/kvm_pgtable.h | 18 ------------------
 arch/arm64/kvm/arm.c                 | 21 +++++++++++++++++++--
 arch/arm64/kvm/mmu.c                 |  7 ++++++-
 include/linux/kvm_host.h             |  4 ++++
 virt/kvm/kvm_main.c                  | 13 ++++++++++---
 7 files changed, 47 insertions(+), 24 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index d61b0777abe5..7bb53ed859ee 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -209,6 +209,13 @@ ioctl() at run-time.
 Creation of the VM will fail if the requested IPA size (whether it is
 implicit or explicit) is unsupported on the host.
 
+On arm64 PVM hosts, KVM_CAP_ARM_VM_IPA_SIZE reports the IPA width.
+With a 48-bit IPA, the top 512 GiB of the shadow address space is
+reserved for the guest kernel. A memory slot must end at or below
+0xff8000000000 (exclusive end address). KVM rejects slots overlapping
+this range with -EINVAL. The reservation does not overlap smaller
+IPA spaces.
+
 Please note that configuring the IPA size does not affect the capability
 exposed by the guest CPUs in ID_AA64MMFR0_EL1[PARange]. It only affects
 size of the address translated by the stage2 level (guest physical to
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index f7dd9c132191..30a82c883a2f 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1607,6 +1607,7 @@ struct kvm *kvm_arch_alloc_vm(void);
 #define __KVM_HAVE_ARCH_FINISH_DIRTY_LOG
 #define kvm_arch_dirty_ring_supported() (!is_pvm_mode())
 #define kvm_arch_manual_dirty_log_supported() (!is_pvm_mode())
+#define kvm_arch_guest_memfd_supported() (!is_pvm_mode())
 struct kvm_memory_slot;
 void kvm_arch_finish_dirty_log(struct kvm *kvm,
 			       struct kvm_memory_slot *memslot);
diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index d2ab7ee914a6..3e0068a13735 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -198,24 +198,6 @@ static inline bool kvm_level_supports_block_mapping(s8 level)
 	return level >= KVM_PGTABLE_MIN_BLOCK_LEVEL;
 }
 
-static inline u32 kvm_supported_block_sizes(void)
-{
-	s8 level = KVM_PGTABLE_MIN_BLOCK_LEVEL;
-	u32 r = 0;
-
-	for (; level <= KVM_PGTABLE_LAST_LEVEL; level++)
-		r |= BIT(kvm_granule_shift(level));
-
-	return r;
-}
-
-static inline bool kvm_is_block_size_supported(u64 size)
-{
-	bool is_power_of_two = IS_ALIGNED(size, size);
-
-	return is_power_of_two && (size & kvm_supported_block_sizes());
-}
-
 /**
  * struct kvm_pgtable_mm_ops - Memory management callbacks.
  * @zalloc_page:		Allocate a single zeroed memory page.
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 980f0eb3e8ec..89e6d0eed343 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -135,6 +135,20 @@ int kvm_arch_vcpu_should_kick(struct kvm_vcpu *vcpu)
 	return kvm_vcpu_exiting_guest_mode(vcpu) == IN_GUEST_MODE;
 }
 
+static u32 kvm_supported_block_sizes(void)
+{
+	s8 level = KVM_PGTABLE_MIN_BLOCK_LEVEL;
+	u32 r = 0;
+
+	if (is_pvm_mode())
+		return BIT(PAGE_SHIFT);
+
+	for (; level <= KVM_PGTABLE_LAST_LEVEL; level++)
+		r |= BIT(kvm_granule_shift(level));
+
+	return r;
+}
+
 int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 			    struct kvm_enable_cap *cap)
 {
@@ -186,7 +200,8 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 		if (kvm_are_all_memslots_empty(kvm)) {
 			u64 new_cap = cap->args[0];
 
-			if (!new_cap || kvm_is_block_size_supported(new_cap)) {
+			if (!new_cap || (is_power_of_2(new_cap) &&
+					 (new_cap & kvm_supported_block_sizes()))) {
 				r = 0;
 				kvm->arch.mmu.split_page_chunk_size = new_cap;
 			}
@@ -447,9 +462,11 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_IRQFD_RESAMPLE:
 	case KVM_CAP_ARM_WRITABLE_IMP_ID_REGS:
 	case KVM_CAP_ARM_SEA_TO_USER:
-	case KVM_CAP_PRE_FAULT_MEMORY:
 		r = 1;
 		break;
+	case KVM_CAP_PRE_FAULT_MEMORY:
+		r = !is_pvm_mode();
+		break;
 	case KVM_CAP_SET_GUEST_DEBUG2:
 		return KVM_GUESTDBG_VALID_MASK;
 	case KVM_CAP_COUNTER_OFFSET:
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index fc97f6d470fb..64c89f51e387 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -3213,6 +3213,11 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 	 * Prevent userspace from creating a memory region outside of the IPA
 	 * space addressable by the KVM guest IPA space.
 	 */
+	if (is_pvm_mode() &&
+	    (new->base_gfn + new->npages > (PVM_SHADOW_S1_KERNEL_BASE >> PAGE_SHIFT) ||
+	     kvm_slot_has_gmem(new)))
+		return -EINVAL;
+
 	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
 		return -EFAULT;
 
@@ -3463,7 +3468,7 @@ pre_fault_bytes_consumed(gpa_t gpa, unsigned long granule_size,
 
 int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
 {
-	if (is_protected_kvm_enabled())
+	if (is_pvm_mode() || is_protected_kvm_enabled())
 		return -EOPNOTSUPP;
 	if (!kvm_vcpu_initialized(vcpu))
 		return -ENOEXEC;
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index 668ca7fdf82b..0d8ae5b573d6 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -2632,6 +2632,10 @@ static inline bool kvm_is_private_gfn(struct kvm *kvm, gfn_t gfn)
 #endif /* kvm_arch_has_private_mem */
 
 #ifdef CONFIG_KVM_GUEST_MEMFD
+#ifndef kvm_arch_guest_memfd_supported
+#define kvm_arch_guest_memfd_supported() true
+#endif
+
 bool kvm_gmem_is_private_gfn(struct kvm *kvm, gfn_t gfn);
 bool kvm_arch_supports_gmem_init_shared(struct kvm *kvm);
 
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 7f6774c85f88..a8b3d2c51e98 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -5041,11 +5041,13 @@ static int kvm_vm_ioctl_check_extension_generic(struct kvm *kvm, long arg)
 #endif
 #ifdef CONFIG_KVM_GUEST_MEMFD
 	case KVM_CAP_GUEST_MEMFD:
-		return 1;
+		return kvm_arch_guest_memfd_supported();
 	case KVM_CAP_GUEST_MEMFD_FLAGS:
-		return kvm_gmem_get_supported_flags(kvm);
+		return kvm_arch_guest_memfd_supported() ?
+		       kvm_gmem_get_supported_flags(kvm) : 0;
 	case KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES:
-		if (!gmem_in_place_conversion || !kvm_supports_private_mem(kvm))
+		if (!kvm_arch_guest_memfd_supported() || !gmem_in_place_conversion ||
+		    !kvm_supports_private_mem(kvm))
 			return 0;
 
 		return KVM_MEMORY_ATTRIBUTE_PRIVATE;
@@ -5491,6 +5493,11 @@ static long kvm_vm_ioctl(struct file *filp,
 	case KVM_CREATE_GUEST_MEMFD: {
 		struct kvm_create_guest_memfd guest_memfd;
 
+		if (!kvm_arch_guest_memfd_supported()) {
+			r = -EOPNOTSUPP;
+			goto out;
+		}
+
 		r = -EFAULT;
 		if (copy_from_user(&guest_memfd, argp, sizeof(guest_memfd)))
 			goto out;
