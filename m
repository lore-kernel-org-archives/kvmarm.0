Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796796625;
	b=WJHyzFQzxqMpsymJMN2eF4IbPwOvCup4wBd7LhzuiJoltdsYJclga0nOVyzvlAn4W2zL
	 nOlaFamWhSY7JIZpmXc4kqhmkq4kWeTAKpoPci2up0y/Uf162muheFK0ubyhziZb7Mt5U
	 5gh6+FdWz+neskhDg8n2ny5h1a1kgEKX00L/hMnfz3jB/IGuX4R3C+3/WHPAYovalKALh
	 Piwev3/1NrI6A9rlhFmsgnTw3I+6kMM1R0k1TrH/+ceOIY4Q52Hwer903XBFqfnRfNYCK
	 vFN63UE8wroHHzIPQx66YTyNwBKmdLPbKsfFUBSmEUS72LSnKa+8G4m6XCc9siITUJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796625;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YBwVHQtM6hdJjAK1+w1tmfzuCviELSeUyTO+/q7a33E=;
	b=fvh1AQL50/rhMQaS/TVyeRFEYhUteYnelEJNxLUcZ/kdHI2JHj4G4Em0U6GCKeepvTiv
	 Qs5Ba2zcPnw6jWC5/4iDdq56zCDE45JmPF7w2p6kBhi0rSE4/GXyTrWRW9BONJq4EUkzS
	 mfebvTsUtS05mgXsiXuw910QkWvaC1BASrhcHJr2DQgb8Q+/Uixclb1go+Mjs8jEmWAIU
	 oCB0N5a68ahjHIXwR8IMIecI7MQqI7/SIZ5l7AEoRq0z6v+acJGf58i8VmB6YE98I8Xca
	 0SfVjYJd33ozY9IDtALureB2L7JZOA4cPIr6PCsy3DRbB4Zf3XGUCAjtsxyk6V4vW7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XGLZ/Tg3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0933E606A31D;
	Wed,  9 Dec 2026 06:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGLZ/Tg3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796796624;
	b=GUO4TWCKb/CXp9oie/EtpykF0eb8e0q8Kus6w9EfyaEHjayCsm5a8JFbXoQXEOqNXqPX
	 +Sr17aXF6SJXT0MGKGjt/NOd7cdXf0kXeaTjqVJ4Ia65NPEA4Y9FcX8VQJT5mbh66JXGB
	 nN0nAtLTaWU7f/Urp9OJrog7vX6tIwcrTnh6Is8yt0GjunWCqrHgzDvLPoc1HwWREubDL
	 VX/7JW2LFTqIdEweFqzfGSv0K1TFHZTwxj8BKxEagQM5fd9VkQiEcnEldZWsVvFZ0YIbf
	 RSE4gdQd+ElJ47wgzLg3KOD1pROGHlJ8fRIiA35jnz1mznaRXSs00o6M+wjdR9MkhCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796796624;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YBwVHQtM6hdJjAK1+w1tmfzuCviELSeUyTO+/q7a33E=;
	b=C/zQVKhw558K4xXVU41067ccpoaQNNPlQFB7+XMuxr+MLWUxE+3auUagGXyHDNlrzLEm
	 8DSj/mBegnOtODGAZWEhXOybkhTCj9n3RGTWVW097xnARkp+NGNRNHnilSTStlyQ5f6Qi
	 tgnNb1D5uDq6lB1MDpfAN6XQ9uePyMGKA3g7vVx0KSqediUvoEusVpi+etKQPJysN6PFJ
	 wS/AIBbIPAqNLNb/HlFtVxg5EXy29aba97TC9SZb3yiP4Nu0mSJ8xTrx/i/VSdZFFDTdg
	 v7N8rFCcOuyo8RU3jSBe2+O9U0v2qn7uDtXMC7mOhRmW+ZH57Mm/BEkmjoxHWofDM3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F25641F0092B;
	Wed,  9 Dec 2026 06:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796624;
	bh=YBwVHQtM6hdJjAK1+w1tmfzuCviELSeUyTO+/q7a33E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XGLZ/Tg3sqwYUBy1PBD2krVFwqCH7lZ55XXuklh5Jxpqre5Sc2QYr2E1wmWMCQOKp
	 Dy/Duh+G3pvZk0CwBhtj9cLSIbVMvjPHC1dc8xV/6cU14D4+TXwkCpcl3DzSvX2nm/
	 P18ZJIvItaUwtOewHm7qIIBe0kksXQvxRZNRMxp6Tqpl+rc6mqiXpu1FnU6cmqEh5y
	 DKa7t4g5Dza0G5rLecwz8LG/OxewttFsPN6qtwdEh5OIQR7FognswaXZ3SFfpeup20
	 JmnOliMEsKKt2HFHLfhVJ6Avx6OUfaZko0hcpaC3curlfmqH/sMIrs6FBpjv+ftXzm
	 AFRD59H9QNI6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D7725174C;
	Wed,  9 Dec 2026 06:10:23 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Wed, 09 Dec 2026 14:10:16 +0800
Subject: [PATCH v3 1/3] KVM: arm64: Trap RAS error records whenever the
 host has RAS
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-kvmarm-resend-v2-20261208-v3-1-ff55f7fc1709@qq.com>
References: <20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com>
In-Reply-To: <20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796796622; l=3529;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=4aMLMdQs1NTtnz9ugJggAXv7/ZWTPMXVcvSvqsecMD0=;
 b=nxRW0Vdmz226npfm/uMTizbDeKFRU7BCi0C7b99kCpLa0VylpcC1VrRc7/SAvgEocxMBgxmoc
 Evl8rAqfx9uDzCyw+56t0jDqjYwRasExuTt7DCKrUVVQn9/bc7YjMh8
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

From: Minhang Zhang <zhangminhang@kylinos.cn>

KVM uses HCR_EL2.TERR to trap guest accesses to the RAS error record
registers and emulate them as RAZ/WI or UNDEF, according to the features
exposed to the guest. However, vcpu_set_hcr() and pkvm_vcpu_reset_hcr()
enable the trap only when cpus_have_final_cap(ARM64_HAS_RAS_EXTN) is true.

That capability is only registered when CONFIG_ARM64_RAS_EXTN is enabled.
On a RAS-capable host built without this option, accesses can reach the
physical error record registers instead of KVM's emulation.

Commit 1fab657cb2a0 ("KVM: arm64: Make ID_AA64PFR0_EL1.RAS writable")
also allows userspace to hide RAS from the guest. Without TERR, accesses
by such a guest are not trapped for access_ras() to inject an UNDEF.

Set HCR_EL2.TERR based on the RAS field in the host's sanitised
ID_AA64PFR0_EL1, independently of CONFIG_ARM64_RAS_EXTN. Do this in both
the host and hyp initialisation paths: in protected mode, hyp rebuilds
HCR_EL2 and does not import TERR from the host. Use hyp's existing copy
of the sanitised ID register for the latter.

Leave the capability check for HCR_EL2.TEA unchanged, as this change only
concerns accesses to the error record registers.

Fixes: 558daf693e0c ("KVM: arm64: Emulate RAS error registers and set HCR_EL2's TERR & TEA")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c |  8 +++++---
 arch/arm64/kvm/sys_regs.c      | 14 +++++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index 6442200cd40b..3ed8716d9257 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -52,12 +52,14 @@ static void pkvm_vcpu_reset_hcr(struct kvm_vcpu *vcpu)
 	if (has_hvhe())
 		vcpu->arch.hcr_el2 |= HCR_EL2_E2H;
 
-	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN)) {
+	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		/* route synchronous external abort exceptions to EL2 */
 		vcpu->arch.hcr_el2 |= HCR_EL2_TEA;
-		/* trap error record accesses */
+
+	/* Trap error record accesses whenever the host implements RAS. */
+	if (SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS,
+			  id_aa64pfr0_el1_sys_val) != ID_AA64PFR0_EL1_RAS_NI)
 		vcpu->arch.hcr_el2 |= HCR_EL2_TERR;
-	}
 
 	if (cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
 		vcpu->arch.hcr_el2 |= HCR_EL2_FWB;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..3eb872c11428 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -5831,12 +5831,20 @@ static void vcpu_set_hcr(struct kvm_vcpu *vcpu)
 
 	if (has_vhe() || has_hvhe())
 		vcpu->arch.hcr_el2 |= HCR_EL2_E2H;
-	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN)) {
+	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		/* route synchronous external abort exceptions to EL2 */
 		vcpu->arch.hcr_el2 |= HCR_EL2_TEA;
-		/* trap error record accesses */
+
+	/*
+	 * Trap error record accesses whenever the host implements RAS. This is
+	 * a property of the hardware, not of the kernel configuration, and the
+	 * trap is what allows access_ras() to hide the registers from a guest
+	 * that has been given ID_AA64PFR0_EL1.RAS == NI.
+	 */
+	if (SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS,
+			  read_sanitised_ftr_reg(SYS_ID_AA64PFR0_EL1)) !=
+	    ID_AA64PFR0_EL1_RAS_NI)
 		vcpu->arch.hcr_el2 |= HCR_EL2_TERR;
-	}
 
 	if (cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
 		vcpu->arch.hcr_el2 |= HCR_EL2_FWB;

-- 
2.25.1


