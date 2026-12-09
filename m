Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796796625;
	b=OZ538HBl6Uazsa5mvKl574xDgrw1FG04GNbNmK0BRCrA/lCzp63kZMjP5+y2/I25z6tP
	 jns8ZBV4bzMO37bUOokiign3TIjiifqnOyXyeozDzDS09n4jW31KlMK5qdv7rqAIGiONf
	 50IbOroerE8lNZR2uh7yBBDRXXIwuHwSfiUsmIDece38VmqpUJlQjK7sRNcFT00ntT++/
	 staKwZmmxlNqWxhZ7AzQ1+yIUV5EDsXbFqFjj481mf9xYss/L7ctT8ZrfogV6sgDPWZVX
	 4YipqZxVoLV2QCSidNVZapiENWiFYb869RIwiz/8R8oUZvr/C2aamQ0C4nTDb1CvH0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796625;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7Q0tjSLSDy9pKP6YXKDkjrMh/MBoW4rOZdTw/35e+RQ=;
	b=znJX3ShUCgDBnbKTo6SwW1OhGGEwxD+IpJz1MhLgm2eK/4WAw9KHQlJxa6X8Oc1HCzjN
	 EnRzv2ujDw3jJ1ZYnfTV7rhQLScvhbteS/BYeK/AuC56Rpz7Q7gUMt7MGArD7wVrqzSCf
	 u65c7L9FW9CmeJkFxJ2nKOk/kuyyhkijYi747G87wIJb6ZQ28NGRmwIfmxm89yWibpg8G
	 EWBWhwSlBIxWWae4tLTubtcuMzg+KyVD5Lw6MIK/3OJiLFkJO9CPsdqFoVxjI7IGQ607f
	 /A8LFO4ufpyU2U5tUYPoPNdIrNmtDeKNSKTxAc/NeVvrCeZlfQ5L51wHy52HusN+Wtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPlPf2oI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F27606A33A;
	Wed,  9 Dec 2026 06:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPlPf2oI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796796625;
	b=AxG6cgrrArACk8QLzIuq8s5WXogeLZ3nihcAQhR+c0KexH+js655wMhJiR14y/6Fr7/Q
	 hJmHfcUaBaKkETFeIU51XZgWwGSeHD840mG0Tiv4qpLcrWavR6W8/Vj+4DTNw2qflsWxX
	 T40V/BkF/Vx3JpPGAPOWVtA+GP7eV84c2zUIaM8ezuniBarik5vmY2UYSEVas0dl5xECN
	 DhTmIvZTModeiTkvGVsE9fVEfHP17y3V3CiDR4SBGI7rBTn8VCvJwIdrq9x/9wDVWDA7W
	 OjpA5vz6h46vNBAbRiojG2/pS2o+0ZMnJ8qV2LtEAhEIRSuxYwatRNlKFms/FzWOZVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796796625;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7Q0tjSLSDy9pKP6YXKDkjrMh/MBoW4rOZdTw/35e+RQ=;
	b=0cgmIF174nCvWbfsnSlyvuDb4tO2j31NSV4uag3Xl3k4P6LQBU4BIdRYMYuAOp6DR+8l
	 gSPJ5HfTJeEb+k4tpAAkjUBI2c9rXyAR04RJnw6hLTlYQe9aUD2dItjcv+ilcJWiWGsZV
	 GvEH4cIyj6uyu0rzNasYAk39cvqCgsHTY73An841tQ7t/AhxMCpArm4Ut6nx8i8R5fyc8
	 sybDOphihi6sI8i0z+IdmJUZgURozydHKepJCGuBHtDL9u0DP/cVFHr5TN3S/vWL5cX2r
	 MiI+7iNXQvYDEnlkrQSOp9hhLYotYc/sg3EQKyQdYmHtvsyKYSJf81sAipFcR7IKEPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 293FF1F00A04;
	Wed,  9 Dec 2026 06:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796625;
	bh=7Q0tjSLSDy9pKP6YXKDkjrMh/MBoW4rOZdTw/35e+RQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HPlPf2oII1F/y/dqFLPlp6ojOwwBfkmsTq1ovxnS1W+ji0ACzMj5NzjMpsZiEcBmY
	 eFmxWWAVNeyHX+PGITDRktOymvQTpEmX9S507Fdg9xzu76U7PE7vqZlS8b0xbp4vth
	 4/mzwQO8u4G/QgM+1vzN7tmQKiWSOIrhl9gURdOFbwBNfR3H4axW6yCH8i1zrE02f/
	 8uSW+X60/m5nxmvH8dEnnYCfN6EU3sfWs4VE1oRcbn8iBQlpz1huUHbiVQ+zLWYltl
	 B9aQ+5YDElE5ruHOe/S3JjdcZ5HXE2qejjmeKKvr5xVaVWUXLeOT+n5ov+yUdF3Mwl
	 froCAvsaGW1qA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A78BE51753;
	Wed,  9 Dec 2026 06:10:23 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Wed, 09 Dec 2026 14:10:17 +0800
Subject: [PATCH v3 2/3] KVM: arm64: Save/Restore guest DISR_EL1 whenever
 the host has RAS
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
Message-Id: <20261209-kvmarm-resend-v2-20261208-v3-2-ff55f7fc1709@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796796622; l=4950;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=h20+bJJcBhZPFFWPL2JM8Qf/cNFOGxrZ26R7vc5XVyc=;
 b=+GUvvhoxUafIGP+MS6oLiLfO416muU/ab19xrcGLDctZTcTnncukHAUdGKueOYmrhykbQsa5h
 26rPjZke8CtAzqH47w6E9EcOGRlmAs5/dT6qbSxHfebHLEFdB1cJ/Nt
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

From: Minhang Zhang <zhangminhang@kylinos.cn>

__sysreg_save_el2_return_state() and __sysreg_restore_el2_return_state()
gate the save/restore of VDISR_EL2 on ARM64_HAS_RAS_EXTN. That capability
is only registered when CONFIG_ARM64_RAS_EXTN is enabled. However,
HCR_EL2.AMO is part of HCR_GUEST_FLAGS and is set independently of that
configuration option. With AMO set, guest accesses to DISR_EL1 are
redirected to VDISR_EL2 on a RAS-capable host.

On such a host built with CONFIG_ARM64_RAS_EXTN=n, KVM skips saving and
restoring VDISR_EL2 when switching guest contexts. A value left by one
vCPU can therefore be observed by a subsequently scheduled vCPU on the
same physical CPU, including one from another VM. The guest's own
DISR_EL1 state is also not preserved correctly.

Use the host's sanitised ID_AA64PFR0_EL1.RAS field to decide whether to
save and restore VDISR_EL2, independently of CONFIG_ARM64_RAS_EXTN.
Introduce host_has_ras() and use it in both paths and ctxt_has_ras().
Both VHE and nVHE read id_aa64pfr0_el1_sys_val, the copy of the
sanitised ID register populated at KVM init time: VHE cannot call
read_sanitised_ftr_reg() from the world-switch path, as the cpufeature
lookup is neither cheap nor safe to instrument while running with the
KVM EL2 vector installed. Populate the copy in the common kvm_arm_init()
path so that it is also filled in VHE builds, where init_hyp_mode() is
skipped.

Fixes: c773ae2b3476 ("KVM: arm64: Save/Restore guest DISR_EL1")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/arm.c                       | 10 +++++++++-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 25 ++++++++++++++++++++++---
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..fc7ae86ca394 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2835,7 +2835,6 @@ static u64 get_hyp_id_aa64pfr0_el1(void)
 
 static void kvm_hyp_init_symbols(void)
 {
-	kvm_nvhe_sym(id_aa64pfr0_el1_sys_val) = get_hyp_id_aa64pfr0_el1();
 	kvm_nvhe_sym(id_aa64pfr1_el1_sys_val) = read_sanitised_ftr_reg(SYS_ID_AA64PFR1_EL1);
 	kvm_nvhe_sym(id_aa64pfr2_el1_sys_val) = read_sanitised_ftr_reg(SYS_ID_AA64PFR2_EL1);
 	kvm_nvhe_sym(id_aa64isar0_el1_sys_val) = read_sanitised_ftr_reg(SYS_ID_AA64ISAR0_EL1);
@@ -3299,6 +3298,15 @@ static __init int kvm_arm_init(void)
 		return err;
 	}
 
+	/*
+	 * Populate the sanitised ID_AA64PFR0_EL1 copy for hyp code. Unlike
+	 * the rest of kvm_hyp_init_symbols(), this copy is also read by VHE
+	 * hyp code (host_has_ras()), so it must be filled in the common
+	 * path: init_hyp_mode() only runs when the kernel itself is not at
+	 * EL2.
+	 */
+	kvm_nvhe_sym(id_aa64pfr0_el1_sys_val) = get_hyp_id_aa64pfr0_el1();
+
 	if (!in_hyp_mode) {
 		err = init_hyp_mode();
 		if (err)
diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..3f3bc0af09d6 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -117,11 +117,30 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt)
 	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
 }
 
+/*
+ * Whether the host implements RAS is a property of the hardware, not of
+ * CONFIG_ARM64_RAS_EXTN: ARM64_HAS_RAS_EXTN is only registered when that
+ * config is enabled, yet HCR_EL2.AMO is set unconditionally, so VDISR_EL2
+ * must be saved and restored whenever the host implements RAS.
+ *
+ * Read the sanitised ID_AA64PFR0_EL1.RAS field from the copy populated
+ * at KVM init time. VHE cannot call read_sanitised_ftr_reg() from the
+ * world-switch path: the cpufeature lookup is neither cheap nor safe to
+ * instrument while running with the KVM EL2 vector installed.
+ */
+static inline bool host_has_ras(void)
+{
+	u64 pfr0 = kvm_nvhe_sym(id_aa64pfr0_el1_sys_val);
+
+	return SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS, pfr0) !=
+		ID_AA64PFR0_EL1_RAS_NI;
+}
+
 static inline bool ctxt_has_ras(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return false;
 
 	vcpu = ctxt_to_vcpu(ctxt);
@@ -208,7 +227,7 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 	if (!has_vhe() && ctxt->__hyp_running_vcpu)
 		ctxt->regs.pstate	= read_sysreg_el2(SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
@@ -361,7 +380,7 @@ static inline void __sysreg_restore_el2_return_state(struct kvm_cpu_context *ctx
 	write_sysreg_el2(ctxt->regs.pc,			SYS_ELR);
 	write_sysreg_el2(pstate,			SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))

-- 
2.25.1


