Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605701;
	b=K49edpX/cI3N0qmTA4un2JNxYCPEE2uWVr70AMsnwcK6V+LZyQPKv05xLGR4P7vP2mQZ
	 6OBYDsqaXBrGz1Hm0UsC4sVSHnfIM8kifWyzG3T07YGZpGyHs5q7R/D3jXf+oW2YbhDug
	 w/ns2YmYNviJGXzxKRXADYKgxgZOqpYcSQwqeo0zbS6jRDVVELyGTuqSEJ9TdwB58hnAb
	 oxUwHpmJgjaK174xRogjyFrdkMu0SeoCJA0fuCly39C82ZTI89ABpzWVaB9zywL7WJ6aY
	 u+6ICxXHDSfeVEOmzukOy7zJ+SbQXEqTYew/VeOs0l7BsOA/OmrgF58V/HX5XJT8a0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605701;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=nFFpn2CbtMyLD6ax/DC2X290n4eQvBJsPNhxFk7HY4Q=;
	b=arymL+jOJYpXCJADy1Y66QzyFxnITqvz/K4/y6bVZULmUDSJPHLbzoyZlHPqOCAVbbSA
	 pkCYARilV/KMiWvaKoLtoQ3WFNxbMIIme8e89aekiQqSeu+2xsyqBAitjJo81Q606YFUh
	 xHM6qWnADw0PMCJKf5XI+t6PfwYjpRfWOLoMq8Njh+7ljqfQNdgJKq17989sFF5r5SAD+
	 FTjjPC25j2hqm+X6MR7cUvlMFSEKFdXHFYnBg6206YjO2dGMVM/p9+3DYZ251f8nzNBee
	 1A0pBE3syfZ49/pOwQCzMUlZPHOO8RwAkETsqe0OPuEuGHSx8iL4+fJOOo80Bw06lqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tq79b/yL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAD4606A339;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tq79b/yL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B22211F000E8;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=nFFpn2CbtMyLD6ax/DC2X290n4eQvBJsPNhxFk7HY4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tq79b/yLamkzXVsMvYZEW3fsPwIFEuKTi10m7S+v+V2HR8/4JjHyEmm1dx0GBxyr+
	 EEUve7sO379lfHWGYkUSMsiqDZC2+z4atiEppRHNazi4Jv81ohlt4e+1gciad5k9Wq
	 bIjXqvqJgH/TI8mrXOZFfcj+LqQArD5ynECWmM421bDOWfXgkDk1gt1UFrLmJ1LUr9
	 qney5wMz/zxCvrcimpBAAPsWGm9xZIifK4jReyAa1s1BgSNfsd0y3OOkiounriy5UH
	 9+1HZ0Q/AjKPrszlCADxztsHcm+CdcH7lESGvlpWXDKPz3ZyKbBAOg8l3wECijvBgZ
	 ZTM/BdbAA/tzQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-41LV;
	Fri, 18 Dec 2026 14:54:59 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Jia He <justin.he@arm.com>
Subject: [PATCH 5/8] KVM: arm64: vgic-v5: Drop the vPE resident shadow state
Date: Fri, 18 Dec 2026 14:54:51 +0000
Message-ID: <20261218145455.3631025-6-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218145455.3631025-1-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, sascha.bischoff@arm.com, justin.he@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

From: Sascha Bischoff <sascha.bischoff@arm.com>

The WFI path now pairs one VGIC put with one load and skips VGIC work
in scheduler callbacks while the vCPU is blocked. The resident flag
only guarded against the duplicate WFI operations that this removes.

Drop the flag and perform each load and put requested by the caller.
If making a vPE resident fails, the vCPU can still reach vcpu_put().
Use the fault bit already saved from ICH_CONTEXTR_EL2 to avoid saving
state from a vPE that never became resident. Keep the barrier that
publishes the doorbell state clear before making the vPE nonresident.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/hyp/vgic-v5-sr.c    | 10 +---------
 arch/arm64/kvm/vgic/vgic-v5.c      | 18 ++----------------
 include/linux/irqchip/arm-gic-v5.h |  1 -
 3 files changed, 3 insertions(+), 26 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v5-sr.c b/arch/arm64/kvm/hyp/vgic-v5-sr.c
index 94746317ca79f..706d7ffd5e704 100644
--- a/arch/arm64/kvm/hyp/vgic-v5-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v5-sr.c
@@ -14,10 +14,6 @@ void __vgic_v5_make_resident(struct vgic_v5_cpu_if *cpu_if)
 
 	/* Catch any faults */
 	cpu_if->vgic_contextr = read_sysreg_s(SYS_ICH_CONTEXTR_EL2);
-	if (!!FIELD_GET(ICH_CONTEXTR_EL2_F, cpu_if->vgic_contextr))
-		return;
-
-	cpu_if->gicv5_vpe.resident = true;
 }
 
 void __vgic_v5_make_non_resident(struct vgic_v5_cpu_if *cpu_if)
@@ -31,11 +27,7 @@ void __vgic_v5_make_non_resident(struct vgic_v5_cpu_if *cpu_if)
 	 */
 	WRITE_ONCE(cpu_if->gicv5_vpe.db_fired, false);
 
-	/*
-	 * Make as non-resident before actually making non-resident. Avoids race
-	 * with doorbell arriving.
-	 */
-	cpu_if->gicv5_vpe.resident = false;
+	/* Publish the clear before a new doorbell can be generated. */
 	dsb(st);
 
 	write_sysreg_s(cpu_if->vgic_contextr, SYS_ICH_CONTEXTR_EL2);
diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99afa..c091be5c53722 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1171,15 +1171,6 @@ void vgic_v5_load(struct kvm_vcpu *vcpu)
 	u16 vm = vgic_v5_vm_id(vcpu->kvm);
 	u16 vpe = vgic_v5_vpe_id(vcpu);
 
-	/*
-	 * On the WFI path, vgic_load is called a second time. The first is when
-	 * scheduling in the vcpu thread again, and the second is when leaving
-	 * WFI. Skip the second instance as it serves no purpose and just
-	 * restores the same state again.
-	 */
-	if (cpu_if->gicv5_vpe.resident)
-		return;
-
 	kvm_call_hyp(__vgic_v5_restore_vmcr_apr, cpu_if);
 
 	cpu_if->vgic_contextr = FIELD_PREP(ICH_CONTEXTR_EL2_V, true) |
@@ -1198,13 +1189,8 @@ void vgic_v5_put(struct kvm_vcpu *vcpu)
 {
 	struct vgic_v5_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v5;
 
-	/*
-	 * Do nothing if we're not resident. This can happen in the WFI path
-	 * where we do a vgic_put in the WFI path and again later when
-	 * descheduling the thread. We risk losing VMCR state if we sync it
-	 * twice, so instead return early in this case.
-	 */
-	if (!cpu_if->gicv5_vpe.resident)
+	/* A failed load still reaches vcpu_put(). There is no state to save. */
+	if (FIELD_GET(ICH_CONTEXTR_EL2_F, cpu_if->vgic_contextr))
 		return;
 
 	kvm_call_hyp(__vgic_v5_save_apr, cpu_if);
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 299e75bc95255..84ea1c4583e6d 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -618,7 +618,6 @@ void gicv5_irs_syncr(void);
 struct gicv5_vpe {
 	int			db;
 	bool			db_fired;
-	bool			resident;
 };
 
 struct gicv5_its_devtab_cfg {
-- 
2.47.3

