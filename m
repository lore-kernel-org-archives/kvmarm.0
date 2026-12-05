Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467289;
	b=Z4tXgh8SZkxsvQMM4z/pkv8WUDASTY6pVeAll6O5NfDxm1HWgrBHzU27jMxwT7McuHF8
	 0C65bckSDzZ7CVezaCUzfSeqn0CyPgsyhEhC/yNsWsZbVrs3JrndM8WsokEJenqirb8GS
	 J6pAHAPlpXK7/6Xvx1gnoTWBfLeF3XGW0SYjcPw0xZedT1nM4z01a4Nx1xcSgxWzh/Dez
	 GNofFqzZtgITJdLD0x/SA/nUYU13V/VClqZkFP7y7lH/ntks1xreGO9taSYX13TpCiJJL
	 vwfhuYurNGz1PxUhb3JcK7J1PHXy9gzBGAiZl4xhgugj0x5o00hQAf5zTr1KHxPfMUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467289;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=oE82Z7/6NCVmpgozSFHxofXzivOabyY9lBaHLQAvIBI=;
	b=E3OF/PwRRsMgNEVE+J8KtS4EbNcfPjEqVTBOdFsQBWW7hQwW1EBsUwXc//O2EJxDZ5Xn
	 QnNDn7v2dpu33FiPn9PHk+0CW3aVTL4uNG24VFayvIzAUqY/AlmUKBOxOZcySUP+9QJcY
	 U3qiEPidlL2qFhIWJfhRd7e7t+lv7dofo0q/kKkRBaAYoCQAKcV2NmRUW3vwz/8o63/j/
	 bkj+n0th0r3ehuz5nlgix5UD+dV1W1HJ8rdhfukeuvLRU9AyLzjdgh1lAyk2idrNom9kL
	 XZ9d4Ix3iz+2KfLnMrHRDxi4BsCked6fb9G/L2yVmnTfzs6tab4ZSoX5Qpz+TLL3t2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8RKWowc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF460606A68D;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8RKWowc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC9B1F00A10;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467288;
	bh=oE82Z7/6NCVmpgozSFHxofXzivOabyY9lBaHLQAvIBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B8RKWowctXNL4Zf0tu4fkB6YewpY6fxi2TwbX4S/reBJLiUPZZEHlq/pOmMWtMyvd
	 nWf7yecVytqoW0bk4scB8ckGVNVxcy3cdK7eqryLziYUyRZJ4l+8UB6ZWlzOhD9XkA
	 pX9r2PfyYy5i0W1djTBRaz9Gnf8S8dihhLP+JeixpcG+7gIjYgGm/VL2O4C48QCipC
	 ykU/3BjcxrZoaX3rn0kzDh4Kn5I82AiiEYyTy5W+k4fLiyOr8bVBITB2CUhvrkCo4+
	 jf0W8zE31eG2k3rK1gCK1oQ1YAKeIzGHlF3C00u/FKX6izQSpuapqLLee+8GvLlCF8
	 K2raHqFE5tcgA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCo-00000007USJ-43vl;
	Sat, 05 Dec 2026 10:41:27 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 7.3.y 5/5] KVM: arm64: vgic: Linearise AP list pruning process
Date: Sat,  5 Dec 2026 10:41:17 +0000
Message-ID: <20261205104117.1431915-6-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104117.1431915-1-maz@kernel.org>
References: <20261205104117.1431915-1-maz@kernel.org>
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
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

commit 504fa43c028d491fd772eb9c264d56bd68a75460 upstream.

The algorithm used to prune IRQs sitting in the AP list has a quadratic
complexity, as any concurrent change in the list results in a restart of
the processing. The locking is also rather complicated, as we have to
take the locks for both source and target vcpus, plus the per-irq lock.

While this has served us well so far, people are finding new and amusing
ways to abuse the locking and perform a DoS on the host. Not fun.

Instead, switch to a linear approach where potentially moved IRQs are
taken off the AP list and then dispatched onto their new targets. This
simplifies the locking (only one vcpu lock at any given time), and only
the interrupts that have been changed during that process are evaluated
again. This allows the pruning process to converge much quicker.

Signed-off-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Oliver Upton <oupton@kernel.org>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/vgic/vgic.c | 175 ++++++++++++++++++-------------------
 1 file changed, 87 insertions(+), 88 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index 7061b4ab206c9..e2f2c6bd13390 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -739,6 +739,29 @@ int kvm_vgic_set_owner(struct kvm_vcpu *vcpu, unsigned int intid, void *owner)
 	return ret;
 }
 
+/*
+ * This helper checks the target *and* does the laundry, nuking the irq off
+ * the ap_list when necessary, and doing the refcount drop on LPIs. -ENOENT
+ * is returned when LPI release is warranted.
+ */
+static struct kvm_vcpu *vgic_predict_target(struct kvm *kvm, struct vgic_irq *irq)
+{
+	struct kvm_vcpu *target;
+
+	lockdep_assert_held(&irq->irq_lock);
+
+	target = vgic_target_oracle(irq);
+	if (!target) {
+		list_del(&irq->ap_list);
+		irq->vcpu = NULL;
+
+		if (vgic_put_irq_norelease(kvm, irq))
+			target = ERR_PTR(-ENOENT);
+	}
+
+	return target;
+}
+
 /**
  * vgic_prune_ap_list - Remove non-relevant interrupts from the list
  *
@@ -750,109 +773,83 @@ int kvm_vgic_set_owner(struct kvm_vcpu *vcpu, unsigned int intid, void *owner)
 static void vgic_prune_ap_list(struct kvm_vcpu *vcpu)
 {
 	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	DECLARE_BITMAP(pend_map, VGIC_V3_MAX_CPUS) = {};
+	DECLARE_BITMAP(kick_map, VGIC_V3_MAX_CPUS) = {};
+	struct kvm_vcpu *irq_target;
 	struct vgic_irq *irq, *tmp;
 	bool deleted_lpis = false;
+	LIST_HEAD(culling_list);
+	int i;
 
 	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
 
-retry:
 	raw_spin_lock(&vgic_cpu->ap_list_lock);
 
 	list_for_each_entry_safe(irq, tmp, &vgic_cpu->ap_list_head, ap_list) {
-		struct kvm_vcpu *target_vcpu, *vcpuA, *vcpuB;
-		bool target_vcpu_needs_kick = false;
-
-		raw_spin_lock(&irq->irq_lock);
-
+		guard(raw_spinlock)(&irq->irq_lock);
 		BUG_ON(vcpu != irq->vcpu);
 
-		target_vcpu = vgic_target_oracle(irq);
-
-		if (!target_vcpu) {
-			/*
-			 * We don't need to process this interrupt any
-			 * further, move it off the list.
-			 */
-			list_del(&irq->ap_list);
-			irq->vcpu = NULL;
-			raw_spin_unlock(&irq->irq_lock);
-
-			/*
-			 * This vgic_put_irq call matches the
-			 * vgic_get_irq_ref in vgic_queue_irq_unlock,
-			 * where we added the LPI to the ap_list. As
-			 * we remove the irq from the list, we drop
-			 * also drop the refcount.
-			 */
-			deleted_lpis |= vgic_put_irq_norelease(vcpu->kvm, irq);
-			continue;
-		}
-
-		if (target_vcpu == vcpu) {
-			/* We're on the right CPU */
-			raw_spin_unlock(&irq->irq_lock);
+		/*
+		 * We skip the processing of an irq in a few cases:
+		 * - the irq is on the correct target: nothing to do.
+		 * - the target is NULL: vgic_predict_target() will have
+		 *   culled the irq from the ap_list.
+		 * - we get an error back: the LPI has been deleted.
+		 */
+		irq_target = vgic_predict_target(vcpu->kvm, irq);
+		if (irq_target == vcpu || IS_ERR_OR_NULL(irq_target)) {
+			deleted_lpis |= IS_ERR(irq_target);
 			continue;
 		}
 
 		/*
-		 * This interrupt looks like it has to be migrated,
-		 * make sure it is kept alive while locks are dropped.
+		 * Snapshot the vcpus to visit (more may be added later),
+		 * and move the IRQ onto the culling list.
 		 */
-		vgic_get_irq_ref(irq);
-
-		raw_spin_unlock(&irq->irq_lock);
-		raw_spin_unlock(&vgic_cpu->ap_list_lock);
-
-		/*
-		 * Ensure locking order by always locking the smallest
-		 * ID first.
-		 */
-		if (vcpu->vcpu_id < target_vcpu->vcpu_id) {
-			vcpuA = vcpu;
-			vcpuB = target_vcpu;
-		} else {
-			vcpuA = target_vcpu;
-			vcpuB = vcpu;
-		}
-
-		raw_spin_lock(&vcpuA->arch.vgic_cpu.ap_list_lock);
-		raw_spin_lock_nested(&vcpuB->arch.vgic_cpu.ap_list_lock,
-				      SINGLE_DEPTH_NESTING);
-		raw_spin_lock(&irq->irq_lock);
-
-		/*
-		 * If the interrupt is still ours and its affinity has
-		 * been preserved, move it around. Otherwise, it means
-		 * things have changed while the interrupt was unlocked
-		 * (it may even have been taken off the list with its
-		 * affinity left untouched), and we need to replay this.
-		 *
-		 * In all cases, we cannot trust the list not to have
-		 * changed, so we restart from the beginning.
-		 */
-		if (irq->vcpu == vcpu && target_vcpu == vgic_target_oracle(irq)) {
-			struct vgic_cpu *new_cpu = &target_vcpu->arch.vgic_cpu;
-
-			list_del(&irq->ap_list);
-			irq->vcpu = target_vcpu;
-			list_add_tail(&irq->ap_list, &new_cpu->ap_list_head);
-			target_vcpu_needs_kick = true;
-		}
-
-		raw_spin_unlock(&irq->irq_lock);
-		raw_spin_unlock(&vcpuB->arch.vgic_cpu.ap_list_lock);
-		raw_spin_unlock(&vcpuA->arch.vgic_cpu.ap_list_lock);
-
-		deleted_lpis |= vgic_put_irq_norelease(vcpu->kvm, irq);
-
-		if (target_vcpu_needs_kick) {
-			kvm_make_request(KVM_REQ_IRQ_PENDING, target_vcpu);
-			kvm_vcpu_kick(target_vcpu);
-		}
-
-		goto retry;
+		__set_bit(irq_target->vcpu_id, pend_map);
+		list_move_tail(&irq->ap_list, &culling_list);
 	}
 
+	raw_spin_unlock(&vgic_cpu->ap_list_lock);
+
+retry:
+	BUG_ON(bitmap_empty(pend_map, VGIC_V3_MAX_CPUS) != list_empty(&culling_list));
+
+	for_each_set_bit(i, pend_map, VGIC_V3_MAX_CPUS) {
+		struct kvm_vcpu *target = kvm_get_vcpu_by_id(vcpu->kvm, i);
+
+		guard(raw_spinlock)(&target->arch.vgic_cpu.ap_list_lock);
+
+		list_for_each_entry_safe(irq, tmp, &culling_list, ap_list) {
+			guard(raw_spinlock)(&irq->irq_lock);
+
+			/*
+			 * Check again, now that we hold all the locks.  If
+			 * the irq has been moved again, leave it for later.
+			 */
+			irq_target = vgic_predict_target(vcpu->kvm, irq);
+			if (IS_ERR_OR_NULL(irq_target)) {
+				deleted_lpis |= IS_ERR(irq_target);
+				continue;
+			}
+			/* Catch a potential affinity change */
+			if (irq_target != target) {
+				__set_bit(irq_target->vcpu_id, pend_map);
+				continue;
+			}
+
+			irq->vcpu = target;
+			list_move_tail(&irq->ap_list, &target->arch.vgic_cpu.ap_list_head);
+			__set_bit(target->vcpu_id, kick_map);
+		}
+
+		__clear_bit(i, pend_map);
+	}
+
+	/* Leftovers? Same player shoot again! */
+	if (unlikely(!list_empty(&culling_list)))
+		goto retry;
+
 	/*
 	 * Fix the last_lr_irq refcount which was obtained while
 	 * populating the LRs. This can also result in the LPI being
@@ -864,10 +861,12 @@ static void vgic_prune_ap_list(struct kvm_vcpu *vcpu)
 		*host_data_ptr(last_lr_irq) = NULL;
 	}
 
-	raw_spin_unlock(&vgic_cpu->ap_list_lock);
-
 	if (unlikely(deleted_lpis))
 		vgic_release_deleted_lpis(vcpu->kvm);
+
+	for_each_set_bit(i, kick_map, VGIC_V3_MAX_CPUS)
+		kvm_make_request_and_kick(KVM_REQ_IRQ_PENDING,
+					  kvm_get_vcpu_by_id(vcpu->kvm, i));
 }
 
 static void vgic_fold_state(struct kvm_vcpu *vcpu)
-- 
2.47.3

