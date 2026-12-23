Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022691;
	b=m5xIGALup8iV4aXvqKYSzDcFovkqB9yARWEJB1/BbWsnbfkIoEsZU16E/WVfxkvWDogz
	 fu3EyHsXP3uKY7iNha4DQZ9lfr7XkKsz/fxNHA+3wx6qsD1BeKsTDER/9vi8FLVGtu6Yh
	 2GIGSxbP9pPe/sGVIr4NLDHpADLNxeApzLutCKnyO4xff+VPbAySMWExusYQQxN64v2ci
	 +tb2H32ULQdewwquZAtGeYprjQxNUAWz3libcDvJscDP+j8LwBCr5n/IEDSIrV7KvkTE6
	 ME3R6qRCpbwyxwuWLxF3+3tToRr4UytF0qE4BlG5Wiz2X2JWA48fP4PDtsk8lK48tgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8utZqSPFX7nlLgmKAv6tBfrqUJ7VrHEgyyuz4SQga1U=;
	b=4c+znupveYH0wV/4WJ81gxqfvt2XfAaIjodmHi0iZ6AUq7lwmkGkIEuBUo8qILE57biP
	 CcCCbIDcgPLvZz/Gm5R6KPOaqEV2uQ9VT0BWCDmDxz6z3OE4jGZFz33SzvayGpi5JuTmc
	 QfUNDc09UYwjWgqHBvR3RCLPDvR2LH3GVXavN5AC6jA2+mnp6pmgH1gv7NGm7clmAFyJV
	 Lkgg9ES/crQaqVRYoJOxOpCYwfsztnb3ETu1vaNNTbbeIlDroPFPIq2p4hSj6KX1XRwcd
	 nE4MqSApMZQqdZD7hwlh7RJGssyTginryAg9wlIFpBfEONjY+knDx/uG9NvtSSzC+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKWTsYaj;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38408606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 10:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38408606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKWTsYaj
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a86637fso10549825ad.1
        for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 02:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022690; x=1798627490; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8utZqSPFX7nlLgmKAv6tBfrqUJ7VrHEgyyuz4SQga1U=;
        b=WKWTsYajos8IRag88hkKg3gwgwTm8eYEyKAwsIO7PYsknZQP1OU+lyZbe9nafWK7fD
         V6viTqg+pR9XbEJFneb2aGpbOx9Jow7H94vBgBBDg4xhsSPO/cACRF1K+bTeawtGjyuo
         s0eSfUVyTlQxE8rSVjR2zfP3hq00oNTNmeih/1uZ2B8qcIkyjclUD/Oq5b1SZLt9ioaW
         agk05xm2lnOXG8w1hHBPzl6Yuj+tOcgmtc6Q5UG0X/bRz7coQ+57DKeQTp1GL5dhaZ+n
         sGm+A6Con/F5E6briNuXZjck7sSFrwYoIHGRcqJsS3ah3+zbh/JZCLZiXUmUcxu27W1D
         I3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022690; x=1798627490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8utZqSPFX7nlLgmKAv6tBfrqUJ7VrHEgyyuz4SQga1U=;
        b=C49rcCD6m7qj71nMNuYhThs0SBCjJgjNriWKL7XZizaHVW7YCBXg/3yPr7KwX4MwAr
         4jqaVHDVfSXMXdOkSbkbWqkybdkijl99SJc0FbZMxlTP+8u0q1YQHeS9b9gNk088uvXm
         DB03eGO5tCEgvMyq2sMYWB6te54vTYNn//2UUX7ILCP+IiCkghLYGqteOW6kH5UzGsua
         PpbnvrjjJy+H6togeQBVM1ya8HX8UYVamhcV851MpHrel2YHiLEnT6bGfKFiaHvfrc0Q
         VLo0H5dgu7RPWYnJtH7c81dUN38vS8TaKLrwdqR/v6bjVfNi1Ob52G7EIw6iSAW3CmsC
         5kSw==
X-Forwarded-Encrypted: i=1; AL+hErHxjL7oYrGO9QMrfA6DeyFvU9mFJwJy2pHC/UBuYEtu6dWNC9tNCWyFVFLxY5cfshnSFIXNfJE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFgRoUh76tzuqwqG8b7n0jprTqlcAL8DIq4redwoYNKNaX3Pwda
	if90AOX/2ITis8vhs60vIPeOlSuPOcz/8WGPZGO2FuRixlYRguel4bce
X-Gm-Gg: AZFdTZfsmGbCmnvzxHiJGqX+qZ4jUnrXo9W3x1tpiW6ZTlZ1lQ4DinrHT4RNzeKkwzM
	gHow5HWiU8c9pab8vXjPfq11Rb5aQ4C3RXRDVH0ui/WwzP7rS6zVtFhOOcJDlac91tW2d4rplvV
	hkMYX9TowgWCqH+gONm1aTOlBDakdjdq/h6eJhAJBUMRMh4s2mdlZHWGvJAy0PfDm0G8MdHGFu2
	YZ+C8+YFhusmCgbKPS8sHKboeNgnQkODMOBOE9tCrA2nsGjAUylmXyeykQsOuthL7s6LbOGu1Bm
	ifuY0HTDHZ3VC/lXn88gPx74P3AyKkflUbwW8qjrbI8D4xtkcWcb0dfam+sBP97OGRLioZZjO3T
	JLvbysngsbFEdNrelYZV3qjGAgCzgUEbsL2uxWwbxl9FRSYmr9moRObHzA5NDTIM+ubuPu6pj4s
	UqiN9LhCZqKvxMUHuxPWZgcN+ZluQo95qBgcLtqFetc40J13NEuC53GmgUQvuTe5y3bwtxxIPD+
	bUev9p/Zi605aKhxYgUdpkUW9jDuvGXtPAGxx//B1Xh1WyoJ5W9CjtJA97hMuFPRUSjYwceHcI1
	I3men0CYmrFgATnOYzborvlCsAorAzIzVD0dXmTbu8Gp+25vqgJOY1VZTxJnE4RPq1sjvecZtCd
	c6S4gKsNDfs7qxw==
X-Received: by 2002:a17:903:32c8:b0:2f7:66ef:ed6c with SMTP id d9443c01a7336-2f7722fccafmr46246115ad.12.1798022689558;
        Wed, 23 Dec 2026 02:44:49 -0800 (PST)
Received: from LIKEXU-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm36740135ad.18.2026.12.23.02.44.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:44:49 -0800 (PST)
From: Like Xu <like.xu.linux@gmail.com>
X-Google-Original-From: Like Xu <likexu@tencent.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org
Subject: [PATCH 1/2] KVM: arm64: Hide AArch32 ID regs for NV guests
Date: Wed, 23 Dec 2026 18:44:41 +0800
Message-ID: <20261223104442.76038-2-likexu@tencent.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223104442.76038-1-likexu@tencent.com>
References: <20261223104442.76038-1-likexu@tencent.com>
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

From: Like Xu <likexu@tencent.com>

NV guests are AArch64-only at all exception levels, so KVM advertises
ID_AA64PFR0_EL1.EL0 as AArch64-only even when the host supports AArch32
at EL0. However, AArch32 ID register visibility and reset paths still
follow host 32-bit EL0 support, leaving AArch32 ID registers non-zero
and failing the aarch32_id_regs selftest on 32-bit-EL0-capable hosts.

Treat AArch32 ID registers as RAZ/WI for NV vCPUs in
aa32_id_visibility(), honor sysreg_visible_as_raz() in
read_sanitised_id_dfr0_el1(), and gate ID_PFR1_EL1.GIC finalization on
the VM's ID_AA64PFR0_EL1.EL0 feature instead of host capability.

Signed-off-by: Like Xu <likexu@tencent.com>
---
 arch/arm64/kvm/sys_regs.c       | 12 +++++++++---
 arch/arm64/kvm/vgic/vgic-init.c |  2 +-
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 20a3c02a9b360..01f4f48cab963 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2068,9 +2068,10 @@ static unsigned int aa32_id_visibility(const struct kvm_vcpu *vcpu,
 	/*
 	 * AArch32 ID registers are UNKNOWN if AArch32 isn't implemented at any
 	 * EL. Promote to RAZ/WI in order to guarantee consistency between
-	 * systems.
+	 * systems. NV guests are AArch64-only even when the host supports
+	 * AArch32 at EL0.
 	 */
-	if (!kvm_supports_32bit_el0())
+	if (!kvm_supports_32bit_el0() || vcpu_has_nv(vcpu))
 		return REG_RAZ | REG_USER_WI;
 
 	return id_visibility(vcpu, r);
@@ -2291,7 +2292,12 @@ static u64 read_sanitised_id_dfr0_el1(struct kvm_vcpu *vcpu,
 				      const struct sys_reg_desc *rd)
 {
 	u8 perfmon;
-	u64 val = read_sanitised_ftr_reg(SYS_ID_DFR0_EL1);
+	u64 val;
+
+	if (sysreg_visible_as_raz(vcpu, rd))
+		return 0;
+
+	val = read_sanitised_ftr_reg(SYS_ID_DFR0_EL1);
 
 	val &= ~ID_DFR0_EL1_PerfMon_MASK;
 	if (kvm_vcpu_has_pmu(vcpu)) {
diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b7420..9700141564208 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -791,7 +791,7 @@ void kvm_vgic_finalize_idregs(struct kvm *kvm)
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V3:
 		aa64pfr0 |= SYS_FIELD_PREP_ENUM(ID_AA64PFR0_EL1, GIC, IMP);
-		if (kvm_supports_32bit_el0())
+		if (kvm_has_feat(kvm, ID_AA64PFR0_EL1, EL0, AARCH32))
 			pfr1 |= SYS_FIELD_PREP_ENUM(ID_PFR1_EL1, GIC, GICv3);
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V5:
-- 
2.43.7

