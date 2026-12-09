Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778401;
	b=NWH4S0vbbhFsjWgYSuAmGBKvNkanM/XmsxpivsWr2OlfB/xRXzvtFEllbGvmpz9xswQM
	 4VA69SDg1FZWte4xOhZA8jALat4xgWb9U7W1EZsd7wQVhvIg/uX9+wl7XdX0adZfjMz9h
	 9TwT+bL2SNAJIfDXtoD5sgqt9KPK2CPtm3GFUVpCr0381RClwV4jk+G7Sk6bzrGWb1WnV
	 +wPEjRqPIcXHlUYTzfaFky79kRINBFOW+w1qw1yPwmeYWngwfBFAh3Onud5nrUE3NGDk0
	 mGtQXwrrvDY4KsEd/dcGerTny6r5So715AgmjMtd7M/JMhpTpiC9+btTRmJkfU5+ItA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YFvuMpDnuX1Sv9BDqhiGNyI2WwrEhsuA4WK0QbegIKA=;
	b=HxC0aL6F3LEVspsWYad4KSx10hpkpPf7AAF193YuWJQKjN8XYx2YWz4WSMmOgXeRj2nt
	 bdPy87ybgkVgXMIf9/Ue5v313VcBDMW8tVFz/51p5siEC9M87HT57AqxTDqGRHs4PlQD9
	 Ba7XQlEvnvUmm2rkottulZf/XUFf/dv1o1hOTxFnSccfISYYzOqhqpcbuoVN1bQzYFnj6
	 qg1gGVFUD4OVyENI+W9ldUaO7BJ61x0E0zzLcFebEZu3GezM/Idos1MrEcy7DL2Mwo+Lm
	 SjZl0XIitmlHbytiXsC4ibZPa0uBgV/wCAUkGzWA+fE1pR8jm2HrEKsW5k0pvmRy6lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HO1wmG0I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6336606A32F;
	Wed,  9 Dec 2026 01:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HO1wmG0I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778401;
	b=iD4Lx6B/zKUwDg/W5GLShj4oLHXKshjjQDaIIAbd4BEntTzxZgXR1H+rJwdkNszGK/Jv
	 AP7Tm8o17RzSW8V0vjoZNG8GdqbFoxSWHeIm5D2me3r8HZWI5/1INEmfohoLTlv9UBIMq
	 AUukLQvV8c+L5q8u2EGiO4UFxmDwSW1pJ7MYCALh/DrDdp/JONdpy7qFy0OggvTdI5Hxi
	 pfrj0Pgqd0b5PMhno/h1cJuKXfh+P/xtt7+Hz9dHW24p19di7R08YyfStm5RxVtwj7+N5
	 jzzhRpWhG4eH/0+oI47R9ak66xBh5KG3BtHQouu5VvFjPA8nK5+BX/TfmJ0cZ89gaNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778401;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YFvuMpDnuX1Sv9BDqhiGNyI2WwrEhsuA4WK0QbegIKA=;
	b=jqVS7vK6WqMLPNj7ybknFgX2ofAkjDPpaFIw16n5WKxR2pe3rK8KpN5Dxj38iFsg46oo
	 V7i15TPBsM1khRqYl1MJppiE3FGSg3UPY5S7y0l2CgMio6xMj7kuYmSVyh0SYuFpaAUaO
	 FWcketilOlMA471SzvA2q5r8yMsvyug2GSDbUn5EFOBi9ssYFTmfZazr7i3W3bSksqqMZ
	 btiaCvkv/7Z6UzZZT/81jm9J0grmIC9gGPmien16eYYr2559+W7ZsK9ICPnT743kwfwyA
	 /Gxj2DKLjYxrRC0fmXIAiGNvnwh6KyClIa6Xr00PO2aRLIrz5eDeAakhH0LqsxuxBOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2D1A1F00A04;
	Wed,  9 Dec 2026 01:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778401;
	bh=YFvuMpDnuX1Sv9BDqhiGNyI2WwrEhsuA4WK0QbegIKA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HO1wmG0IFe3wmeWe2BQW6B2KKNXulpSxNNz+MH8wBwR0ksSqE0INOaRE/HAxncW9b
	 mdlVq9hxP8MI6J/brabcfnH5zYvv80WFnOFdQ/39ongfPTh+HXr8mOG3itE783HOI9
	 PYN3pyy+0rcNIs6ekm12mAjWsFXwslBilWNJqbiXGoMmnGLRWxa+0T6WG2lj4h/Su0
	 oGjJvXTBGlbe8OTZR6tQ1za3G5Lql6Ap0A1IdMvKkoxLGFycxc/gYhV1CPG81Qe05/
	 Ir35/pob9NM22ae3FV5Ewsvz56F33ZVvtYmwETAvsa3UAgB68FdQpHlzsC52ECQ5Np
	 2IX9tWNq0HNKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B19951666;
	Wed,  9 Dec 2026 01:06:40 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Wed, 09 Dec 2026 09:06:32 +0800
Subject: [PATCH RESEND v2 2/3] KVM: arm64: Save/Restore guest DISR_EL1
 whenever the host has RAS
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
Message-Id: <20261209-kvmarm-resend-v2-20261208-v2-2-d5668bd97691@qq.com>
References: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
In-Reply-To: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778398; l=3716;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=No5Raoax87Iq5/t2TkLC4tyr1JTR3jt89uaKOKjH3co=;
 b=jtDIyemiZjmi8oNc+oQxK531ltkWJnFwa/cUaO0z0xX4pUNW3HHlf1jTluRqOAViT4HRtj6FS
 Qga9UU6p4D7De36BhB4tiV/5K1mTI5hptVYYGqMoH1K3PDlsMldITIH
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
VHE reads the host's sanitised feature register table directly, while
nVHE uses id_aa64pfr0_el1_sys_val, the copy populated at hyp init.
has_vhe() is a compile-time constant in hyp code, so each object only
references the implementation available in its execution environment.

Fixes: c773ae2b3476 ("KVM: arm64: Save/Restore guest DISR_EL1")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..e90040d4c53c 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -117,11 +117,35 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt)
 	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
 }
 
+/*
+ * Whether the host implements RAS is a property of the hardware, not of
+ * CONFIG_ARM64_RAS_EXTN: ARM64_HAS_RAS_EXTN is only registered when that
+ * config is enabled, yet HCR_EL2.AMO is set unconditionally, so VDISR_EL2
+ * must be saved and restored whenever the host implements RAS.
+ *
+ * Read the sanitised ID_AA64PFR0_EL1.RAS field. VHE can reach the host's
+ * sanitised register table directly; nVHE cannot, so it uses the copy made
+ * at hyp init time. has_vhe() is a compile-time constant in hyp code, so
+ * each object only references the branch it can link against.
+ */
+static inline bool host_has_ras(void)
+{
+	u64 pfr0;
+
+	if (has_vhe())
+		pfr0 = read_sanitised_ftr_reg(SYS_ID_AA64PFR0_EL1);
+	else
+		pfr0 = kvm_nvhe_sym(id_aa64pfr0_el1_sys_val);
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
@@ -208,7 +232,7 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 	if (!has_vhe() && ctxt->__hyp_running_vcpu)
 		ctxt->regs.pstate	= read_sysreg_el2(SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
@@ -361,7 +385,7 @@ static inline void __sysreg_restore_el2_return_state(struct kvm_cpu_context *ctx
 	write_sysreg_el2(ctxt->regs.pc,			SYS_ELR);
 	write_sysreg_el2(pstate,			SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))

-- 
2.25.1


