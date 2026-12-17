Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507567;
	b=pITWbxeQa401hcqut9PXp484EXh3eb9k7jCkVk1q68htTmM+RGVgWoUGbAavtGyfQckK
	 5bqxArEb9KTii69zHaqWVRF8wSnUARD+2Q0JJ1MfmYoSmBFi5jv1wYDVZBwvW9kCb8Ts5
	 mtjMbqCmbEVwYFOXc6PaVvZAW0jDpPGzqQ0f0xzUZo762xIkLDuszT1Lqcw2V60lphS+N
	 EYE/VEA0MTIcb+aee9ay/FYRIByyIEe3pXurnVKsYN2P5L+/cP1oJxnVvAR2VGO7Jw/Yf
	 oOmnBFhf3Wc9HBGEHHnTi9wuvrFwTQO1i9zcSdK1Pd/fhVWWDEgbIfn44ZreMDhDB0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507567;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ucbkTwrNcDeBaM2zso/4aYHBHixdj/4GAHhBo21BBh8=;
	b=K3th6/TP+YmdlVRiFlGqh5XlqDHpQbUQlJVMiE+xfdXsj705DS3HxDg9SekhEOu13ttB
	 v0q+X4VSDoAxL2Z7IUUOK/cuXIH7tDfLySBiXhT33/f4fIuxHVz7ZzJdh27/oB3+ure4a
	 FM0xOO51yEYl03W+3JtsBF/1FE9112eG6jnA/Uj5gCerm0YKHb7xakCa3hK5muUqF+6aQ
	 Id2EEPwgrsRpcmubaC4I3Q9nSY7V4/ZITWMGjcj0fWfWeAbOizL1z4omOXgSZvJlPM5Y1
	 wL7T9XOiZB0/qx9S3WJL2wgo0QnnCI5UlaZVQ7EVVSqrs2w+JZfU579QjaZ84lYZqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O25m6hFO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2250606A33F
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 11:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2250606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O25m6hFO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 83B001A25;
	Thu, 17 Dec 2026 03:39:22 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D3B823F86F;
	Thu, 17 Dec 2026 03:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507565; bh=BvLYO9dqJUl4/HsYdVCz0gBnnZK8IoKJUptDLDoKnBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=O25m6hFOnv3r3Wq+sFdyTqeB1qyXs54jqRtqVMnKnhqWmpYWOgzKIL6D4jJYXAdbj
	 D75vDTb2Ei2iO7IQ4kNCZIDZyiYecpCwVc1con+xWGxhft8gtSKb+ertVzzJAQ4heP
	 BV1zUyv3/OIe71FbOjxHJHEJ6WLjttkGFRkJOIic=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:36 +0000
Subject: [PATCH 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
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
Message-Id: <20261217-kvm-vgicv5-fixes-v1-9-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

KVM advertises KVM_CAP_IRQFD_RESAMPLE for VGICv5 VMs. With GICv5,
hardware handles guest interrupt deactivation and there is no
maintenance interrupt to notify KVM. KVM therefore can't deassert
the resampled interrupt and signal the resamplefd, even though
userspace was told it could use this path.

Set no_irqfd_resample at the end of successful VGICv5 creation
and use it to answer the VM capability query. Userspace can then
choose an interrupt path as soon as KVM_CREATE_DEVICE succeeds,
before it initialises the VGIC.

Fixes: 9b7aa05533f1b ("KVM: arm64: gic-v5: Probe for GICv5 device")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/arm.c            | 4 +++-
 arch/arm64/kvm/vgic/vgic-init.c | 3 +++
 include/kvm/arm_vgic.h          | 1 +
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 6db64bf201feb..5aee0280561a1 100644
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

