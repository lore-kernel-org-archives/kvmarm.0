Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338929;
	b=Acxa13Xz3zBUkXFwV0fUlGUhu2JsDv74KHCmZdSqfay8jF/9cwuVECU8+3dr/lLW7gdR
	 v4JdSOVRgAnNuI7vzu6/oeWGgSoEhbRtu9CUiV4Wzpr1QzxbUqEhdMs3hAI7XejznRQQR
	 +GpSuLbjXiTbRXzyS7fZRn2N2k2bX5xQRjbwOyeB7cDkTLH54zfdvBYCYyZsthdyj9wjS
	 OmTCT1gzLlziq/J7cNToEB++3tA0XQ2KdI34w0lFNzQ1Xty1OQPbG0C6XW7FnXR60RWKK
	 /sDkAQ233f1HGn1TCIqNAxgJ/NyRWuYrZXacqMedDXxzsCeKXR0rmuigId0xr8xtFjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338929;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5h624RKMFe6ejhghkDUCNc5HGMkoCiX3erChdVLebZ4=;
	b=sv6wOCjKPfT+wjuqaW/Ud3K03iu96RSfrQ/jCSdqm90bU7RTVAlD8oCaMzjQ/95/NfEh
	 CglI2o7RIKlc3KZutmAmPdrr+uw0EBNry/X/nlZq4gb2gy7vfhMw82NsmiNfQEOl+uKpK
	 +elfPdbAlxd3cU6nNzUkaz48XK1BAfO6vTppJyOaLYk6qwjEDC9AIrq2cg+P6Wol7Bb+3
	 Ukf6CYIxPGTaoKeYKw+g6u8sjBIBydQjtbAy/3FQfGvyCk1ou394CwIyx9ymXOWssN79f
	 SrgJADWJ8JY8yRS5mPm+zvmoCORdrqt/gtjW6ZSilf8P5ctE5qPI39Zclb5tv4C98vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Wcya/5ka";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B430D606A31F;
	Tue, 15 Dec 2026 12:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B430D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Wcya/5ka
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6CEFF143D;
	Tue, 15 Dec 2026 04:48:45 -0800 (PST)
Received: from e133894.cambridge.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 101F03F86F;
	Tue, 15 Dec 2026 04:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797338928; bh=aGHsThqBF9YAC66pYyMSra+Ytw9Jx+2Q5fTQ2ez3d8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Wcya/5kabUyjh3oziVrtzpvvNbAZUMlBbZR4Xa5mjsSUy2G7q6wM6SxM6QVkxhLg5
	 8xucAWccJVQN1ddr90kqCkrRZYhl976YYk5WpUYH46T8IrBS1lH4rk78nlYMiFoCLZ
	 yPsf7tjhHIZ02BGyRZCOE/mKQdg3k8NPsCMAYDLw=
From: Sascha Bischoff <sascha.bischoff@arm.com>
To: Jia He <justin.he@arm.com>
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	nd <nd@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a separate lockdep class
Date: Tue, 15 Dec 2026 12:48:33 +0000
Message-Id: <00913b13cb5a2f610df799b247c70d7dbe787204.1797334282.git.sascha.bischoff@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <AS2PR08MB97869EA200D80B59F3939235F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <AS2PR08MB97869EA200D80B59F3939235F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com>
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

Hi Justin,

I've taken a look at moving the timer PPI unmask to vGICv3 load. I
tried it on the GICv5 FVP with mixed, concurrent GICv3 and GICv5
timer unit tests. All 40 guests received both timer interrupts.

I also booted 16-vCPU Linux guests with GICv5 first, then GICv3.
Both guests brought all 16 CPUs online and worked reliably.

I'm happy for you to carry this patch in your series. I hope this
helps!

See the patch below.

Sascha

------------------------ >8 ------------------------

Subject: [PATCH] KVM: arm64: Move timer PPI unmasking to GICv3 load on GICv5 hosts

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
2.34.1

