Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056989;
	b=FOt0FBL5z5NBcL24+3Vj/e1QqxJEPFcT/4fLitRB20DhDbDvtIxXb1IO/FDRaXqW9Mxz
	 Ks8ckKv1ODwaaBvt/uEF4kJMRnmAb/cybTzjXRfFB4pmVe8kG4REBJhd5eQTlHg7bj4Cp
	 8nmytCKRrdyUvU4SrctBl1A3FjD/B0qPBGP565awtotFdMlW2F8GRFcIj4S7ui97Q1ptU
	 z9HtDzNnCo7vJoOM7jHzAvexjwZjamkaCNZrHObca8h0Leihm1HWOIojLA3ElMSfPTE1k
	 7/Mrj98ftsA9rQwZjMy9KtNPWqN1LJTOoeAVAtbWhsimK8DOy+diOHzYv5S+BkqkKhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056989;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tF7xBPlS8ebXdpGWkeTocVE/JYxz/7jq0WHmk41rfEA=;
	b=pbG8kGr3iAnrfbu7fJArYqvrYqXK5I4vfn5kXy3YZY5ilwwlWrPBZNi2cXBIUx85vQCr
	 pvbljxhrIxhuXbUCX013u2eZygjmM0x4rpH0Z5Yufez9Rxg0guBpO6pSwt/b6IiV3uJZE
	 sT4/k3ANkap4m88fjBfODo/aqKuLnymwx/4s6g8epRXBCYt4uRIzrEc9KMTRNzVXquOYw
	 xBgyTayzDbuYgaQ7X2Qq9f4/NeWUPTS4/ZOGIhclyYkmKt8mlDdPPZXy3d7gxPGaED10E
	 82ToH/EuQFK842J2UHc5FG/45YOyZIQdbVmmUouTZURvWyjVeaCPzoDeURNHuBk/fOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onhB5ySx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A44606A31C;
	Mon, 30 Nov 2026 16:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onhB5ySx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D580F1F00923;
	Mon, 30 Nov 2026 16:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056989;
	bh=tF7xBPlS8ebXdpGWkeTocVE/JYxz/7jq0WHmk41rfEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=onhB5ySxsvVOOkkfunPk2K292QKrkc0FCnxN7yo5pCfZFASNMpROpH1OlJQoa2NOk
	 2Y4JEv0/u3odVWuzn6iajaNS9I40f8B1p1unq2d7lNucFQmno2LcGZH71CRdf7VeQv
	 n/nx0FMrViiN7sPwu4pCCysKGA3ZmmyAlUVY3Cym07o9q88MZOUr6SIrSkPjnYCGLZ
	 DAeG78gZ31ECER/Iu7y1JY3rkcJYIWPg1UgPBA7/SrAyRyIencyTp/nOI9AnBuo3Te
	 7y0YXHNFsdrM2PBT9uUzKEWn9o720MC7xCDfsHZntH6zqKzEEiY40YZj6lYhkNYCDl
	 a/BTAkCHEQYxw==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:43 +0000
Subject: [PATCH v22 02/16] KVM: arm64: Drop the SPSR_EL1 and ELR_EL1 trap
 accessors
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
Message-Id: <20261130-arm64-gcs-v22-2-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066; i=broonie@kernel.org;
 h=from:subject:message-id; bh=qhM2/O7fc9UVMhHbVdjNPobmanW5pH4z/Wbf5Oeru5U=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7enCm56c0FX3cygtnLtXh3VmMA3bmtyLXO+V0zeN
 7H5wtY7HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZgIrxbD/3i910w7TktM6zH+
 z2OQGfbrAPu3Ly6hv3x5efieVnqc/cDwP+Pw5L2fqwuunponbchxa1tyfNE995UhvM4L4xuvmrm
 eZgIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

An EL1 access to SPSR_EL1 or ELR_EL1 traps to EL2 only when the
effective HCR_EL2.{NV2,NV1,NV} is 011.  The hypervisor itself never runs
a guest with this mode, and since commit 0f1bdabb82be ("KVM: arm64:
Force HCR_EL2.NV1 to RES0 unconditionally") guests cannot configure it
either so we do not need to emulate it.

Remove the unreachable accessors and their sysreg descriptors, they are
redundant and if this were not the case would need to be extended to
enforce EXLOCK once support for GCS guests is added.  Userspace accesses
both registers through the core register interface so is unaffected.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/kvm/sys_regs.c | 27 ---------------------------
 1 file changed, 27 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..399dfcf102ae 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2852,30 +2852,6 @@ static bool access_sp_el1(struct kvm_vcpu *vcpu,
 	return true;
 }
 
-static bool access_elr(struct kvm_vcpu *vcpu,
-		       struct sys_reg_params *p,
-		       const struct sys_reg_desc *r)
-{
-	if (p->is_write)
-		vcpu_write_sys_reg(vcpu, p->regval, ELR_EL1);
-	else
-		p->regval = vcpu_read_sys_reg(vcpu, ELR_EL1);
-
-	return true;
-}
-
-static bool access_spsr(struct kvm_vcpu *vcpu,
-			struct sys_reg_params *p,
-			const struct sys_reg_desc *r)
-{
-	if (p->is_write)
-		__vcpu_assign_sys_reg(vcpu, SPSR_EL1, p->regval);
-	else
-		p->regval = __vcpu_sys_reg(vcpu, SPSR_EL1);
-
-	return true;
-}
-
 static bool access_cntkctl_el12(struct kvm_vcpu *vcpu,
 				struct sys_reg_params *p,
 				const struct sys_reg_desc *r)
@@ -3510,9 +3486,6 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	PTRAUTH_KEY(APDB),
 	PTRAUTH_KEY(APGA),
 
-	{ SYS_DESC(SYS_SPSR_EL1), access_spsr},
-	{ SYS_DESC(SYS_ELR_EL1), access_elr},
-
 	{ SYS_DESC(SYS_ICC_PMR_EL1), undef_access },
 
 	{ SYS_DESC(SYS_AFSR0_EL1), access_vm_reg, reset_unknown, AFSR0_EL1 },

-- 
2.47.3

