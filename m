Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608270;
	b=o2KrvDfg1kxncXG18I/3wTIlzs8j2kIxd4T/EWBAHFq7+IuumAwH7eiKqYZDTCzYfDCn
	 4oxyrNgo+DKVTj9dfmUE1uGmdkvW3nBfwrrRQc7zr3OmwNrhGUIy0TdD3bdqoIcnLXJfn
	 DRvLpE2oMSdoruQOxl+mrNnWsGta9Dv02c/AsPMG12FVOYkJbTiaKR+bEbCLt7kQY+VTw
	 Z/qJM7mg3hUQI6YRruCyZzf65HJ5ScNe9q5WC4psELtf7rDT5OVBxuCVuqo8rzuc81ojt
	 fg5XbplNghWcc46yqFjvBN0uI6PcLMsGqGqXnLAZ0CasvNlfuxcNjZQuCOXJbGOjTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608270;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vt17WgbNnwn8Z44XiICa+ipRKVPjIAVEEdTxy63l2DQ=;
	b=fKZ+l71IvgiedcMHvy+baZSRJwcCxPuxCUl6U3gUKEdJu5RklCUaTfk+NzCo+BcD6cXL
	 nuc7mTMCpBcqbMUcrjJq0JtaXZ0ZD8O0F5FJdNH3ITlXS6CU/6T6AhB1IFE2dUm/OMRmm
	 hr690cFMAQSrusrTfDkGYIpJBx10op3x1luXyRtN23PkFQRpERSJbeWVkLZru2W0yybBc
	 arQBdcVTBLlczsCC1bq8T7tvq9TVlF6grq2nFoyl4TawVM6rqgHAMYM2O+EzN0c91b/zn
	 EzHvDqhg+ti/pqQfxYqXJN+jucj6QuHoCieCwB3I/fIO8VmIOgOvuhJv+6BPVe8S5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jg+GXjqU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBF88606A332
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 15:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF88606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jg+GXjqU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 67EC51AC1;
	Fri, 18 Dec 2026 07:37:45 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 861813F86F;
	Fri, 18 Dec 2026 07:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608268; bh=ikP0Zcl2PauhcNb0N5lQ6naMEhbyYgYJCth7dGq1yMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jg+GXjqUUx4jG8qcuZ58vsmYpOo8ce1ox8NvEkoQzF2zrm/W15Whw/NduhFT75iFd
	 mmw5c/mt3bwz1ind82MDa0Kn5TD3dUn2i5J6ST4l2UOw9o/iVmhIWuAO4yVfsHONn2
	 54fD/vZ6v+/U//o1x9vWxhKAZ69GT37Xt7DJ4XkM=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:59 +0000
Subject: [PATCH v2 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
 unsupported
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-9-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

KVM advertises irqfd resampling for VGICv5 VMs, but GICv5 hardware
handles guest interrupt deactivation without notifying KVM. This
leaves KVM unable to deassert the interrupt and signal the resamplefd.

Set no_irqfd_resample on successful VGICv5 creation so the VM's
KVM_CAP_IRQFD_RESAMPLE query returns zero as soon as KVM_CREATE_DEVICE
succeeds, before VGIC initialisation.

Return EINVAL for KVM_IRQFD assignments with KVM_IRQFD_FLAG_RESAMPLE
once the VGICv5 is initialised. Plain irqfds remain available and
the /dev/kvm capability query continues to report support.

Fixes: 9b7aa05533f1b ("KVM: arm64: gic-v5: Probe for GICv5 device")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/arm.c            | 17 ++++++++++++++++-
 arch/arm64/kvm/vgic/vgic-init.c |  3 +++
 include/kvm/arm_vgic.h          |  1 +
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 6db64bf201feb..1c748492a4bbd 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -410,6 +410,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_IRQCHIP:
 		r = vgic_present;
 		break;
+	case KVM_CAP_IRQFD_RESAMPLE:
+		r = !kvm || !kvm->arch.vgic.no_irqfd_resample;
+		break;
 	case KVM_CAP_IOEVENTFD:
 	case KVM_CAP_USER_MEMORY:
 	case KVM_CAP_DESTROY_MEMORY_REGION_WORKS:
@@ -427,7 +430,6 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_VCPU_ATTRIBUTES:
 	case KVM_CAP_PTP_KVM:
 	case KVM_CAP_ARM_SYSTEM_SUSPEND:
-	case KVM_CAP_IRQFD_RESAMPLE:
 	case KVM_CAP_COUNTER_OFFSET:
 	case KVM_CAP_ARM_WRITABLE_IMP_ID_REGS:
 	case KVM_CAP_ARM_SEA_TO_USER:
@@ -1131,6 +1133,19 @@ bool kvm_arch_intc_initialized(struct kvm *kvm)
 	return vgic_initialized(kvm);
 }
 
+bool kvm_arch_irqfd_allowed(struct kvm *kvm, struct kvm_irqfd *args)
+{
+	/*
+	 * Plain irqfds work with all VGIC models. Resampling needs an
+	 * interrupt deactivation notification, which VGICv5 cannot
+	 * readily provide.
+	 */
+	if (!(args->flags & KVM_IRQFD_FLAG_RESAMPLE))
+		return true;
+
+	return !kvm->arch.vgic.no_irqfd_resample;
+}
+
 void kvm_pause_vcpu(struct kvm_vcpu *vcpu)
 {
 	DECLARE_BITMAP(vcpu_bitmap, KVM_MAX_VCPUS) = { };
diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b7420..0ae1ed7cd210f 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -217,6 +217,9 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		 * time they will be correct.
 		 */
 		kvm_timer_init_vm(kvm);
+
+		/* VGICv5 doesn't notify KVM when an interrupt is deactivated. */
+		kvm->arch.vgic.no_irqfd_resample = true;
 	}
 
 	goto out_unlock;
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 02921824b005c..9008a7dd0b9c1 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -459,6 +459,7 @@ struct vgic_dist {
 
 	/* Do injected MSIs require an additional device ID? */
 	bool			msis_require_devid;
+	bool			no_irqfd_resample;
 
 	int			nr_spis;
 

-- 
2.34.1

