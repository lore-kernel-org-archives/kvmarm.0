Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605701;
	b=4dOw0QPThKfyZEzShxNhuCH/atntArK0IUbB1PPtT6Kal4AA8DT4VDctbPT935bLhT9P
	 NQ2lj6E+NNkG1dpRxwPHxdSARSL2ScQhzR6AQG4BstILw4GQqcHMZZn2jdA+7Z/Gw4ixr
	 knd2F8krEdBIi9PvPglJj0gvGPMFjuMSsqMbewkFiSVPr6XQjVF5FnoJUwRGiV30LXM+d
	 FozbNkJ0xJ9fLUZJzOkozxPpnpy9fy4WxhBygK5fwT16XoO18ujX20ZHGaUFeAAqgjfuC
	 px8V69W/0W9+9rE9k/yjppndz/ofpehVnuUz9dXISi2Nc86Jg2o0HLY6CDVBnYkiUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605701;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=G0IGDANGwmc2Aito2pTa6vgHPI4JgYYWbWTZR3+zS94=;
	b=IOcWXbJpA1chGkjRij17xLrFnx2zVojrafF11c5p22V4GNRrl67N3p7wO6m2NTQTSSoI
	 12tS+9NTRVaIq78pifssbW3fRGOXHY4VExkdZ+A3AyyWQm3sZi1Z03T/n9trBI6HjuvN9
	 EfEbnei9IdshaNNQ1pcaJr/1MILty3UtFBAKhmWlG4x0a++HEWhrmzCfG32ZJsA2UHKXj
	 Sy1suym6bt7SawYbrF61A1sYFUodxhqQqwLxRaUQNyaxGRtHgIzU3kVlvnD0qRQW97Teg
	 8uA6+Twjl1ns+9grBqjVBEmqFYCRU3vjSyDPpITkbP5Fin2qIZA4KonYB9yOnvC/qKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUeYzo9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAA8606A338;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUeYzo9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57C71F000DD;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=G0IGDANGwmc2Aito2pTa6vgHPI4JgYYWbWTZR3+zS94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HUeYzo9ob+Ghz65Jicae7O6DBeDSTvZnhBlP+LHhKEXpjzy4C4WlkN+fIBEcAKwKo
	 uVkBUBlNLdRcBnkznt2xK/fMcKtxrpdko5bzNfrI187Ple/6BqtHblEZPdb2J9r+KE
	 +S8gaW8VcvOO+hAta2+gWJGHJtay0VZ3Vsan6tStJ3w5RPg7er4VUOtIQlPN36L0WJ
	 HWbhch9CmRMTDEJWo2w6wc+mATpeHSQMw5WbpOu6sPqBEaFasum22L84nn0f32gSqy
	 VHBKYV2E99Tw0In2Doqmgv2sDOXvo5sfOnjxpeBp0glh4/qJ3OcbXOhWXkm9pshyhI
	 irYecQZpBj3KA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-39dU;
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
Subject: [PATCH 4/8] KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request
Date: Fri, 18 Dec 2026 14:54:50 +0000
Message-ID: <20261218145455.3631025-5-maz@kernel.org>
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

THere is no reason to use two different requests for reloading GICv4
and GICv5: the two are mutually exclusive on a given system, and it
makes some sense to have a common infrastructure for simialr needs.

Kill KVM_REQ_RELOAD_GICv5, rename KVM_REQ_RELOAD_GICv4 to RELOAD_GIC,
and use that everywhere.

Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/include/asm/kvm_host.h  |  3 +--
 arch/arm64/kvm/arm.c               | 25 +++++++++++++------------
 arch/arm64/kvm/vgic/vgic-irs-v5.c  |  3 +--
 arch/arm64/kvm/vgic/vgic-mmio-v3.c |  2 +-
 4 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 9e5a717188679..468cc2427c2f2 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -53,7 +53,7 @@
 #define KVM_REQ_IRQ_PENDING		KVM_ARCH_REQ(1)
 #define KVM_REQ_VCPU_RESET		KVM_ARCH_REQ(2)
 #define KVM_REQ_RECORD_STEAL		KVM_ARCH_REQ(3)
-#define KVM_REQ_RELOAD_GICv4		KVM_ARCH_REQ(4)
+#define KVM_REQ_RELOAD_GIC		KVM_ARCH_REQ(4)
 #define KVM_REQ_RELOAD_PMU		KVM_ARCH_REQ(5)
 #define KVM_REQ_SUSPEND			KVM_ARCH_REQ(6)
 #define KVM_REQ_RESYNC_PMU_EL0		KVM_ARCH_REQ(7)
@@ -61,7 +61,6 @@
 #define KVM_REQ_GUEST_HYP_IRQ_PENDING	KVM_ARCH_REQ(9)
 #define KVM_REQ_MAP_L1_VNCR_EL2		KVM_ARCH_REQ(10)
 #define KVM_REQ_VGIC_PROCESS_UPDATE	KVM_ARCH_REQ(11)
-#define KVM_REQ_RELOAD_GICv5		KVM_ARCH_REQ(12)
 
 /* Bit indices for kvm_arch::flags */
 enum {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index b46af9cb35ab4..ad3a22eee2046 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1283,19 +1283,20 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 		if (kvm_check_request(KVM_REQ_RECORD_STEAL, vcpu))
 			kvm_update_stolen_time(vcpu);
 
-		if (kvm_check_request(KVM_REQ_RELOAD_GICv4, vcpu)) {
-			/* The distributor enable bits were changed */
+		if (kvm_check_request(KVM_REQ_RELOAD_GIC, vcpu)) {
+			/* The distributor/IRS enable bits were changed */
 			preempt_disable();
-			vgic_v4_put(vcpu);
-			vgic_v4_load(vcpu);
-			preempt_enable();
-		}
-
-		if (kvm_check_request(KVM_REQ_RELOAD_GICv5, vcpu)) {
-			/* The IRS enable bit was changed */
-			preempt_disable();
-			vgic_v5_put(vcpu);
-			vgic_v5_load(vcpu);
+			switch (vcpu->kvm->arch.vgic.vgic_model) {
+			case KVM_DEV_TYPE_ARM_VGIC_V3:
+				vgic_v4_put(vcpu);
+				vgic_v4_load(vcpu);
+				break;
+			case KVM_DEV_TYPE_ARM_VGIC_V5:
+				vgic_v5_put(vcpu);
+				vgic_v5_load(vcpu);
+				break;
+			default:
+			}
 			preempt_enable();
 		}
 
diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index f73349c02656c..c3ad009db85b2 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -186,8 +186,7 @@ static void vgic_v5_mmio_write_irs_misc(struct kvm_vcpu *vcpu, gpa_t addr,
 
 			/* Reload other vCPUs on an edge */
 			if (was_enabled != !!(val & GICV5_IRS_CR0_IRSEN))
-				kvm_make_all_cpus_request(vcpu->kvm,
-							  KVM_REQ_RELOAD_GICv5);
+				kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GIC);
 		}
 		return;
 	case GICV5_IRS_CR1:
diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index 02292f8e0b431..a3ab7090159fc 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -154,7 +154,7 @@ static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 
 		if (vgic_supports_direct_sgis(vcpu->kvm) &&
 		    was_enabled != dist->enabled)
-			kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GICv4);
+			kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GIC);
 		else if (!was_enabled && dist->enabled)
 			vgic_kick_vcpus(vcpu->kvm);
 
-- 
2.47.3

