Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272165;
	b=SdQ880gW9JzxeOJhqrkc2CAGInC2mVGlWba7/rzT8ndsHwI2w0NaWDEntU6nL+FLnvsW
	 LbMM42/nT1FvXNrPEOXWmb2n1LFBmq1ugUXLXtdcZXg3rqRvkjFKEIkU0INLWL225pUHR
	 QwuBcOplGGJjy8lZPw7piyQLCxj85g4+6Rai6hcDMr1iye/kZ+TGUanPb0R830nE8xsFD
	 GcRG4dabkisZPjEiHGk8XNQ5ZX2W+pPgBe5eax4dw5LMmTPQNVFgNEtW2TCgJALPyAu1u
	 f/gXMvVcxUHhBz+z+eGPgGBnj4pwnueSqHmOFC/TGNsKWimC8nLyz4L9CdLP+CVuEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272165;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QsmpFWdU5IJ8f5rkOwtwX4eFhae4gLgxOnIDSJ8Xa80=;
	b=DKM7BjCG6o9UH+UaUb2iWQpbsrzzkbhsBfh/faNAwM5lZcIBha8PIG8kxp+6hjeE03eu
	 l9GmKh4XlFpJNJY+BRjLOBaqEn9o0NTHUdlTof8qIDkSjzyJCJWuF8sdsfYsP/8DxQMJz
	 xJlfF85jENV75JqPx8tedr2OwjGbMkVjn1WpwHzPN6GVEgADXUg22oFOmqkDE9sSuT0eA
	 YK3TkIZxQEWLX6ftZeAsp0vcooQdx1qzi2NumBKTTgdOIazKXe5WIkex0gPm8UWFoigEK
	 OrFyuHd2tVO7kqnurYxHci+Hg8kqFxLbs41S6xHhZsLFYvIXWPfFfhOzBlJV/JGLvKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rkznPTEQ;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1FE606A68D
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 08:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1FE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rkznPTEQ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QsmpFWdU5IJ8f5rkOwtwX4eFhae4gLgxOnIDSJ8Xa80=;
	b=rkznPTEQgfIpmk0rTunMdusRZzC1eWc4mIuY04CTDuQw3K5fSbjcCikudErjfhB/oceZQjBxt
	AFHb4ZZ+qAanOxbnKqjJJFynVCLrp/TGhTcFPiyu1Ut19P5CAHCUHIpdzgqMSigJ7rLrqnlFHm6
	6rScePPZxISwqxIFo7qOq+4=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQw0g9czKm5D;
	Sat, 26 Dec 2026 16:00:56 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id F191640586;
	Sat, 26 Dec 2026 16:02:35 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:34 +0800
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
Subject: [PATCH v6 11/13] KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
Date: Sat, 26 Dec 2026 16:02:21 +0800
Message-ID: <20261226080223.1666764-12-zhengtian10@huawei.com>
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

Add KVM_CAP_ARM_HDBSS_BUFFER_SIZE, letting userspace configure the
per-vCPU HDBSS buffer size in dirty-bitmap mode.  The size is given
in bytes and must be a power of two in [SZ_4K, SZ_2M], a logical
range independent of the kernel page size.  Without configuration
the buffer defaults to one page per vCPU.

The size can be set any time HDBSS is off and takes effect at the
next enable, but while any vCPU still holds a buffer the capability
returns -EBUSY, except that setting the current size is always
allowed.  Dirty-ring mode rejects the capability entirely, as the
size is derived from the ring at vCPU creation.

Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/kvm/arm.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 include/uapi/linux/kvm.h |  1 +
 2 files changed, 52 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index e3346221457c..839593828fea 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -19,6 +19,7 @@
 #include <linux/kvm.h>
 #include <linux/kvm_irqfd.h>
 #include <linux/irqbypass.h>
+#include <linux/log2.h>
 #include <linux/sched/stat.h>
 #include <linux/psci.h>
 #include <trace/events/kvm.h>
@@ -130,6 +131,17 @@ bool is_kvm_arm_initialised(void)
 	return kvm_arm_initialised;
 }

+static bool kvm_any_vcpu_hdbss_buffer(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	kvm_for_each_vcpu(i, vcpu, kvm)
+		if (READ_ONCE(vcpu->arch.hdbss.hdbss_pg))
+			return true;
+	return false;
+}
+
 int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 			    struct kvm_enable_cap *cap)
 {
@@ -200,6 +212,37 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 		r = 0;
 		set_bit(KVM_ARCH_FLAG_EXIT_SEA, &kvm->arch.flags);
 		break;
+	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE: {
+		u64 size = cap->args[0];
+
+		if (!system_supports_hdbss())
+			break;
+		if (kvm->dirty_ring_size)
+			break;
+		if (size < KVM_ARM_HDBSS_MIN_SIZE ||
+		    size > KVM_ARM_HDBSS_MAX_SIZE)
+			break;
+		if (!is_power_of_2(size))
+			break;
+
+		/*
+		 * kvm->lock guards the size, config_lock serializes
+		 * against the HDBSS arm and VCPU_INIT paths.
+		 */
+		mutex_lock(&kvm->lock);
+		mutex_lock(&kvm->arch.config_lock);
+		if (size != kvm->arch.hdbss_buffer_size &&
+		    kvm_any_vcpu_hdbss_buffer(kvm)) {
+			/* HDBSS is on, or a disable is still freeing. */
+			r = -EBUSY;
+		} else {
+			kvm->arch.hdbss_buffer_size = size;
+			r = 0;
+		}
+		mutex_unlock(&kvm->arch.config_lock);
+		mutex_unlock(&kvm->lock);
+		break;
+	}
 	default:
 		break;
 	}
@@ -518,6 +561,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		else
 			r = KVM_ARM_EAGER_SPLIT_CHUNK_SIZE_DEFAULT;
 		break;
+	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE:
+		if (kvm)
+			r = kvm->arch.hdbss_buffer_size;
+		else if (system_supports_hdbss())
+			r = KVM_ARM_HDBSS_MAX_SIZE;
+		else
+			r = 0;
+		break;
 	case KVM_CAP_ARM_SUPPORTED_BLOCK_SIZES:
 		r = kvm_supported_block_sizes();
 		break;
diff --git a/include/uapi/linux/kvm.h b/include/uapi/linux/kvm.h
index b215aaa50b3c..28d3cfcb72d7 100644
--- a/include/uapi/linux/kvm.h
+++ b/include/uapi/linux/kvm.h
@@ -1005,6 +1005,7 @@ struct kvm_enable_cap {
 #define KVM_CAP_ARM_PMU_V3_STRICT 251
 #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
 #define KVM_CAP_IOEVENTFD_POST_WRITE 253
+#define KVM_CAP_ARM_HDBSS_BUFFER_SIZE 254

 struct kvm_irq_routing_irqchip {
 	__u32 irqchip;
--
2.33.0

