Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057033;
	b=NOxl99MdzY9yJcNcFIt8WQGSAzYVUirFMCPbh5Nd44FE/y3INvsn6G+5BRcvnuVDwsOh
	 hRAySdB4DbBPVg9K4tpaWirFjOTbK9Kr0pnBrsuoeHCRbjnCuyT3uFuOJZ15Wpe+LU/Yp
	 i2vrhy8hcrkF1ZzlkK98azJmpxBFJsvDoZwmRabSA/o5Cjfw6KhTyZ7CoG8gi2NxrH+UU
	 dCwCq3yN5mch664hguaVeEe6hVWUGGsOwnKHNaBYYoJjN4m8+OxVhQIoRPP7WhxO4RB+I
	 2KOEpp/hbD1GX9JVK/dkLsJ3w7AvAAWMQB76yN1rSicD6twd09Nma+e3VhBm2DUHDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057033;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dTjc8qGUX7OwTf63lR8kYF6Bphl0zZbKeq/QEo2Aw68=;
	b=UtBG4W/y0pLoWdkLFMo+flo+17g93eUaU/uMJ+pftqqx40W3j/ZrB09BzEIOoXZ/BbkV
	 RFcnc7Osq3422yxPYMSK/xzQM1blEdqGle8mm6+dPtmyRWUQXnZC7AIpRf9XN3siXMf2N
	 ja0dUbHfpQyMLr5LzK1n9aVZ/7HB5IbVkC+oawIyLrR+KqVLdhGCJTjr0mJhcPMNwdwy5
	 AyLVODeN+JHtZfpaeD0WXu/hQnce9cM54BUM8e5l1HCZn+mUbuhda2d5tkoudjjolZ9nM
	 2i77gOBSP606xlTyuRaabve8KDZHbtut2BhAAhde3vCiRMHIFgN0y5E+xMIInTR9E+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7c1bzeC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E26F606A325;
	Mon, 30 Nov 2026 16:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7c1bzeC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8514C1F00A1C;
	Mon, 30 Nov 2026 16:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057033;
	bh=dTjc8qGUX7OwTf63lR8kYF6Bphl0zZbKeq/QEo2Aw68=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Z7c1bzeC5m0kgK+LSUD7Svf+qEfG+BU9wWOOU1YOj9Iyb5j9Mf0VJWCbgJnEu/Odn
	 0tffVjZJ/TrwB3/WdzaaLGWY6cXZ6jj6XpDlavTsmKDiE2/OuMMFNshzK11lxv2wbP
	 pv/QHlt7MdOafFvL/NpPA8PGL7Hxefem4Yk2KIn/+YzUH8hidCwBxdmwEP3gUYAMKp
	 Id1j4lE6YzdtofzJ9ixtTVw7Elwz4nEqRg8ws7NoVD789t1PEIQEAKn3N5wrs7UQ2y
	 bmX6GMc186TadXdzDMcCdWW/K0uvHxRUpHuxZS+HPweKz1r3aPPHPOB/C3NckA1Wt0
	 eTWfXZ79D0XSQ==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:53 +0000
Subject: [PATCH v22 12/16] KVM: selftests: arm64: Add GCS registers to
 get-reg-list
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
Message-Id: <20261130-arm64-gcs-v22-12-80454edf47ea@kernel.org>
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
 Mark Brown <broonie@kernel.org>, 
 Thiago Jung Bauermann <thiago.bauermann@linaro.org>, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2467; i=broonie@kernel.org;
 h=from:subject:message-id; bh=G+f/IrtyL2Mlxu/ocJENshRmw7pq5HX/vxOebPVHcyg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l3cwOfZlCV+fucR1xwbx4x+fPTNun6xrfvZKtgP/J
 u28jdwqHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIfTwjw/ov5462OVs/1Xx7
 yfD+gs9L12+PunHdZ+/ctz++NFzYu+4+I8OMU9Jmf85EitXkfQz6vDopR2Z/2cc9GXVMZ6WWf88
 OS+YEAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

GCS adds new registers GCSCR_ELx, GCSCRE0_EL1 and GCSPR_ELx. Add
these to those validated by get-reg-list.

Reviewed-by: Thiago Jung Bauermann <thiago.bauermann@linaro.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 tools/testing/selftests/kvm/arm64/get-reg-list.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/get-reg-list.c b/tools/testing/selftests/kvm/arm64/get-reg-list.c
index 912590f9b0c2..993c137e4e4c 100644
--- a/tools/testing/selftests/kvm/arm64/get-reg-list.c
+++ b/tools/testing/selftests/kvm/arm64/get-reg-list.c
@@ -42,6 +42,12 @@ struct feature_id_reg {
 static struct feature_id_reg feat_id_regs[] = {
 	REG_FEAT(TCR2_EL1,	ID_AA64MMFR3_EL1, TCRX, IMP),
 	REG_FEAT(TCR2_EL2,	ID_AA64MMFR3_EL1, TCRX, IMP),
+	REG_FEAT(GCSPR_EL0,	ID_AA64PFR1_EL1, GCS, IMP),
+	REG_FEAT(GCSPR_EL1,	ID_AA64PFR1_EL1, GCS, IMP),
+	REG_FEAT(GCSPR_EL2,	ID_AA64PFR1_EL1, GCS, IMP),
+	REG_FEAT(GCSCRE0_EL1,	ID_AA64PFR1_EL1, GCS, IMP),
+	REG_FEAT(GCSCR_EL1,	ID_AA64PFR1_EL1, GCS, IMP),
+	REG_FEAT(GCSCR_EL2,	ID_AA64PFR1_EL1, GCS, IMP),
 	REG_FEAT(PIRE0_EL1,	ID_AA64MMFR3_EL1, S1PIE, IMP),
 	REG_FEAT(PIRE0_EL2,	ID_AA64MMFR3_EL1, S1PIE, IMP),
 	REG_FEAT(PIR_EL1,	ID_AA64MMFR3_EL1, S1PIE, IMP),
@@ -504,6 +510,9 @@ static __u64 base_regs[] = {
 	ARM64_SYS_REG(3, 0, 2, 0, 1),	/* TTBR1_EL1 */
 	ARM64_SYS_REG(3, 0, 2, 0, 2),	/* TCR_EL1 */
 	ARM64_SYS_REG(3, 0, 2, 0, 3),	/* TCR2_EL1 */
+	ARM64_SYS_REG(3, 0, 2, 5, 0),	/* GCSCR_EL1 */
+	ARM64_SYS_REG(3, 0, 2, 5, 1),	/* GCSPR_EL1 */
+	ARM64_SYS_REG(3, 0, 2, 5, 2),	/* GCSCRE0_EL1 */
 	ARM64_SYS_REG(3, 0, 5, 1, 0),	/* AFSR0_EL1 */
 	ARM64_SYS_REG(3, 0, 5, 1, 1),	/* AFSR1_EL1 */
 	ARM64_SYS_REG(3, 0, 5, 2, 0),	/* ESR_EL1 */
@@ -521,6 +530,7 @@ static __u64 base_regs[] = {
 	ARM64_SYS_REG(3, 0, 13, 0, 5),	/* ACCDATA_EL1 */
 	ARM64_SYS_REG(3, 0, 14, 1, 0),	/* CNTKCTL_EL1 */
 	ARM64_SYS_REG(3, 2, 0, 0, 0),	/* CSSELR_EL1 */
+	ARM64_SYS_REG(3, 3, 2, 5, 1),	/* GCSPR_EL0 */
 	ARM64_SYS_REG(3, 3, 10, 2, 4),	/* POR_EL0 */
 	ARM64_SYS_REG(3, 3, 13, 0, 2),	/* TPIDR_EL0 */
 	ARM64_SYS_REG(3, 3, 13, 0, 3),	/* TPIDRRO_EL0 */
@@ -742,6 +752,8 @@ static __u64 el2_regs[] = {
 	SYS_REG(VTTBR_EL2),
 	SYS_REG(VTCR_EL2),
 	SYS_REG(VNCR_EL2),
+	SYS_REG(GCSCR_EL2),
+	SYS_REG(GCSPR_EL2),
 	SYS_REG(HDFGRTR2_EL2),
 	SYS_REG(HDFGWTR2_EL2),
 	SYS_REG(HFGRTR2_EL2),

-- 
2.47.3

