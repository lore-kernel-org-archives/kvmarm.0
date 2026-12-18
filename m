Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605700;
	b=0mIzLfBJn22S72VtK+buhS21yoil8lv3rF/RgfF9L0kKKGpo/EloAvBrlXLSrMqjRMRH
	 h542UMGcWFrq4GYMm2/kk8fuAlaXJKwEJsNKNVsfQNuYR+f7RNKq11GFy+wauY5o9w1Ho
	 a4HUn1YbeptxVCBYBwBbmEyVoI5TG+aYThNagVXhddckYQ+FDaIo/0FPk2BfBoI7KwFem
	 ozew8ruJegUMZRwKlJOqDs37cKSvegQ/rvpCVcGMZFD6EaIHCK89fh/Yzo3sqx6pukNkh
	 RbWhJlvPGgzqgZDqoMq6I5fh3ecyF5yiv5tnPP6chnTZFBJWC7D7atHy5fFIUBL/FpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605700;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=LF2jZRUatpF/QvmV1zzbJat/9rTC5RgRuxZjCPqDaB8=;
	b=ogMT39jHO6kjJP12ErQpyD+TSp4G8j82mAE8jShUCwWPTjFzy/IURGXJyNfN0KMcEHHY
	 NFpyIrMJtTil8MR3QvsdLxcP6K8A3ceAZx6sIaidDfUibUcQl8HMZjGorMwQEmyeNw3RI
	 lkZPNsaCrhqbyfy5fndE5JsqSO1lRB+pW6FwslyAi9PGD1TytBiFzLyvCmSqzCyoLKbzE
	 6ro2xN3KrflAkTml63qbrjl90RjWR+Mz5O9EwRjCFEF69FAAFgPW/XS0ZGPl3dbHdrQGT
	 wRaKeGY7SG57OiL8vSlI71jJqDMTuzWEeImmJnQUDCTfCe3g7IYEhQO/TEfuUIoVHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkZ3ToxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD1F606A32D;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkZ3ToxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70C31F000DE;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=LF2jZRUatpF/QvmV1zzbJat/9rTC5RgRuxZjCPqDaB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkZ3ToxF0ZwITq9dUlGNQ9bIt8Ozz7YEtvk+7CA7BRiKzRYVr4ZPX1mdm5gKfpZZ8
	 wtKHKYvDW3v7KO+RenId6deW3TAZoiO3fJCEzqd+/9Fw44THtxKkfwqAt6z5WAoHKv
	 6Iin23tvAI7aXkJ4zvhQO9Fd66bFsYYI0FdSmlY1apC+IpRd+voOOLfo6YkrZXm+91
	 N5b2MCpZ77fDaNf69t6DB067KH8Dk3TpVi2+wfPx25BgOSwGiBB4UZqDOt5RsXNaPF
	 ha9Qc7+MfvMQsZjY+Xwn2WK3EidKW+3WJFel2Osql7SGYe4L/lZkB/1w1WPACZPF/L
	 BFTGdEQ2JEW0g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-0NZD;
	Fri, 18 Dec 2026 14:54:58 +0000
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
Subject: [PATCH 1/8] KVM: arm64: Move timer PPI unmasking to GICv3 load on GICv5 hosts
Date: Fri, 18 Dec 2026 14:54:47 +0000
Message-ID: <20261218145455.3631025-2-maz@kernel.org>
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

KVM masks host delivery of the timer PPIs when it loads a vCPU on a
vGICv5 platform so that the timers can signal the guest directly using
DVI. It unmasks the PPIs when putting the vCPU, which can take the IRQ
descriptor lock while the scheduler holds the runqueue lock. Lockdep
can combine this with the opposite dependency from a device IRQ's
affinity notifier because the two descriptors share a lock class.

The guest's hardware timers are already disabled in timer_save_state()
and the host uses a separate PPI for its timer. Therefore, we can
leave the guest timer PPIs masked on vGICv5 put.

A GICv3 guest on the same host needs its timer PPIs enabled for host
delivery, and thus we unmask them again when entering a vGICv3-based
guest. The existing Active update leaves the Enable bit alone, so
unmask each PPI after restoring its Active state on GICv3 vCPU load.
This removes the timer descriptor lock acquisition from schedule-out.

Fixes: 9491c63b6cd7 ("KVM: arm64: gic-v5: Enlighten arch timer for GICv5")
Reported-by: Jia He <justin.he@arm.com>
Link: https://lore.kernel.org/all/AS2PR08MB97869EA200D80B59F3939235F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com/
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/arch_timer.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5a..93111161b7d39 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -948,12 +948,6 @@ void kvm_timer_vcpu_put(struct kvm_vcpu *vcpu)
 
 	if (kvm_vcpu_is_blocking(vcpu))
 		kvm_timer_blocking(vcpu);
-
-	if (vgic_is_v5(vcpu->kvm)) {
-		set_timer_irq_phys_active(map.direct_vtimer, false);
-		if (map.direct_ptimer)
-			set_timer_irq_phys_active(map.direct_ptimer, false);
-	}
 }
 
 void kvm_timer_sync_nested(struct kvm_vcpu *vcpu)
@@ -1293,14 +1287,32 @@ static int timer_irq_set_vcpu_affinity(struct irq_data *d, void *vcpu)
 static int timer_irq_set_irqchip_state(struct irq_data *d,
 				       enum irqchip_irq_state which, bool val)
 {
-	bool passthrough = which != IRQCHIP_STATE_ACTIVE ||
-		!irqd_is_forwarded_to_vcpu(d) ||
-		(kvm_vgic_global_state.type == VGIC_V5 &&
-		 vgic_is_v3(kvm_get_running_vcpu()->kvm));
-
-	if (passthrough)
+	if (which != IRQCHIP_STATE_ACTIVE || !irqd_is_forwarded_to_vcpu(d))
 		return irq_chip_set_parent_state(d, which, val);
 
+	if (kvm_vgic_global_state.type == VGIC_V5 &&
+	    vgic_is_v3(kvm_get_running_vcpu()->kvm)) {
+		int ret;
+
+		/*
+		 * A GICv5 guest may have left the PPI disabled on
+		 * this CPU. Set its Active bit to val before setting
+		 * the enable bit (unmask) so the host can receive
+		 * timer interrupts for the GICv3 guest.
+		 */
+		ret = irq_chip_set_parent_state(d, which, val);
+		if (ret)
+			return ret;
+
+		irq_chip_unmask_parent(d);
+		return 0;
+	}
+
+	/*
+	 * Use the IRQ mask to emulate Active for the remaining
+	 * forwarded timers. This also suppresses host delivery for
+	 * timers using DVI on GICv5.
+	 */
 	if (val)
 		irq_chip_mask_parent(d);
 	else
-- 
2.47.3

