Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423813;
	b=KhIeVg3MG5Fc4tohnW/vWhL8HArlvSE2k3D+jDlau5RZg7fKJZ5A7FcVLCdFcAqbxsQe
	 DjZJZvF40BbIv2OglTNTv4hbZ9Jcf4WxAqhu3+n9MXevMxPn9GwW+Ry/Jv9ovsNrbdM17
	 x+Ckd1m1suT3IPERCQVO5f8vClgeXc4qwHbkYSSTfx8HYP0wDJXBjV1xiziiZNtIloUOY
	 9uQBB4MDzYD2mza8i7fKyi1Nx2LD0rUsTx2ydh3twacfXEcxrQBWNQv32Z04R4Nrq3q3h
	 IWcSxBIueuGeoaKVinA4wyr3Z27jkksLUM4NsKulkNUnmzEutRAy4HO+f7tW1h7EBoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423813;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xSHX/qjDIFVkrkCdXYozC3kl2Nq9OW6Gtn1YUyzyEc4=;
	b=xIrC8Sym6VGLF2WJcFNipLz80GhZmlf67l4ryx3PK9qTXUM68wI5av7tm3S9RXczPuTG
	 y8eFiM5JemDGlnOHw5Av+qjZ1uV/sVQWZ7QmWjQfCfE3tE+ZtcFdUqM+HsYK0TrNbqTIW
	 3TakKPW4EJ1j8NNWyKc7yseyPZyP0+cvVG2ECbHhyDROUeyhAvZD59sEoItUJrmADQJFU
	 70mO9LkMoHuHXkB6slHfaZ8wg21Ai/mp3RrC64VrYquK/0oYedr59KdThlkc9u56lCzix
	 SpdeIWAryDYCwTHjvSU5TbxGv5Dsy/sMhZLofR/lWfbIVCZWVnLg++XCx/qhhN5D3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PiwHN0ss;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECAB1606A33B
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 02:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAB1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PiwHN0ss
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8FC50497;
	Sun, 27 Dec 2026 18:10:09 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id E152C3F85F;
	Sun, 27 Dec 2026 18:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798423812; bh=kc+KcUjstPICDfibOQX/CLoS4hhrcffgDAEHXa3tgiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PiwHN0ssMDyJA7BG+O8mn2AAlY1NJyG2SOx9M//OxzR7H6MqBJis4nYyKxt/jbHIR
	 io6t5nX5HPHU88F68nu06Le0ypDKQw2DNXr2OT5UVaaBNIcsGiBc+93oGO3s2Vc+X5
	 DfuYF9jfnVyfcEQiyl3uTpmPpOkzyimyl4X+LCOY=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	WeiLin.Chang@arm.com,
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
Subject: [PATCH v3 1/2] KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
Date: Mon, 28 Dec 2026 02:09:44 +0000
Message-Id: <20261228020945.1175235-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228020945.1175235-1-justin.he@arm.com>
References: <20261228020945.1175235-1-justin.he@arm.com>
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
Reviewed-by: Marc Zyngier <maz@kernel.org>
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

