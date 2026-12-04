Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375596;
	b=TRawg/zhFm36BbMp1xej7wLFUZVV8p0VOH6djgXiQPWEF++gtDUMwXBuj/BpY0bnuR+O
	 A1Cb8kaFNafIGE3onwBBjhUcXulVCHrAxiBeW+6Fkk+BA7vUBwC8IAJPyW2nkUXlCN58M
	 DPr1QjTi1fc5ivXjmmQ+b0KAZWKmLa+W4nKCs5Q5VX2tY7pppApN+l4g85deFwfukPLpW
	 6lybltgxrWJ7/l6qiy57ugEOasE+ZAaFyENIM0EFm3Ng4v9YeGwDSbJZ08BBlIWFAsD0s
	 EZMwznby0OwUXaSNnaxaMrR2LJlbTuPC3lu4bOQ6EQvvATHXfWQ9FxtWUCxOyltSbjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375596;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TIDgkILbJsuaVGcdwjEj8lmplhMk0pH8FyzeYJ1E8B8=;
	b=4uu9+63tqlirQut+FX7NFl4B6CYC8KTrmmUicYo2fQlM4W3l7YnDQfvgiOYniSkMWhtX
	 elR8QziD7bZ8NqynU1UIsBgKLQ9/dhd/SiKOHIDv5b53JqBMfAXNt5+s32CQshipEz0MX
	 s2IP1qB/HmiGXq3qhEnvEqc4iM/9nbUETCqIrMPFHYm61iACU9d8SrnQAdXCJ4+BdLLp9
	 m2Xol07WhWTnSCa2mJuSrHXpFP6dwkea+9CyNj8IohDbOASIhdTgVR6KQQERV7/Hh1++M
	 NzMmOF8anuQ7UNR4O9xCGJX90vcWuu/wsQLGnL8XYHUc2IXPJ4cz2dFeoWH5PmOjGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SIu1L2uj;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE642606A32D
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 09:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE642606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SIu1L2uj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796375590; bh=TIDgkILbJsuaVGcdwjEj8lmplhMk0pH8FyzeYJ1E8B8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIu1L2ujXtbvYOEo1MgQwtvww402lr2/cv+Zy14vEptclncIOGa9NN+Xs+JqCQcCv
	 HRWyA3lPPZVg/GMWaxEOOuZL6Yx/YO/PQqM4+DijHNOFV7vltTIE6HTELFB/bVpFdC
	 Xx85Re23iuKkQj4W8Nzb7I7h0V5IJ0IseBbTAjiI=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 3302723C; Fri, 04 Dec 2026 17:12:48 +0800
X-QQ-mid: xmsmtpt1796375580txs049qb5
Message-ID: <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JupEV2jAImDOTNHFKFN4hGptn0BUzLO3Fst+39x61dUOoYy/WfB9
	 y6iPNK3VmlZKdgnsaBUTcoR2OPN/Ud037dK7lefk7fgp4b61a1I531Z7LbeNPfLZfekLgZlxwX2E
	 hlIGOz9iLlvmyv2ulf70/CiZ6SiuZfkStrLBkmj57s1Lf3/KEgS+nwraUtNYPljhLQ1bub2RwJew
	 LoMn/q0sZ9j5FRfxh5obli12tZAMX9VTpPShU119ztSnGdLTCHDb4zynl/cw2ylIxlL1dMjwGJ+L
	 PvagibZiy5UcFaQmXMhOODSmNABYjsBoSLMka0HYXzXaZfwY/48NI07kfVJwzirprtyDYoWiui8E
	 FjckBZumX2BgPskxo+TG95a7K0rY7ctqbruA8tPnaevE6arcBUboy0fsCHn+5FuJnUtoWvCzyCBg
	 5exhD9u41+0VpS7P81vB271aoQwBXgkT51auvfOP5wjBn/NFJOxm1pYHAzsVvearcPSGtuV6sH1N
	 ZgZvnQYL13L7h1h91Yiwjt5vc+ImQ0eid34RY1M86IV5Rxe27eLn24ZGWIw5J0BG8Olumr/LBPTt
	 uxZP+0wuhWg3Av+Fk7IVwUWMlflGP1QypakymvC0LlSJFaPzog5PIS2+hnb6bDW3hn6Dk46B3CZC
	 btWSg+5wjKILBJNKONMgsrAu4tRK9+jI878I7ZDfD1mrNCOf1dEn0uENDKfts0eP+2ok4+gbi/pS
	 WPgx+k1JONHDHkBv53RVImGohdU0WF9uvpYXrEINYfM217Xr7tnMwlxZ9o7Amzp8KUEnhKHn0PhP
	 tvsQhZEO2Dr1Wx5IHHJXZfe8PWgN6sFFnkjrX3ZCEWin6M56Q5MZU1uht+j8KbpFNQF3rYKOhyL+
	 5m9gehDMwqyrmQFqtUhjjIHOjNff2T7Qg2iJwLU4gEuanB0xcj4LfoRdUfQMPlDlB2GuWStDRsUs
	 ZIcTNI/edyQEnRwUaDQEUTC+uI9G3lSiFAIRkpBA1zRzpiF13oSPNkNwJAlN9eWrNVRvmr0y0=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
	Cornelia Huck <cohuck@redhat.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Dongjiu Geng <gengdongjiu@huawei.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KVM: arm64: Trap RAS error records whenever the host has RAS
Date: Fri,  4 Dec 2026 17:12:24 +0800
X-OQ-MSGID: <20261204091225.775137-2-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204091225.775137-1-sesame_h@qq.com>
References: <20261204091225.775137-1-sesame_h@qq.com>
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

