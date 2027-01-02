Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912344;
	b=PewKbBZMs9R3xshqAHUyNlJhfynW4hC+n/1+OMNSjtlzqmmeGeNHOT994MrZWlLmTb0y
	 txHc07LPmgOsj88OsxysxcUKRSaWaxQ/cLB3N7g2OAeh6jg6ROWPxhB7/znt8J1GPb/yz
	 bTq2JrT89gTFzzn7MAjdR3pm+c8w1OTKXkSetk4lUUN5RUa3awYpiqqgn0vR/gKcPY6A2
	 y6oaH2iJn1/v5BI4VDF1GnwHOJSYtdSXkNdINXXXOVlTzya+I9y/w2JvNrv081BLIW43a
	 Gex9GSJBUNUQCLYRfu8KwMGFJi0e6w5MaQ1QgU7iy1dOxgbysI7SPtWkSwc//65gVNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a9cj4xKdJiS+OrUZ0F6GeFaC6ttMuttFH9B5glZO7bY=;
	b=CZNj4XAmbefxJyehM210eH+w0mX/PM/T+SDL9c0MYwTIJQEbQMcpy0Iu2Wco4vzbHh/3
	 1V6sub6bAGJQST+in+AJOJ4olZbugxuseHNsOyYaJWsOzzcwrW+Sw5YXyV4phw5+4phD8
	 wklE2DGVQkgrLsSDMY+pCXbMg8iChuzoi/B20MfwVXN3rQ3vVh4FVDEvaak3VVtFHEViY
	 9Lv/iPsoKQDZIA9SECc1+cZgaM/UA0ZVyin4khXE/xBBuJ20D6dWOGlAYkw+hwKGrNjWg
	 wx31hUCIL9f6AecUykxaYyDPnZUwDXBsfccrFfxcqRAZvpp/+5951VSt4zseaQ4KPZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNSgxMiQ;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2529606A683
	for <kvmarm@lists.linux.dev>; Sat,  2 Jan 2027 17:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2529606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNSgxMiQ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3702814a12.1
        for <kvmarm@lists.linux.dev>; Sat, 02 Jan 2027 09:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798912343; x=1799517143; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a9cj4xKdJiS+OrUZ0F6GeFaC6ttMuttFH9B5glZO7bY=;
        b=ZNSgxMiQ8Lo7Vwx+GfsY6cddgybMWCicfzuxbGhicXEzrkF00bmky8AU9JAPuO8w8k
         VnmUNnTOCcAfGwy+VW+NYoKI5MRH4cXPxlnqRFhk7jG+d0mQR5z11ecD3vDUciLsDJef
         Edx8A0hG56O+L/GIYfNLA3fIaZpbe2uDftkxdbRHSolkY6G9xSyw92evUGEP8W/PnT8/
         YEkCaly9xvtWCE5b+cvNxnCv8ws1EM2b5jPVjEz5tUW/4fBUGkFgXzGjTCDKYv1hi5HN
         TprjzWrKJzon8HL4olyvdniD0fOXABJHM+ED3svxMvyYXX4Dc1xowmDtDs7ze+WjpbLs
         doYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798912343; x=1799517143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9cj4xKdJiS+OrUZ0F6GeFaC6ttMuttFH9B5glZO7bY=;
        b=KuJq0GCxzMu+TABuCKy/wrBuZca7gTLd3fFrhtCHjN+IEq2k2VrLdlvdP7OtCz38wx
         8UNHgTY7qPUWzij+0Ve5Kdms4C02HRJPUuC1gJEg5ueplZ5+3filh7O1Guk1AQ6tvj1c
         4PWxIGKqETMglLCkReZxVa5ULX7apc+IPowILq5jFRqzmSgxrqUo2tJVqW1pNI/I8ARb
         Ui12bk7NQL22zm/2mipSDrE87EmXuuj3vedDgmN1CFvX3W2w/pXBpJaeFYbEEyUN2VxB
         awNPSg9t+Z7WUk+uL4v0lWg/D0B27+FHIaHEgYIQcnPYaw92eDK8L+FlPFmEQxVkExoQ
         CFDg==
X-Forwarded-Encrypted: i=1; AL+hErH8K4gaInE4nJUGV7bNcj0rnq+sEZ9c/DZuZpLfaDTtQBKNHUxd3j4qMEk+sxqQrfyMI9MVNkk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEMATYlrJPJg5delZXEnSGYCvmkxpswZFmCpRLaLTfr60kB0ssz
	RAUukSIccLhacHU5R9slyhcwGpio7Uzy1BIhFUoHyL1YOZVvK1skRYhp
X-Gm-Gg: AZFdTZen5/qkyosZmV3VFC7Lbyhn2vXJ+0ppmvZZdlSXzYQavqkbrnUG6dJ83nU8BTX
	sRSG45EsmnJZwPTEZv4OH3sParYKsGax57Kj7msdo0GIUw8pmznYH8A7R3WQjumzuLZ6wSikM7I
	limT2HVwyUCo7TmSowStFVhz26Y46MkoatyF30KTM06p6Pprwrs91H8o700Zf4p18BizjKnhqp9
	Jf5qv1QFniwrMzOXluq7aIeKORH8pKS+FTFMrstddjKQSatvFKjxlqq1AwMGTy+K00nR5ECS3OT
	IIACav22v6zxdDe6j4GQsGkCDw80TVWz9+T1ufjl+X0YiF8+TNMmxdOFIbQSKiF62DcbY8xbEnF
	kSHotlumsKlakXSWKqKSCBmoeM+mb7Wmw8+Y20uc7wfoCH5gWiFU0d9DXdMFlubstQ/3h62lx4i
	32uLcwHBrNQ1rzan4NUtNZ2r+xBnOUrR5WUKxM4UyqhIFum6DRi/36hRm38DhEJ58PLDfckwGyQ
	/wuL1+L2DrYUzoBblimO+2HVCfoA9hn2Bix45c02sbb8pL0gogEzRE9aALTB8KKErEAj0S7+2ax
	1DhrqHqxVNRDEHZrUwRn2PBaGfE9XlrimAG+d0LXLp4UoUoA2L0WnQc8MWhR1XMyeuKGhK8ehuK
	/
X-Received: by 2002:a17:90b:3c90:b0:3bb:9924:d296 with SMTP id 98e67ed59e1d1-3bbbb4a13a9mr29599026a91.21.1798912343072;
        Sat, 02 Jan 2027 09:52:23 -0800 (PST)
Received: from blacktop.gemsbok-skate.ts.net ([2406:7400:51:ccb2:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm61046508a91.8.2027.01.02.09.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:52:22 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: nv: Don't halt the guest from the nested vgic sync
Date: Sat,  2 Jan 2027 23:22:12 +0530
Message-ID: <20270102175215.686315-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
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

When an L2 guest deactivates an interrupt whose list register has the HW
bit set, vgic_v3_sync_nested() passes the deactivation on to the L1
interrupt with vgic_v3_deactivate(). If that L1 interrupt is itself in a
list register, possibly on another vCPU, vgic_v3_deactivate() falls back
to vgic_mmio_write_cactive(), which takes the config_lock mutex and, for
an SPI, then waits in kvm_arm_halt_guest() until all vCPUs have left the
guest.

This is fine for the callers that handle a trap, but the nested sync runs
from kvm_vgic_sync_hwstate(), with interrupts and preemption disabled:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0
  Call trace:
   __might_sleep+0x44/0x74
   __mutex_lock+0x5c/0xb18
   vgic_mmio_write_cactive+0x38/0x160
   vgic_v3_deactivate+0x124/0x208
   vgic_v3_sync_nested+0xec/0x39c
   kvm_vgic_sync_hwstate+0x104/0x128
   kvm_arch_vcpu_ioctl_run+0x228/0xb3c

It is also a deadlock. If another vCPU owns config_lock and is waiting in
kvm_arm_halt_guest() for this CPU to take its IPI, this CPU spins on the
mutex with interrupts disabled and never does. An L1 guest hypervisor can
get a host with nested virtualization enabled into that state.

Split the part that doesn't sleep out of vgic_v3_deactivate(). When the
nested sync finds the L1 interrupt in a list register, only record which
L1 LR it came from, and finish the deactivation from the run loop once
preemption is enabled again. The vCPU doesn't run in between, and its LRs
are in memory, so they still hold the interrupt number.

Annotate vgic_v3_deactivate() with might_sleep(), as it only sleeps when
the interrupt happens to be in a list register.

Found by code review with an AI coding assistant, which also helped to
write the fix. Reproduced on v7.4, without changing the kernel, under QEMU
TCG with GICv3 and nested virtualization: the splat above, and a soft
lockup when another vCPU keeps config_lock busy. With the fix the same
reproducer runs clean, and the vgic_irq and vgic_init selftests still pass.
Not tested on hardware. The reproducer is available on request.

Fixes: 6dd333c8942b ("KVM: arm64: GICv3: nv: Plug L1 LR sync into deactivation primitive")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 arch/arm64/kvm/arm.c                 |  2 ++
 arch/arm64/kvm/vgic/vgic-v3-nested.c | 27 +++++++++++++++++++++++-
 arch/arm64/kvm/vgic/vgic-v3.c        | 31 ++++++++++++++++++++++++----
 arch/arm64/kvm/vgic/vgic.c           |  7 +++++++
 arch/arm64/kvm/vgic/vgic.h           |  2 ++
 include/kvm/arm_vgic.h               |  4 ++++
 6 files changed, 68 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a6d6c39a1..7720a71cb 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1567,6 +1567,8 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 
 		preempt_enable();
 
+		kvm_vgic_sync_hwstate_deferred(vcpu);
+
 		/*
 		 * The ARMv8 architecture doesn't give the hypervisor
 		 * a mechanism to prevent a guest from dropping to AArch32 EL0
diff --git a/arch/arm64/kvm/vgic/vgic-v3-nested.c b/arch/arm64/kvm/vgic/vgic-v3-nested.c
index 82bfc4d4f..416c287af 100644
--- a/arch/arm64/kvm/vgic/vgic-v3-nested.c
+++ b/arch/arm64/kvm/vgic/vgic-v3-nested.c
@@ -305,8 +305,14 @@ void vgic_v3_sync_nested(struct kvm_vcpu *vcpu)
 		 * If we had a HW lr programmed by the guest hypervisor, we
 		 * need to emulate the HW effect between the guest hypervisor
 		 * and the nested guest.
+		 *
+		 * If the L1 interrupt is itself in an LR, deactivating it
+		 * requires stopping the whole VM, which we can't do with
+		 * interrupts disabled. Leave that to
+		 * vgic_v3_sync_nested_deferred().
 		 */
-		vgic_v3_deactivate(vcpu, FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
+		if (!vgic_v3_deactivate_atomic(vcpu, FIELD_GET(ICH_LR_PHYS_ID_MASK, lr)))
+			vcpu->arch.vgic_cpu.nested_deact_lrs |= BIT(i);
 	}
 
 	/* We need these to be synchronised to generate the MI */
@@ -320,6 +326,25 @@ void vgic_v3_sync_nested(struct kvm_vcpu *vcpu)
 	vgic_v3_nested_update_mi(vcpu);
 }
 
+/*
+ * Finish the deactivations that vgic_v3_sync_nested() could not perform.
+ * The guest hasn't run since, so the in-memory LRs still hold the pINTIDs.
+ */
+void vgic_v3_sync_nested_deferred(struct kvm_vcpu *vcpu)
+{
+	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	unsigned long lrs = vgic_cpu->nested_deact_lrs;
+	int i;
+
+	vgic_cpu->nested_deact_lrs = 0;
+
+	for_each_set_bit(i, &lrs, kvm_vgic_global_state.nr_lr) {
+		u64 lr = __vcpu_sys_reg(vcpu, ICH_LRN(i));
+
+		vgic_v3_deactivate(vcpu, FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
+	}
+}
+
 static void vgic_v3_create_shadow_state(struct kvm_vcpu *vcpu,
 					struct vgic_v3_cpu_if *s_cpu_if)
 {
diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
index 65b77fb35..16e50e03a 100644
--- a/arch/arm64/kvm/vgic/vgic-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-v3.c
@@ -194,13 +194,18 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
 	}
 }
 
-void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
+/*
+ * Returns false if the interrupt sits in an LR and the caller cannot sleep,
+ * in which case nothing has been done and the deactivation must be retried
+ * from a context that can.
+ */
+static bool __vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val, bool can_sleep)
 {
 	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
 	struct vgic_v3_cpu_if *cpuif = &vgic_cpu->vgic_v3;
 	u32 model = vcpu->kvm->arch.vgic.vgic_model;
 	struct kvm_vcpu *target_vcpu = NULL;
-	bool mmio = false, is_v2_sgi;
+	bool mmio = false, done = true, is_v2_sgi;
 	struct vgic_irq *irq;
 	unsigned long flags;
 	u64 lr = 0;
@@ -219,7 +224,7 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
 	 */
 	if (!(cpuif->vgic_vmcr & ICH_VMCR_EL2_VEOIM_MASK) ||
 	    val >= vcpu->kvm->arch.vgic.nr_spis + VGIC_NR_PRIVATE_IRQS)
-		return;
+		return true;
 
 	/* Make sure we're in the same context as LR handling */
 	local_irq_save(flags);
@@ -263,7 +268,12 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
 		 * observe yet... Big hammer time.
 		 */
 		if (irq->on_lr) {
-			mmio = true;
+			if (can_sleep) {
+				mmio = true;
+			} else {
+				target_vcpu = NULL;
+				done = false;
+			}
 			goto put;
 		}
 
@@ -300,6 +310,19 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
 	/* Force the ap_list to be pruned */
 	if (target_vcpu)
 		kvm_make_request(KVM_REQ_VGIC_PROCESS_UPDATE, target_vcpu);
+
+	return done;
+}
+
+void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
+{
+	might_sleep();
+	__vgic_v3_deactivate(vcpu, val, true);
+}
+
+bool vgic_v3_deactivate_atomic(struct kvm_vcpu *vcpu, u64 val)
+{
+	return __vgic_v3_deactivate(vcpu, val, false);
 }
 
 /* Requires the irq to be locked already */
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index 58397881e..d6c957615 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -1114,6 +1114,13 @@ void kvm_vgic_sync_hwstate(struct kvm_vcpu *vcpu)
 		vgic_prune_ap_list(vcpu);
 }
 
+/* Complete the part of the sync that can't be done with interrupts disabled */
+void kvm_vgic_sync_hwstate_deferred(struct kvm_vcpu *vcpu)
+{
+	if (unlikely(vcpu->arch.vgic_cpu.nested_deact_lrs))
+		vgic_v3_sync_nested_deferred(vcpu);
+}
+
 /* Sync interrupts that were deactivated through a DIR trap */
 void kvm_vgic_process_async_update(struct kvm_vcpu *vcpu)
 {
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 71c481ddd..925dd850a 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -340,6 +340,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu);
 void vgic_v3_populate_lr(struct kvm_vcpu *vcpu, struct vgic_irq *irq, int lr);
 void vgic_v3_clear_lr(struct kvm_vcpu *vcpu, int lr);
 void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val);
+bool vgic_v3_deactivate_atomic(struct kvm_vcpu *vcpu, u64 val);
 void vgic_v3_configure_hcr(struct kvm_vcpu *vcpu, struct ap_list_summary *als);
 void vgic_v3_set_vmcr(struct kvm_vcpu *vcpu, struct vgic_vmcr *vmcr);
 void vgic_v3_get_vmcr(struct kvm_vcpu *vcpu, struct vgic_vmcr *vmcr);
@@ -500,6 +501,7 @@ static inline bool kvm_has_gicv5(struct kvm *kvm)
 
 void vgic_v3_flush_nested(struct kvm_vcpu *vcpu);
 void vgic_v3_sync_nested(struct kvm_vcpu *vcpu);
+void vgic_v3_sync_nested_deferred(struct kvm_vcpu *vcpu);
 void vgic_v3_load_nested(struct kvm_vcpu *vcpu);
 void vgic_v3_put_nested(struct kvm_vcpu *vcpu);
 void vgic_v3_handle_nested_maint_irq(struct kvm_vcpu *vcpu);
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 4b2c41917..3624b2f3d 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -675,6 +675,9 @@ struct vgic_cpu {
 
 	/* Cache guest interrupt ID bits */
 	u32 num_id_bits;
+
+	/* L1 LRs whose HW deactivation must wait until we can sleep */
+	u16 nested_deact_lrs;
 };
 
 extern struct static_key_false vgic_v2_cpuif_trap;
@@ -732,6 +735,7 @@ u64 vgic_v3_get_misr(struct kvm_vcpu *vcpu);
 
 bool kvm_vcpu_has_pending_irqs(struct kvm_vcpu *vcpu);
 void kvm_vgic_sync_hwstate(struct kvm_vcpu *vcpu);
+void kvm_vgic_sync_hwstate_deferred(struct kvm_vcpu *vcpu);
 void kvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu);
 void kvm_vgic_reset_mapped_irq(struct kvm_vcpu *vcpu, u32 vintid);
 void kvm_vgic_process_async_update(struct kvm_vcpu *vcpu);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

