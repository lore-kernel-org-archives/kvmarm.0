Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565297;
	b=kz9sIbJBha6/ZnWGOvEAtfOH4lXRfDdbIQzWo9C5Kg0y0VVVv1L/ti0Mbxl4607Umql6
	 Zxz1fRFmWJcQnhT2uoKtE3Dd9EgoDnWjS4futWQQZ2P5JJR1mR0v1+mgA/rRutdUG5Xo6
	 /JbLySMixxvO7Cqfi7nqiRglyfjcUcbASqWhUwSGajycXLKWPDk05XM9eTsdGskB78qhH
	 4v2xTkfqR8pBCu8bW97JdS2ENs7iczGC3800e/qmiqI5YBHPqFzVIpYvN6ssIyNLRIXWl
	 /tpS7v3bE5dB40LDCe7kMcicbrblfPuvM5TH7yvjoF5gPkBD/iY+Nrr7pIF7Oo3CjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565297;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KpFcAxw843mVaX1c324ptzekJ/C/kunB3xAkqJZaVTg=;
	b=On4USAt/fqmjSBcGkMgfQvOA44En7QcgSQzkpX0TL9kKKJJz5trQeAK+C6Cyj+OsVGwu
	 zxABZz08nHAUTDNyqHcZ9R2cbcj2oiKMA/xHWfw341Phgujpx5k5i+TFZN/9YSg/Ax+4G
	 2+tCEAI1xisBBCCk1VrL4l6knmscgqZYr8gyUJUd/bDOT6L0V6ty2bfEbIITriic4bzww
	 Fvf6g0YO4S8kGzioU/2xERP92jCWhC+TLmVye5jc3SQ5SMwQhN/7jX3bVmatzUB0PCEGC
	 6IdYH5+bRKa05kjW6EHKTPN1o4BzKY3G2K0z/xgAmnP6st0MpU0NgBhqGMXUnyWaBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sfvo91z2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADAA1606A321
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAA1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sfvo91z2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 524581477;
	Sun,  6 Dec 2026 05:54:53 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 20D383F632;
	Sun,  6 Dec 2026 05:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565296; bh=XuCkpP1LvetaHai3PmvS7vn75ZfXWiQvHxMV3BX7TT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sfvo91z2mno4EUPmRm8Ai5tHhztXEgpVBy0sOLOcXp/YjXC+f6p2YTK2i9ASa4mDg
	 hRarQUBsBXj2Yr5gtzPiL4rFi0mqHqCi6qRzLLh0Urzi6ee0BQRMyVkjjJA8HtPVrS
	 8T0OM3d4VyMRORvtNVxqHw3enJvzX5uF9pXINkMo=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 06/10] KVM: arm64: vgic: Pass the enable state of HW SGIs to the ITS
Date: Sun,  6 Dec 2026 13:53:50 +0000
Message-Id: <20261206135354.1519499-7-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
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

With direct vSGIs, the ITS holds each SGI's enable state in the vPE's
sgi_config. Guest writes to GICR_ISENABLER0/ICENABLER0 currently use
enable_irq()/disable_irq_nosync() on the host IRQ, while userspace
accessors do not update the ITS at all.

Because vgic_v4_enable_vsgis() only activates the host IRQs, their
descriptors remain disabled and masked. disable_irq_nosync() therefore
only bumps the disable depth and never reaches the ITS, leaving the SGI
enabled in hardware.

Update sgi_config and send a VSGI command for both guest and userspace
enable/disable writes, matching group and priority updates. On failure,
the hardware enable state is unknown, so mark the VM dead and return
-EIO to userspace (a guest vCPU exits on KVM_REQ_VM_DEAD). Group and
priority updates continue to only warn.

Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-mmio.c | 69 ++++++++++++++++++++++++---------
 1 file changed, 51 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio.c b/arch/arm64/kvm/vgic/vgic-mmio.c
index fddb9da0403d..af84f18d057b 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio.c
@@ -66,6 +66,22 @@ static void vgic_update_vsgi(struct vgic_irq *irq)
 	WARN_ON(its_prop_update_vsgi(irq->host_irq, irq->priority, irq->group));
 }
 
+/*
+ * Must be called with the irq_lock held. On failure, the caller must mark
+ * the VM dead once it has dropped the lock.
+ */
+static int vgic_set_hw_sgi_enable(struct vgic_irq *irq, bool enable)
+{
+	struct its_vpe *vpe = &irq->target_vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
+
+	if (irq->enabled == enable)
+		return 0;
+
+	irq->enabled = enable;
+	vpe->sgi_config[irq->intid].enabled = enable;
+	return its_prop_update_vsgi(irq->host_irq, irq->priority, irq->group);
+}
+
 void vgic_mmio_write_group(struct kvm_vcpu *vcpu, gpa_t addr,
 			   unsigned int len, unsigned long val)
 {
@@ -126,17 +142,14 @@ void vgic_mmio_write_senable(struct kvm_vcpu *vcpu,
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
 		if (irq->hw && vgic_irq_is_sgi(irq->intid)) {
-			if (!irq->enabled) {
-				struct irq_data *data;
-
-				irq->enabled = true;
-				data = &irq_to_desc(irq->host_irq)->irq_data;
-				while (irqd_irq_disabled(data))
-					enable_irq(irq->host_irq);
-			}
+			int ret = vgic_set_hw_sgi_enable(irq, true);
 
 			raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 			vgic_put_irq(vcpu->kvm, irq);
+			if (ret) {
+				kvm_vm_dead(vcpu->kvm);
+				return;
+			}
 
 			continue;
 		} else if (vgic_irq_is_mapped_level(irq)) {
@@ -167,20 +180,24 @@ void vgic_mmio_write_cenable(struct kvm_vcpu *vcpu,
 			     unsigned long val)
 {
 	u32 intid = VGIC_ADDR_TO_INTID(addr, 1);
-	int i;
+	int i, ret = 0;
 	unsigned long flags;
 
 	for_each_set_bit(i, &val, len * 8) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, intid + i);
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
-		if (irq->hw && vgic_irq_is_sgi(irq->intid) && irq->enabled)
-			disable_irq_nosync(irq->host_irq);
-
-		irq->enabled = false;
+		if (irq->hw && vgic_irq_is_sgi(irq->intid))
+			ret = vgic_set_hw_sgi_enable(irq, false);
+		else
+			irq->enabled = false;
 
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret) {
+			kvm_vm_dead(vcpu->kvm);
+			return;
+		}
 	}
 }
 
@@ -189,17 +206,26 @@ int vgic_uaccess_write_senable(struct kvm_vcpu *vcpu,
 			       unsigned long val)
 {
 	u32 intid = VGIC_ADDR_TO_INTID(addr, 1);
-	int i;
+	int i, ret = 0;
 	unsigned long flags;
 
 	for_each_set_bit(i, &val, len * 8) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, intid + i);
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
-		irq->enabled = true;
-		vgic_queue_irq_unlock(vcpu->kvm, irq, flags);
+		if (irq->hw && vgic_irq_is_sgi(irq->intid)) {
+			ret = vgic_set_hw_sgi_enable(irq, true);
+			raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
+		} else {
+			irq->enabled = true;
+			vgic_queue_irq_unlock(vcpu->kvm, irq, flags);
+		}
 
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret) {
+			kvm_vm_dead(vcpu->kvm);
+			return -EIO;
+		}
 	}
 
 	return 0;
@@ -210,17 +236,24 @@ int vgic_uaccess_write_cenable(struct kvm_vcpu *vcpu,
 			       unsigned long val)
 {
 	u32 intid = VGIC_ADDR_TO_INTID(addr, 1);
-	int i;
+	int i, ret = 0;
 	unsigned long flags;
 
 	for_each_set_bit(i, &val, len * 8) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, intid + i);
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
-		irq->enabled = false;
+		if (irq->hw && vgic_irq_is_sgi(irq->intid))
+			ret = vgic_set_hw_sgi_enable(irq, false);
+		else
+			irq->enabled = false;
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret) {
+			kvm_vm_dead(vcpu->kvm);
+			return -EIO;
+		}
 	}
 
 	return 0;
-- 
2.34.1

