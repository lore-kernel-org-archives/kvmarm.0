Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099736;
	b=kWgtH9nVC44Eni7MA99QpzOTrtO/eYBLKh3zAebtNB5vcAs7tHO83nxve5S4P4EKJXOu
	 eeVrfhdi34NCVB8TjzvxQMG6m2VDDaJR2BTYKDISO8PHC9s2VoJQPEJsdI/3su9jnyOMr
	 WXDzgOx84AGwbt6gOUYpJ6PR/MrcJ0IBy4+5ADE83taHcq7X41AGdlcromA0bhjzeF/Fq
	 Or3Ep33N/2wbKc6r8vYauZszVM2Emf30MbLhwBjxT7ZURkDEUw7nszqTT/SOYoKrc5BQ4
	 tS4yX/3Cdz1T/1tylzNlr2S9rzuKmR5jnkEmkNYyeRCJR+WKYvQrF0LNTHgef1y4XHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099736;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VJJP+j3B/CyzbLCuxwjF0SZJItTP27+/4D5k+FtsjZY=;
	b=tisS+/xv//5h8Ha3AEj36tVkSSbhZHpX67eK8R+bIAnVQRCmOoI4XMKN1uNQswKtbnJJ
	 bZbskcTLQpe/IlKFG6rTDHXbSovTihbLD78eCn0pxaEp6oGrNCu8FwNE0gwCEUbZwW3ol
	 PU87Rl4RR3Df+2GB2iXTbjiFyfmW5uEm4vbgOU7rO9k+74KTl1shXxG8OFbId3MDseknH
	 3SiII83Wkvgx/VRa9u6LohqE6vZJnk//bKEbAZMsCcNDViyIGsTgK+GL9+VWEBDMcHt2y
	 jm4POuSnv0+5JxNWHxx/JTeLHWeEZxhrmzj2nA4kSF8w3GGN2SToJYxWdPJBih/Hhcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WKIgzEL0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69AFD606A322
	for <kvmarm@lists.linux.dev>; Thu, 24 Dec 2026 08:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WKIgzEL0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 256361476;
	Thu, 24 Dec 2026 00:08:52 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D88283F85F;
	Thu, 24 Dec 2026 00:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798099734; bh=9N+/i+BHNt5Qpi8moArzuQ4PLrsFyu9DGToX4HFLu6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WKIgzEL0KP0mR1Cozz05FDroD1TqMB2oQR1rgtc7z9G4eZYRjsbajx+ITYuX+3lf9
	 IyrDY9MKfBikcrp58tvwW4gFn8uyKSprdWL8iCv8ZnszGC9vUQR1IIE2L//rrhS7Uj
	 gYQQxTWJhZYds1jGxVsi2ngz/+UNaWQ3dDwV5yw0=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
Date: Thu, 24 Dec 2026 08:08:31 +0000
Message-Id: <20261224080832.2582690-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224080832.2582690-1-justin.he@arm.com>
References: <20261224080832.2582690-1-justin.he@arm.com>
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

An L1 hypervisor can use ICH_ELRSR_EL2 to find a free list register.
KVM reports all invalid LRs as empty, including LRs that have the EOI
bit set. If L1 reuses such an LR before reading ICH_EISR_EL2, it loses
the EOI indication for the previous interrupt.

Arm IHI 0069H.c, section 12.5.6, sets the ICH_ELRSR_EL2 bit when
State == 00 and either HW == 1 or EOI == 0. Section 12.5.13 asserts
ICH_MISR_EL2.U when ICH_HCR_EL2.UIE is set and at most one LR has a
valid state (State != 00).

Check the empty condition explicitly for ICH_ELRSR_EL2, and track
invalid LRs separately in struct mi_state so underflow detection does
not depend on ICH_ELRSR_EL2.

Fixes: 96c2f03311de ("KVM: arm64: nv: Plumb handling of GICv3 EL2 accesses")
Cc: stable@vger.kernel.org
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v3-nested.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v3-nested.c b/arch/arm64/kvm/vgic/vgic-v3-nested.c
index 82bfc4d4f122..b6f3d0f19b94 100644
--- a/arch/arm64/kvm/vgic/vgic-v3-nested.c
+++ b/arch/arm64/kvm/vgic/vgic-v3-nested.c
@@ -22,6 +22,7 @@
 struct mi_state {
 	u16	eisr;
 	u16	elrsr;
+	u16	invlr;
 	bool	pend;
 };
 
@@ -140,9 +141,14 @@ static bool lr_triggers_eoi(u64 lr)
 	return !(lr & (ICH_LR_STATE | ICH_LR_HW)) && (lr & ICH_LR_EOI);
 }
 
+static bool lr_is_empty(u64 lr)
+{
+	return !(lr & ICH_LR_STATE) && ((lr & ICH_LR_HW) || !(lr & ICH_LR_EOI));
+}
+
 static void vgic_compute_mi_state(struct kvm_vcpu *vcpu, struct mi_state *mi_state)
 {
-	u16 eisr = 0, elrsr = 0;
+	u16 eisr = 0, elrsr = 0, invlr = 0;
 	bool pend = false;
 
 	for (int i = 0; i < kvm_vgic_global_state.nr_lr; i++) {
@@ -150,13 +156,16 @@ static void vgic_compute_mi_state(struct kvm_vcpu *vcpu, struct mi_state *mi_sta
 
 		if (lr_triggers_eoi(lr))
 			eisr |= BIT(i);
-		if (!(lr & ICH_LR_STATE))
+		else if (lr_is_empty(lr))
 			elrsr |= BIT(i);
+		if (!(lr & ICH_LR_STATE))
+			invlr |= BIT(i);
 		pend |= (lr & ICH_LR_STATE) == ICH_LR_PENDING_BIT;
 	}
 
 	mi_state->eisr	= eisr;
 	mi_state->elrsr	= elrsr;
+	mi_state->invlr	= invlr;
 	mi_state->pend	= pend;
 }
 
@@ -192,7 +201,7 @@ u64 vgic_v3_get_misr(struct kvm_vcpu *vcpu)
 	if (__vcpu_sys_reg(vcpu, ICH_HCR_EL2) & ICH_HCR_EL2_UIE) {
 		int used_lrs = kvm_vgic_global_state.nr_lr;
 
-		used_lrs -= hweight16(mi_state.elrsr);
+		used_lrs -= hweight16(mi_state.invlr);
 		reg |= (used_lrs <= 1) ? ICH_MISR_EL2_U : 0;
 	}
 
-- 
2.34.1

