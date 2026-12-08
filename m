Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692284;
	b=fNCiOxgiLOCVjmn58jPBFs7kYWsSd7XSx81MbJN08ONxjzkg2ZIVsMCJDM9SPsTatAeX
	 IA/ysBC+gM7XMNfIrsWG4bqYKl8HkSjowcZY6GQlDRXlasBLqEKid6RZjIl1oqDx6lkGh
	 Qg94NPZ+eqacGyShDcNm/VzFiqDwAIAeFI6ersgqz4Srw5ZeFi+y5K3aKuVIAuXT47lKC
	 gfOBN+bNlhaz/E1D61XlpaZ/xpJeGY8nY4Wo1QBmUawOKa5jLfQyJnitUF1/7475JY5SC
	 2GTXLTUP3b5a4bLll8eDKFkyJQMqsuGu1ohiR+s9mzzBsfA7bRFV4g3QNSCSREhR6PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692284;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVx8T/vju2E+yJPwoeAKH5w+XYoDK6EyldZiC0z8uY4=;
	b=G7I6qvcGyxo1KBNNd9pwYR0soxBn5nD0NpPreodIcP75fOYNdn32Upf4z8RZV+vlc0OL
	 oL4U0RMkyFRwC3ej9hu9grtJp0dpS/Ce6SI5NHCoF/cyloAINgjm/i5LkGej1zwegGSIT
	 u041/S5uJoQp0sna2a2qayTWbajBizC3U9ar1BgfcXqYNDOH3C+bIqDb6EJrCQVFfd3BQ
	 04JnSKTedTqK/jfXMR46kFGou1Fbt50Fyxh76CJhho0stbBJ52bPKf4SoWgMiVb8+m3Tp
	 Y22bTDqbU5HWtx0OKOEWAgsp5TuTlB9dSc+B8ZKpL6JzGMNG/e0Cr01syvXyfDaCLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=up5kSZpO;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B502606A32D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 01:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B502606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=up5kSZpO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796692275; bh=DVx8T/vju2E+yJPwoeAKH5w+XYoDK6EyldZiC0z8uY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=up5kSZpOQEIMiaoTzlg9e5JFiOMv0RUgh++ZC5Bah9ALAPG2yVXuNyeChN5ujx50p
	 v3ot7Fq6JpiIbEOcsdlxhrt68pgdIE8ZRhWU0qxvWHSiDNhJ+iNwOdoFHkNghO0BFm
	 h/dwd67XP0CJikTHHJWKtSP5I1T4jfWSMlbLe0Tg=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2491DCD9; Tue, 08 Dec 2026 09:09:09 +0800
X-QQ-mid: xmsmtpt1796692268tsh8vm1mn
Message-ID: <tencent_04B8CFA4167BBC14B9730D44E96743202008@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeMr/bKS8HtX9mJ3GzhY7U3dgUwSELMRmtF5643jIhFIDYZmDJUA
	 gtRRhpUQ5PHN2fLdiZSTWJQZr3bD5Zxtd35be/PtWBtfOADcNMng58TPgv74T0QcpRC87NmpSJur
	 WVNEHVCuJqUqQFqLn8LYD1Mh4ZTI0Jc++KJBxq4wyQNAm8ubFSQ3gQLMv9mWkHzHoocruk70qPFA
	 DNDpF+Rfni/Yo+7rAudXuMAaJjCspWVSS6cDbknygOam8FDGAyeXMdFt2xNZ9hDEypfvaUl2TjPn
	 tgrKp3mpJ+FY8RYk0PmiYN8cho3yde+qO/d2OD4d4POMbvq0QkDPgAW4Tk4J9oJeER8GJQMttzIk
	 BKrxec9vJfbLt9ToH2drswoBUxtqRS0Re/RDTZdAfDO9F8K5ROSzTbEk84h6wbl8KT8NRiC8zpiy
	 LEdZC6kBZKdIWGG0ypyCzrKv8ltZ9fVZEUA1kbQTQL6ORWJVEksBxv/e7Vdgf79ozP+LG79px9+R
	 NwqTMmbqtK4NL3hA2fAV5pe+yWKAdpA83nTbLaCmtRPp7qeONenmujtDIqmhCQKXMLO/DyF419G3
	 1Opief00kh+lNzMbt9X1wxMccM63ah6z8tE9ZmFn2MJh9FPa5XjXJFs8/xSmx3XmGCNMtVtWdUV4
	 Pp65JGHzt82F4Y4DHBFJ4kyYVPTHAt4eMzXxgPcZlTxQdfi9o4Bo49pi82Ry5bfZnZ2NWhXcc7B2
	 UJZjbO5W6sKdnna95R2aabY+8/c7dKcjJLT+Mlgep2jE8mI9hjtKjOvWUOMkI0Ky0tv9ySLnA08H
	 g9bx2j/kFcPEVz4eksti2bTmsMDrkNBgjiM5McaWeyje4MOkNjdoDZN2uPzaGrUyuM8zwA6WRjBR
	 TzOayceaPchEmOdTPm5FnCyhaPa2Cz96EqyzCX3d31EI+vUqajHnN0fiyiy2gczcTC+bXS0azI6j
	 ofGSKWbzU7LCQxQXgMimswlDLrg00A7LMbypJDIpWeN4nfHMQbs9pMuVQ74Z1L
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Minhang Zhang <sesame_h@qq.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] KVM: arm64: Trap RAS error records whenever the host has RAS
Date: Tue,  8 Dec 2026 09:09:02 +0800
X-OQ-MSGID: <20261208010904.51444-2-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
References: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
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

From: Minhang Zhang <zhangminhang@kylinos.cn>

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
Changes in v2:
- No code or commit-message changes; renumbered as 1/3.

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


