Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996744;
	b=4lgHxtfAoO/PIoCrYtYZeITMZFpqd4ZZ6/4guE+kpB5K6dBhmgDzYxFtD/4RsmMqwMHF
	 xDyWFHdIAct9BFuZlSYlkXEO4JTpKLbExS56cxNDIvnftdwWykgIJ0K63HcfApQRP5bVP
	 wQKIlCW4LX/BCOLR1jnmTTtIWph65Rl9FKWFdNC++wdAM45oGJE3188/kpNAJ72yMDiuy
	 fbKk/x7QDovXk4i3M4MNqSNPou2Kd6jpGG7Jnz9ncBW14n5AgEyLGKNphiwvxA9/CAJuy
	 C2HNmjuqO+djUTN7h/sNT9smWBGrfUzBoaQwm7CTz3tcM78tToaw7IsqK/NsGfWPn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996744;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=il9l/Nor4SNitI9kV2bs7M5TcDnoF4jRoPlqqYdvsgw=;
	b=f3Gj8m8vbwamYNo8trGJyk2cVg+umXhsrESLhVGTAIzNrgTZ40rO8HIEIulNN/zB/GOS
	 7huc7GWGC7rTYV+gHlYBUtWRjM1uASRgjtTCgITTOJzzsRUpRbE1UEmRgMBswQ+0DGVFr
	 UaHRo35G6IVkk8TT35mAE2zKo9S3JTNSgxnsAoHhJKPvbyn3CFl4rpC+HwpDr886Du1gE
	 2cTp/gHBcyOoY3fXi1YUtscnhq/0Lzi7aeNuawvcBzbB5B3qOOga4NLXHD2kdWEGUvvFM
	 oB8bKGu6dvBJQRJe9Wc/LC4J+onH1+BnAIyVsj06cPPTSs546EmVse5vY0zba2eu/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YD9pnXic;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6390260A5BE1
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6390260A5BE1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YD9pnXic
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=il9l/Nor4SNitI9kV2bs7M5TcDnoF4jRoPlqqYdvsgw=;
	b=YD9pnXicCxW24oQYXPuxfn/u6JykpFgfo5LDlEogo3nHoKIkRTgJ9LYYQrNq/hoKVm4eBtG4K
	dx5+45ArW0kdZcTmxdG1bgS4sYQSPaJpgjXZKTUCtxM8TMONKO0RiXXARBdOk+WHGF9p3SinNqT
	d4TyZXPdET8eOdUk6mSDxBI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZF5zYHzpStH;
	Wed, 23 Dec 2026 11:30:29 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 9A8B9202E6;
	Wed, 23 Dec 2026 11:32:21 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:19 +0800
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
Subject: [RFC PATCH 63/86] KVM: Allow architectures to restrict dirty logging modes
Date: Wed, 23 Dec 2026 11:29:11 +0800
Message-ID: <20261223032939.2588-64-jiangkunkun@huawei.com>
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

The PVM shadow MMU supports bitmap snapshots with guest memory
writers paused. It cannot rearm shadow mappings on dirty ring reset
or support concurrent manual write protection. Advertising these
modes could cause userspace to miss guest writes.

Let architectures opt out of dirty rings and manual protection in
both capability discovery and enablement. Retain the existing defaults
and opt out in arm64 PVM mode.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |  2 ++
 include/linux/kvm_host.h          |  8 ++++++++
 virt/kvm/kvm_main.c               | 16 ++++++++++++----
 3 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 06a6d639dadd..f7dd9c132191 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1605,6 +1605,8 @@ struct kvm *kvm_arch_alloc_vm(void);
 #define __KVM_HAVE_ARCH_FLUSH_REMOTE_TLBS_RANGE
 
 #define __KVM_HAVE_ARCH_FINISH_DIRTY_LOG
+#define kvm_arch_dirty_ring_supported() (!is_pvm_mode())
+#define kvm_arch_manual_dirty_log_supported() (!is_pvm_mode())
 struct kvm_memory_slot;
 void kvm_arch_finish_dirty_log(struct kvm *kvm,
 			       struct kvm_memory_slot *memslot);
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fdd1b46861a7..668ca7fdf82b 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1615,6 +1615,14 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 					unsigned long mask);
 void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot);
 
+#ifndef kvm_arch_dirty_ring_supported
+#define kvm_arch_dirty_ring_supported() true
+#endif
+
+#ifndef kvm_arch_manual_dirty_log_supported
+#define kvm_arch_manual_dirty_log_supported() true
+#endif
+
 /*
  * Finish deferred write protection after clearing a dirty-log batch. Called
  * with mmu_lock held, before the final TLB flush.
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 8f6fa9aef2c5..7f6774c85f88 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -4998,7 +4998,8 @@ static int kvm_vm_ioctl_check_extension_generic(struct kvm *kvm, long arg)
 #endif
 #ifdef CONFIG_KVM_GENERIC_DIRTYLOG_READ_PROTECT
 	case KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2:
-		return KVM_DIRTY_LOG_MANUAL_CAPS;
+		return kvm_arch_manual_dirty_log_supported() ?
+			KVM_DIRTY_LOG_MANUAL_CAPS : 0;
 #endif
 #ifdef CONFIG_HAVE_KVM_IRQ_ROUTING
 	case KVM_CAP_IRQ_ROUTING:
@@ -5014,18 +5015,21 @@ static int kvm_vm_ioctl_check_extension_generic(struct kvm *kvm, long arg)
 		return KVM_USER_MEM_SLOTS;
 	case KVM_CAP_DIRTY_LOG_RING:
 #ifdef CONFIG_HAVE_KVM_DIRTY_RING_TSO
-		return KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn);
+		return kvm_arch_dirty_ring_supported() ?
+			KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn) : 0;
 #else
 		return 0;
 #endif
 	case KVM_CAP_DIRTY_LOG_RING_ACQ_REL:
 #ifdef CONFIG_HAVE_KVM_DIRTY_RING_ACQ_REL
-		return KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn);
+		return kvm_arch_dirty_ring_supported() ?
+			KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn) : 0;
 #else
 		return 0;
 #endif
 #ifdef CONFIG_NEED_KVM_DIRTY_RING_WITH_BITMAP
 	case KVM_CAP_DIRTY_LOG_RING_WITH_BITMAP:
+		return kvm_arch_dirty_ring_supported();
 #endif
 	case KVM_CAP_BINARY_STATS_FD:
 	case KVM_CAP_SYSTEM_EVENT_DATA:
@@ -5144,6 +5148,9 @@ static int kvm_vm_ioctl_enable_cap_generic(struct kvm *kvm,
 	case KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2: {
 		u64 allowed_options = KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE;
 
+		if (!kvm_arch_manual_dirty_log_supported())
+			return -EINVAL;
+
 		if (cap->args[0] & KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE)
 			allowed_options = KVM_DIRTY_LOG_MANUAL_CAPS;
 
@@ -5179,7 +5186,8 @@ static int kvm_vm_ioctl_enable_cap_generic(struct kvm *kvm,
 	case KVM_CAP_DIRTY_LOG_RING_WITH_BITMAP: {
 		int r = -EINVAL;
 
-		if (!IS_ENABLED(CONFIG_NEED_KVM_DIRTY_RING_WITH_BITMAP) ||
+		if (!kvm_arch_dirty_ring_supported() ||
+		    !IS_ENABLED(CONFIG_NEED_KVM_DIRTY_RING_WITH_BITMAP) ||
 		    !kvm->dirty_ring_size || cap->flags)
 			return r;
 
