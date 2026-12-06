Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565289;
	b=5cvyQq2RxTHSVKim9K/ViiCcj7xiBF2FTMduG7pzjzF4q2TYWTClCelurlZpQQ47KlQV
	 ej+qBHgnAtYCYu3gQ0nyXUrD9gL4wz9Q7ITndugkafpnVYyMP2vBkG9+7UpExFZPukKQp
	 YqGRIp3RYZsw3VnSOBSDaVqwpig2YcU3JsAFQe21lvQ4/a0s2KRsVdOfRTXnIJrlT7qeE
	 +Fww6XbXfX1dZUtZyiArmCgHu9hoVtFi3N6PYJzio+jTB0764SKpDskOOmvB9nVDVcR4O
	 f2NgWPdaxkNmAbqRzrFN/NQvMNUmXR59+/91zG/vOenWp0+oXs5KuY8LpeHIAiaibXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565289;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9J4GXfxpW/IZ+LkVs+8BCRNSr4iiBdgkAxo6X00KMIg=;
	b=zm53tntua+Z02jeK0jt7KFzd+r7CxT/KCLR99wrjrBZK6my3ny12cjEAtolhcFGfH1sh
	 z/Ps+rw3EYh+flZcmGssvkUaRw+DXmLQSOX7xTVdBt2MEvCT7ZpdI8tlRuT5zp+FaeEqC
	 YWfJgw0GbtI6C4a2BMCImBVOqFjjs8WoBDIT+zbfqZVXZH2fmNTES22+tyq/kkOjnx86O
	 bBNFrVsLQPfRediMgUL1MQBuXyEZid3eKmaY7KXyGtsVzVEB83hYs43S6oFN2G4bApEhq
	 khYhAf6Oufge/HX6Q5FlzRSZFILcvVoJSPYwS7Yrl9n4kCST83s/a6BPiOCMMesV0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qGJUH32u;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 022AF606A322
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qGJUH32u
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8E5FF14BF;
	Sun,  6 Dec 2026 05:54:45 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 604863F632;
	Sun,  6 Dec 2026 05:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565288; bh=NkQtGOVdUEZDYZ7EQYkxklZR7mjAY2emtE89/Eq9wJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qGJUH32upuX8EwCP/cZ2O9OnS3AYoyld0Jw/uHCMo7jEpLgzVOuSYEuNtorqLmeaf
	 krFR4SnEAbwuMP0BuDi5VZ0ZOadKlNCCH5iz2TmIPC+8iHxCuY1MHfJCVqTXoKoivG
	 3OPlpZx36Ti+PGU5bHkukr6xNCnWDykAnAwqPc9A=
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
Subject: [PATCH 05/10] KVM: arm64: vgic: Queue pending interrupts when the distributor is enabled
Date: Sun,  6 Dec 2026 13:53:49 +0000
Message-Id: <20261206135354.1519499-6-justin.he@arm.com>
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

While the distributor is disabled, vgic_target_oracle() returns NULL,
so vgic_queue_irq_unlock() does not put pending interrupts on any
ap_list. Enabling the distributor later only kicks vCPUs and never
re-queues them.

A level interrupt whose line stays high is then never delivered because
vgic_validate_injection() drops repeated injections. The virtual timer
PPI similarly stays active on the host and stops firing until
reprogrammed, and an LPI stays pending until another MSI arrives.

When the distributor transitions from disabled to enabled (via a guest
or userspace write), walk private interrupts, SPIs, and LPIs and queue
any pending ones. vgic_queue_irq_unlock() skips already-queued,
disabled, or non-pending interrupts and kicks the target vCPU. LPIs are
looked up with vgic_get_irq() to avoid racing with teardown.

Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-mmio-v2.c |  4 +++-
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 11 ++++++++-
 arch/arm64/kvm/vgic/vgic.c         | 38 ++++++++++++++++++++++++++++++
 arch/arm64/kvm/vgic/vgic.h         |  1 +
 4 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v2.c b/arch/arm64/kvm/vgic/vgic-mmio-v2.c
index 0643e333db35..96f917d2a2e5 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v2.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v2.c
@@ -59,8 +59,10 @@ static void vgic_mmio_write_v2_misc(struct kvm_vcpu *vcpu,
 	switch (addr & 0x0c) {
 	case GIC_DIST_CTRL:
 		dist->enabled = val & GICD_ENABLE;
-		if (!was_enabled && dist->enabled)
+		if (!was_enabled && dist->enabled) {
+			vgic_queue_pending_irqs(vcpu->kvm);
 			vgic_kick_vcpus(vcpu->kvm);
+		}
 		break;
 	case GIC_DIST_CTR:
 	case GIC_DIST_IIDR:
diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index f9ff553bbbf1..f97bf8fc3a79 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -147,6 +147,9 @@ static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 		if (is_hwsgi != dist->nassgireq)
 			vgic_v4_configure_vsgis(vcpu->kvm);
 
+		if (!was_enabled && dist->enabled)
+			vgic_queue_pending_irqs(vcpu->kvm);
+
 		if (vgic_supports_direct_sgis(vcpu->kvm) &&
 		    was_enabled != dist->enabled)
 			kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GICv4);
@@ -200,15 +203,21 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kvm_vcpu *vcpu,
 		default:
 			return -EINVAL;
 		}
-	case GICD_CTLR:
+	case GICD_CTLR: {
+		bool was_enabled = dist->enabled;
+
 		/* Not a GICv4.1? No HW SGIs */
 		if (!vgic_supports_direct_sgis(vcpu->kvm))
 			val &= ~GICD_CTLR_nASSGIreq;
 
 		dist->enabled = val & GICD_CTLR_ENABLE_SS_G1;
 		dist->nassgireq = val & GICD_CTLR_nASSGIreq;
+
+		if (!was_enabled && dist->enabled)
+			vgic_queue_pending_irqs(vcpu->kvm);
 		return 0;
 	}
+	}
 
 	vgic_mmio_write_v3_misc(vcpu, addr, len, val);
 	return 0;
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index bea848c93a99..ff84bf7a0a07 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -1288,6 +1288,44 @@ int kvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu)
 	return pending;
 }
 
+static void vgic_queue_pending_irq(struct kvm *kvm, struct vgic_irq *irq)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&irq->irq_lock, flags);
+	vgic_queue_irq_unlock(kvm, irq, flags);
+	vgic_put_irq(kvm, irq);
+}
+
+/*
+ * Nothing gets queued while the distributor is disabled, and a level interrupt
+ * whose line stays high is never injected again, as vgic_validate_injection()
+ * drops repeated levels. Queue whatever became pending in the meantime once the
+ * distributor is enabled. vgic_queue_irq_unlock() skips interrupts that are
+ * already queued, disabled or not pending.
+ */
+void vgic_queue_pending_irqs(struct kvm *kvm)
+{
+	struct vgic_dist *dist = &kvm->arch.vgic;
+	struct vgic_irq *irq, *lpi;
+	struct kvm_vcpu *vcpu;
+	unsigned long c, intid;
+	int i;
+
+	kvm_for_each_vcpu(c, vcpu, kvm)
+		for (i = 0; i < VGIC_NR_PRIVATE_IRQS; i++)
+			vgic_queue_pending_irq(kvm, vgic_get_vcpu_irq(vcpu, i));
+
+	for (i = VGIC_NR_PRIVATE_IRQS; i < dist->nr_spis + VGIC_NR_PRIVATE_IRQS; i++)
+		vgic_queue_pending_irq(kvm, vgic_get_irq(kvm, i));
+
+	xa_for_each(&dist->lpi_xa, intid, lpi) {
+		irq = vgic_get_irq(kvm, intid);
+		if (irq)
+			vgic_queue_pending_irq(kvm, irq);
+	}
+}
+
 void vgic_kick_vcpus(struct kvm *kvm)
 {
 	struct kvm_vcpu *vcpu;
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 97fc3bdf520e..595552aef444 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -288,6 +288,7 @@ void vgic_irq_set_phys_active(struct vgic_irq *irq, bool active);
 bool vgic_queue_irq_unlock(struct kvm *kvm, struct vgic_irq *irq,
 			   unsigned long flags) __releases(&irq->irq_lock);
 void vgic_kick_vcpus(struct kvm *kvm);
+void vgic_queue_pending_irqs(struct kvm *kvm);
 void vgic_irq_handle_resampling(struct vgic_irq *irq,
 				bool lr_deactivated, bool lr_pending);
 
-- 
2.34.1

