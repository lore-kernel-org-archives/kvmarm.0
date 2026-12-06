Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565304;
	b=hbr4U/DOT0JyiPJG/Rx4GSodfz6k3PnyZR2dAEO31ov0aYxvCQ3DgBAuGIy3wgaxp4uL
	 mGPGxTZEZpcEs5ZBXQImCu0oZSPIT/gpJp6OGfhWQbQvzTPc72X95Fx3deT153YkafOXU
	 Xh1QmvNpvFpUuERz1jWMMbyPLCIkPimMK582c24kmD9Cx9VhJoZu7Cv1OhjHgwY5aWQac
	 W4i3YZ/p6er8aO1RWtidNiVjWYAa0R8JZOvlpO4nKVZqU+/Rr/AWDvvnRBgmQJOoquvXK
	 JGIh1Xe0fPaNnFKXU2NTnSAc7dGWo3g9oZ7BDFcN2jwsBHNF/Jb1LAzFEa70dfMePtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565304;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xmYdyE8hyOWfqAKJAKOPuSr7cJB64S2uAHkN/vJ+tgM=;
	b=om1SAUtkLQSq7cmswFza9F6+bfZ4fNnLvrl+1h/oZLnwrTrJMrE1eCNW+ONjHYalJt4z
	 f4TmIMbw+3IhoN1UsR7ixsg9hzDZSYniEdV0tSKbFkkMoK+Wr37SoFkD0rmIGR9eCEcbf
	 CV4CS/aYvLka7bdIvrIAgaYY4Caa8oQniqxI64xzxyC8ahFasVhdSs18cRN+pzYfeg0zj
	 eEn2Osyb3bNvvt1lCRBHhKmv9cAafKP0pAUl0OmsbBROPTC3Q2Ndzjxl4HFqrqSOlwqgc
	 cE1GJfjzU/gIcE4wQFqifMlOwyVg8jve3OmZ5aWVZw4nRg8Wc6KdsA351y//UxUQbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Knov3Kge;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DC6C606A326
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC6C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Knov3Kge
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1310014BF;
	Sun,  6 Dec 2026 05:55:01 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D57B03F632;
	Sun,  6 Dec 2026 05:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565303; bh=V/kkQydYxEUhNqCaTdQHaaf+lxU7IkKhKKg2KJKka54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Knov3KgeokuySypOCLS9FWCZ8QDTMRqPm+qY6hUzLutSKpxcjz4Cq9PzI1t49CI8i
	 W9xsRglS3aalQvsPJUIOU5xIoqDYUvZiuIj9VbRtRb5oseaa3Ml5rHX5KMHMKBSfR/
	 qE6GmwmvqfyVkfOfVGGVICjUzo7taHQ87BUmMMz4=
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
Subject: [PATCH 07/10] KVM: arm64: Synchronize vSGI state when restoring GICD_CTLR
Date: Sun,  6 Dec 2026 13:53:51 +0000
Message-Id: <20261206135354.1519499-8-justin.he@arm.com>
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

Userspace writes to GICD_CTLR update dist->nassgireq without moving
vSGIs between HW and SW. On a VM that has already run (such as reset or
in-place restore), the restored nASSGIreq does not take effect until
the guest next toggles it.

Move the nASSGIreq switch and distributor-enable queueing into a shared
helper called by both guest and userspace writes. On a fresh VM, vSGIs
now move to HW before userspace restores redistributor registers, which
relies on the previous patch propagating SGI enable state to the ITS.

Unlike the guest, userspace can clear nASSGIreq while the distributor
remains enabled. Queue each SGI as soon as it moves to SW so pending
SGIs are not stranded.

Userspace writes hold kvm->lock, all vCPU mutexes, and config_lock, so
the switch runs in sleepable context with no vCPU running. Return -EIO
if vgic_v4_configure_vsgis() fails and marks the VM dead.

Fixes: 2291ff2f2a56 ("KVM: arm64: GICv4.1: Plumb SGI implementation selection in the distributor")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 37 ++++++++++++++++++++++--------
 arch/arm64/kvm/vgic/vgic-v4.c      | 12 ++++++++--
 arch/arm64/kvm/vgic/vgic.h         |  2 +-
 3 files changed, 38 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index f97bf8fc3a79..66d7dc71d7c7 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -115,6 +115,29 @@ static unsigned long vgic_mmio_read_v3_misc(struct kvm_vcpu *vcpu,
 	return value;
 }
 
+/*
+ * Called with config_lock held after the guest or userspace has written
+ * GICD_CTLR. If the vSGIs can't be switched, the VM is marked dead.
+ */
+static int vgic_v3_ctlr_updated(struct kvm *kvm, bool was_enabled,
+				bool was_hwsgi)
+{
+	struct vgic_dist *dist = &kvm->arch.vgic;
+	int ret;
+
+	/* Switching HW SGIs? */
+	if (was_hwsgi != dist->nassgireq) {
+		ret = vgic_v4_configure_vsgis(kvm);
+		if (ret)
+			return ret;
+	}
+
+	if (!was_enabled && dist->enabled)
+		vgic_queue_pending_irqs(kvm);
+
+	return 0;
+}
+
 static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 				    gpa_t addr, unsigned int len,
 				    unsigned long val)
@@ -142,13 +165,9 @@ static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 			val |= FIELD_PREP(GICD_CTLR_nASSGIreq, is_hwsgi);
 		}
 
-		/* Switching HW SGIs? */
 		dist->nassgireq = val & GICD_CTLR_nASSGIreq;
-		if (is_hwsgi != dist->nassgireq)
-			vgic_v4_configure_vsgis(vcpu->kvm);
-
-		if (!was_enabled && dist->enabled)
-			vgic_queue_pending_irqs(vcpu->kvm);
+		/* On failure, the vCPU exits on KVM_REQ_VM_DEAD */
+		vgic_v3_ctlr_updated(vcpu->kvm, was_enabled, is_hwsgi);
 
 		if (vgic_supports_direct_sgis(vcpu->kvm) &&
 		    was_enabled != dist->enabled)
@@ -205,6 +224,7 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kvm_vcpu *vcpu,
 		}
 	case GICD_CTLR: {
 		bool was_enabled = dist->enabled;
+		bool was_hwsgi = dist->nassgireq;
 
 		/* Not a GICv4.1? No HW SGIs */
 		if (!vgic_supports_direct_sgis(vcpu->kvm))
@@ -212,10 +232,7 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kvm_vcpu *vcpu,
 
 		dist->enabled = val & GICD_CTLR_ENABLE_SS_G1;
 		dist->nassgireq = val & GICD_CTLR_nASSGIreq;
-
-		if (!was_enabled && dist->enabled)
-			vgic_queue_pending_irqs(vcpu->kvm);
-		return 0;
+		return vgic_v3_ctlr_updated(vcpu->kvm, was_enabled, was_hwsgi);
 	}
 	}
 
diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index b2fd23366aff..d9b3ea783bbd 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -196,6 +196,11 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 
 		desc = irq_to_desc(irq->host_irq);
 		irq_domain_deactivate_irq(irq_desc_get_irq_data(desc));
+
+		/* This is now a SW interrupt, queue it if it is pending */
+		vgic_queue_irq_unlock(vcpu->kvm, irq, flags);
+		vgic_put_irq(vcpu->kvm, irq);
+		continue;
 	unlock:
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
@@ -206,12 +211,12 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 	return 0;
 }
 
-void vgic_v4_configure_vsgis(struct kvm *kvm)
+int vgic_v4_configure_vsgis(struct kvm *kvm)
 {
 	struct vgic_dist *dist = &kvm->arch.vgic;
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
-	int ret;
+	int ret = 0;
 
 	lockdep_assert_held(&kvm->arch.config_lock);
 
@@ -225,11 +230,14 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 		if (ret) {
 			/* There is no way back from a partial switch */
 			kvm_vm_dead(kvm);
+			ret = -EIO;
 			break;
 		}
 	}
 
 	kvm_arm_resume_guest(kvm);
+
+	return ret;
 }
 
 /*
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 595552aef444..3d547ec5a581 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -483,7 +483,7 @@ int vgic_its_invall(struct kvm_vcpu *vcpu);
 
 int vgic_v4_init(struct kvm *kvm);
 void vgic_v4_teardown(struct kvm *kvm);
-void vgic_v4_configure_vsgis(struct kvm *kvm);
+int vgic_v4_configure_vsgis(struct kvm *kvm);
 void vgic_v4_get_vlpi_state(struct vgic_irq *irq, bool *val);
 int vgic_v4_request_vpe_irq(struct kvm_vcpu *vcpu, int irq);
 
-- 
2.34.1

