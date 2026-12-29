Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510730;
	b=PWno8PX2g3+JyDrp35uImSM/uwc/wAF0DgBHZP80FuOg5CdBNmw+Rj6Hei2ejSSNSY4a
	 8e+FeXoCABKeNWrgUXzzwpYDetUDWgqsCn9VI+UP/3+SSrf8+NcqxIvKF2Nbz1v2Lji6y
	 nAHMRjxkfCrUCsMB4XMhYGjN0AiXUV9DxIJGp9JandepM6/H2Dw9z5Y6QWyZYqLs/rzpT
	 Im9bEzd4Y60lKm5PnzvuhgBLboTDmK4/g164TDjTtPSo8KJDLaWS8ZnEPbz+lOZ9F/e8J
	 tMSLTjIyjBXvp7lmY6Eq4M7S8ULvFqcpMRsNMPSOYod88X+XG7mZmJb9zPupbyouocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510730;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XEglDR8NTo9+7u58z0PpVmgJDl3SjqVFXF4WVb6TNBw=;
	b=H4YjwZ/iD1c0GAxQfkamJYfYbSTKxrF80oAbtSy7YoM0n/y8YsvQhrtrbU1XmxohqGdF
	 t6zWoRJhijwvLUg052Z39SfyNiPokV54B5zX1dSgWkoufdnXXXlb6LVSfBlCkvtzgSqiO
	 qNNyTI7iSS0pGdd3UJIQEGKJZcIa6ejpbeHCUCGmlPzVMair+hvHMtZ7PyiCgrlFXBnGd
	 4ojzPzOlbDGHcduB9fvj/DJTt3wCnojyPtUUkBG0K7RYekGun5eKr2gd4MvMn54yRwL/H
	 fwBlqCSats+28ZXZT8udDkZjtL9+jVzcLGCpdNFAKZEyNmI4OgXhBqX/EwwQZeeOBfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A231A606A31F;
	Tue, 29 Dec 2026 02:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A231A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEDGzBBkGDNrw1I0AA--.62447S2;
	Tue, 29 Dec 2026 10:18:24 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: kvmarm@lists.linux.dev,
	maz@kernel.org,
	oupton@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	Sascha.Bischoff@arm.com,
	jic23@kernel.org,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lkp@intel.com,
	julia.lawall@inria.fr
Subject: [PATCH 1/2] KVM: arm64: vgic: Define struct vgic_irq before struct irq_ops
Date: Tue, 29 Dec 2026 10:18:08 +0800
Message-Id: <20261229021809.1852928-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
References: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowEDGzBBkGDNrw1I0AA--.62447S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAw17KF1kGry7uFWktw1UKFg_yoWrXr47pa
	nIkFySyrs7Xr1UWr9rta1vkr1agw4kGFy5C393Aa4fZ34Ykrnava4kJ34UZFyrCry8AFW3
	Zr15ta1DGryDCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Cb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjc
	xK6I8E87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxa
	n2IY04v7MxkF7I0En4kS14v26r4a6rW5MxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxK
	x2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bICzNUUUUU=
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAASsX

With Clang context analysis enabled for vgic-v5.o, the build fails
when parsing the __releases(&irq->irq_lock) annotation on the
queue_irq_unlock callback:

  include/kvm/arm_vgic.h:259:41: error: incomplete definition of type
  'struct vgic_irq'

Only a forward declaration of struct vgic_irq is visible at that
point.  Move struct irq_ops below the definition of struct vgic_irq
so Clang can resolve irq_lock.  The reverse dependency only needs
a pointer to struct irq_ops.

Developed with assistance from OpenAI Codex.

Fixes: 4a9a32d3538a ("KVM: arm64: gic: Introduce queue_irq_unlock to irq_ops")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 include/kvm/arm_vgic.h | 80 ++++++++++++++++++++----------------------
 1 file changed, 39 insertions(+), 41 deletions(-)

diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 4b2c41917b7..df5cf2cd708 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -225,47 +225,6 @@ enum vgic_irq_config {
 	VGIC_CONFIG_LEVEL
 };
 
-struct vgic_irq;
-
-/*
- * Per-irq ops overriding some common behavious.
- *
- * Always called in non-preemptible section and the functions can use
- * kvm_arm_get_running_vcpu() to get the vcpu pointer for private IRQs.
- */
-struct irq_ops {
-	/* Per interrupt flags for special-cased interrupts */
-	unsigned long (*get_flags)(void);
-
-#define VGIC_IRQ_SW_RESAMPLE	BIT(0)	/* Clear the active state for resampling */
-
-	/*
-	 * Callback function pointer to in-kernel devices that can tell us the
-	 * state of the input level of mapped level-triggered IRQ faster than
-	 * peaking into the physical GIC.
-	 */
-	bool (*get_input_level)(int vintid);
-
-	/*
-	 * Function pointer to directly update hardware pending state after the
-	 * VGIC shadow pending state has changed.
-	 */
-	bool (*set_pending_state)(struct kvm_vcpu *vcpu, struct vgic_irq *irq);
-
-	/*
-	 * Function pointer to override the queuing of an IRQ.
-	 */
-	bool (*queue_irq_unlock)(struct kvm *kvm, struct vgic_irq *irq,
-				unsigned long flags) __releases(&irq->irq_lock);
-
-	/*
-	 * Callback function pointer to either enable or disable direct
-	 * injection for a mapped interrupt.
-	 */
-	void (*set_direct_injection)(struct kvm_vcpu *vcpu,
-				     struct vgic_irq *irq, bool direct);
-};
-
 struct vgic_irq {
 	raw_spinlock_t irq_lock;	/* Protects the content of the struct */
 	u32 intid;			/* Guest visible INTID */
@@ -311,6 +270,45 @@ struct vgic_irq {
 					   for in-kernel devices. */
 };
 
+/*
+ * Per-irq ops overriding some common behavious.
+ *
+ * Always called in non-preemptible section and the functions can use
+ * kvm_arm_get_running_vcpu() to get the vcpu pointer for private IRQs.
+ */
+struct irq_ops {
+	/* Per interrupt flags for special-cased interrupts */
+	unsigned long (*get_flags)(void);
+
+#define VGIC_IRQ_SW_RESAMPLE	BIT(0)	/* Clear the active state for resampling */
+
+	/*
+	 * Callback function pointer to in-kernel devices that can tell us the
+	 * state of the input level of mapped level-triggered IRQ faster than
+	 * peaking into the physical GIC.
+	 */
+	bool (*get_input_level)(int vintid);
+
+	/*
+	 * Function pointer to directly update hardware pending state after the
+	 * VGIC shadow pending state has changed.
+	 */
+	bool (*set_pending_state)(struct kvm_vcpu *vcpu, struct vgic_irq *irq);
+
+	/*
+	 * Function pointer to override the queuing of an IRQ.
+	 */
+	bool (*queue_irq_unlock)(struct kvm *kvm, struct vgic_irq *irq,
+				unsigned long flags) __releases(&irq->irq_lock);
+
+	/*
+	 * Callback function pointer to either enable or disable direct
+	 * injection for a mapped interrupt.
+	 */
+	void (*set_direct_injection)(struct kvm_vcpu *vcpu,
+				     struct vgic_irq *irq, bool direct);
+};
+
 static inline bool vgic_irq_needs_resampling(struct vgic_irq *irq)
 {
 	return irq->ops && irq->ops->get_flags &&
-- 
2.34.1

