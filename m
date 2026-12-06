Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565274;
	b=pk7Vqy2C6HPSGVjh+bWGQghmWB+2T2xkYC//4BkCLRiS/UlMaQYoqHRa9Lsga9+bT4ic
	 kkRDoPus8usbtWdNFM/5PmvAdvqO0WhyIigH6HZVKf4222j3LmNE1syvo0PMfZzeC/uok
	 5B1YqzUht8OaArv2L5xCoyyiou0lrGzEWafwZ77gPyWr8ed22q3SxjTuzDiiV9dcJDWJO
	 UPbX0vVFmedvMuh83X9CB/kKHH73tdd/XVmfJh+cF3bBqlUjz4Zoo+32TUO2WV61QAvOb
	 DS+WXZIlrTySzqPlasqBKuUZbRpSKJyd9oHjU998hIVLPRV9pP+KialrySN+s1jVnAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565274;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QWtfq9tPFtn6df6SuEo/xmstfogC+nXSVotbWrudyXk=;
	b=ivngHobki78dw6c10kPAolRnEhFnHw9scu92wQw3e/3iKY8NP4mCv83r81MSEnD31p2f
	 5rrOafyIUvbLQ/vEorTdTRAfHLiOuaxh2yAq0wvzIWWOwK+vaZuNFgZrF082XxloRZJMj
	 ordG2sSI32y3UELqmAbId4G1DXkQ4G0EgjW/pWRfuomq+gB/KPfoHPvL9aU/Lx/L2enwK
	 Eu03bCbGK3M+RUua1fz1Eeq5DbmqCOcE/QwRUw8iy5s8RYeLAmxhZTFDufMeotpiTkg2W
	 os8EbhkccfzM3566+QKkKONmkHAd400a3/50gGJGHZPVjoJDQ1x+8MUDTH0V4KjW0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=usuhEcPe;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86B58606A322
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B58606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=usuhEcPe
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1C27D14BF;
	Sun,  6 Dec 2026 05:54:30 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DF52D3F632;
	Sun,  6 Dec 2026 05:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565272; bh=9gMTSm3MLVb8PQ0BqeG0dUTXhCIMJd14RGP9J95Fudc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=usuhEcPeJb21KAeCWCJrStUQCU+yGhyE0lE9GXa049RSZJIU6jNHY4DovzMNcfhr9
	 D5+c9oM0y4BROt5fYDZG9rq/Ona+lKjDoBZk2EFNb74ICUAX8A9WoFVE6wTPpiDNUL
	 d+55Ph72hwWeLgFLXDqXey44ZmPcWO0HeCUxeIvQ=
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
Subject: [PATCH 03/10] KVM: arm64: Stop vSGI enablement on state transfer errors
Date: Sun,  6 Dec 2026 13:53:47 +0000
Message-Id: <20261206135354.1519499-4-justin.he@arm.com>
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

vgic_v4_enable_vsgis() sets irq->hw before activating the SGI and
clears pending_latch even if transferring the pending state fails,
leaving the guest with partially switched SGIs.

Set irq->hw only after activation succeeds, and clear pending_latch
only after the pending transfer succeeds. On error, drop the lock and
reference and return it so the caller marks the VM dead before resuming
the guest.

After a failed activation, irq->hw stays clear to match the IRQ core.
If the pending transfer fails after activation, irq->hw stays set and
pending_latch is kept; only clearing pending can fail (setting it is a
write to GITS_SGIR), so a late CLEAR cannot cause a duplicate SGI.

Fixes: bacf2c60548b ("KVM: arm64: GICv4.1: Allow SGIs to switch between HW and SW interrupts")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v4.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index b4f8e5653bf9..fd0e7b2521c8 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -112,10 +112,10 @@ static void vgic_v4_sync_sgi_config(struct its_vpe *vpe, struct vgic_irq *irq)
 	vpe->sgi_config[irq->intid].priority	= irq->priority;
 }
 
-static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
+static int vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 {
 	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
-	int i;
+	int i, ret = 0;
 
 	/*
 	 * With GICv4.1, every virtual SGI can be directly injected. So
@@ -126,14 +126,12 @@ static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, i);
 		struct irq_desc *desc;
 		unsigned long flags;
-		int ret;
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
 
 		if (irq->hw)
 			goto unlock;
 
-		irq->hw = true;
 		irq->host_irq = irq_find_mapping(vpe->sgi_domain, i);
 
 		/* Transfer the full irq state to the vPE */
@@ -141,18 +139,24 @@ static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 		desc = irq_to_desc(irq->host_irq);
 		ret = irq_domain_activate_irq(irq_desc_get_irq_data(desc),
 					      false);
-		if (!WARN_ON(ret)) {
-			/* Transfer pending state */
-			ret = irq_set_irqchip_state(irq->host_irq,
-						    IRQCHIP_STATE_PENDING,
-						    irq->pending_latch);
-			WARN_ON(ret);
+		if (ret)
+			goto unlock;
+
+		irq->hw = true;
+		/* Transfer the pending state, keep the latch if that fails */
+		ret = irq_set_irqchip_state(irq->host_irq,
+					    IRQCHIP_STATE_PENDING,
+					    irq->pending_latch);
+		if (!ret)
 			irq->pending_latch = false;
-		}
 	unlock:
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret)
+			return ret;
 	}
+
+	return 0;
 }
 
 static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
@@ -196,6 +200,7 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 	struct vgic_dist *dist = &kvm->arch.vgic;
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
+	int ret;
 
 	lockdep_assert_held(&kvm->arch.config_lock);
 
@@ -203,8 +208,10 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 
 	kvm_for_each_vcpu(i, vcpu, kvm) {
 		if (dist->nassgireq)
-			vgic_v4_enable_vsgis(vcpu);
-		else if (vgic_v4_disable_vsgis(vcpu)) {
+			ret = vgic_v4_enable_vsgis(vcpu);
+		else
+			ret = vgic_v4_disable_vsgis(vcpu);
+		if (ret) {
 			/* There is no way back from a partial switch */
 			kvm_vm_dead(kvm);
 			break;
-- 
2.34.1

