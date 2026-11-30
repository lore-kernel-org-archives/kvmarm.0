Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057038;
	b=q7SlNDNomWHr57UQbLiDEHeaTkxTc70nAFYVoNk8++LVoD472rBPy4LJVnpk2FpySiio
	 cyeCeDxUMxGZsBQwVTT/DSeLnQtqkPESzft2rd54PCqlTCe1f/MoQATaa5JApgD15jidx
	 UYarFVHEwNamFGlTsdufw7f45q0EZ0DCVuisl5nPrHXx1ICP6U2a88HT0k9rF/FdJpRqe
	 EIoAcetkiVlbLGAHn+/ghE7yWhhZwkO9KcboPTW8PbdZlctktrSYmDHaprhKDml7429S4
	 s46fcwgYTJIApSpN5ppXgOEwwoiNX953ipXP6DE4ctC7rZr2NwTADkPwAdeb1SxdPRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057038;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vFnYFSgWiy6rGq6bt+cFxsFy4npoapoiXKWw35SrDAQ=;
	b=VecJQlipgNuAmjN2KIkqUJxlRfu0ixuh3kO5tmF25BzxsGlTPuBD6MXZc0gTM/RSzJK4
	 OMZE8x52KIH0QKwY/4cRsvLXkKdYoRwc85PpyXv4l2Hkl2M1niPt6NOkNlQFmydZ2Q5+s
	 q3GLtSbhhAbYpsnnUYAYbM/nigjAiuam9k2mDoMUKoImyNAtwYTtYeEc64YRMGsaysRfP
	 SBI7SqnLC/TPw6VVHFxY4c6HeLiag6GXMqFtC/9oPeRCZiwMDKeNdOqbjcN6BigtL1QCe
	 JYR+B/iRycZT5wTaaqNRmI1M+2yYMnhEJLNciPiafZ/i+0nPypBnvmaNUPFHbfPnzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlMtbUif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D29606A31C;
	Mon, 30 Nov 2026 16:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlMtbUif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D49B1F00A22;
	Mon, 30 Nov 2026 16:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057037;
	bh=vFnYFSgWiy6rGq6bt+cFxsFy4npoapoiXKWw35SrDAQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TlMtbUif+uOhzfoxRhYHayUji7YUuFw+Z+QqZwTlzHvnSTIDY1WWb+aSJPIJbQZFq
	 SJRLDTAB7bBynSGXwUJ3XPH//qluM3j4/6bXYKJUpbG9q7u28yMLz4vvCYuWRfDGtg
	 XyFfbiRbZ/qwPxvBfQRuiiusu9sApRecOhmoWxYMM4FfmDVg1vRbSaZ/dx6Tk8NcyU
	 L9sqiyYNNsaSEuKePihjC4qyZmh/B4bJ9Tc1tn//XXq8eXBNFWdFZnTrTbjBtcGMRt
	 qo+yy72dKnMVhjI/4hjnAQoA9f7ly42JrX9om0HzBBuJWMzVBUvxkpNUaiN6FHSs0c
	 tHqjbwefnBB6A==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:54 +0000
Subject: [PATCH v22 13/16] KVM: selftests: arm64: Add GCS to set_id_regs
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
Message-Id: <20261130-arm64-gcs-v22-13-80454edf47ea@kernel.org>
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
 Mark Brown <broonie@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1785; i=broonie@kernel.org;
 h=from:subject:message-id; bh=J4rPd27d3CRvI1WarcQbsN+j+XFdtwCH0G4X4zMD4is=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l3e41M1uXuk7cbv4HcbO34ej/HqnJH9LKrH/qWzO0
 fzIMvlDRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZSbcrI8MYxPr+IqeLttiNm
 f5aw1bOpHa8x3fH6NpPDrP9Ppj5WnszIsOPCxDthMZsiNjy2C/WdphH3zUWbM+9z2eaVR/U/ZS6
 9wAwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

Now that GCS is configurable via the ID registers update set_id_regs to
cover ID_AA64PFR1_EL1.GCS.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 tools/testing/selftests/kvm/arm64/set_id_regs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
index bea4dab7496c..abcb84fd2fe7 100644
--- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
+++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
@@ -155,6 +155,7 @@ static const struct reg_ftr_bits ftr_id_aa64pfr0_el1[] = {
 
 static const struct reg_ftr_bits ftr_id_aa64pfr1_el1[] = {
 	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64PFR1_EL1, DF2, 0),
+	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64PFR1_EL1, GCS, 0),
 	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64PFR1_EL1, CSV2_frac, 0),
 	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64PFR1_EL1, SSBS, ID_AA64PFR1_EL1_SSBS_NI),
 	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64PFR1_EL1, BT, 0),
@@ -933,6 +934,12 @@ struct reg_ftr_val {
 	  .mask = r ## _ ## f ## _MASK,				\
 	  .val = (r ## _ ## f ## _ ## v  << r ## _ ## f ## _SHIFT) }
 
+static const struct reg_ftr_val gcs_no_s1pie[] = {
+	REG_FTR_VAL(ID_AA64PFR1_EL1, GCS, IMP),
+	REG_FTR_VAL(ID_AA64MMFR3_EL1, S1PIE, NI),
+	{ }
+};
+
 static const struct reg_ftr_val s1pie_no_tcr2[] = {
 	REG_FTR_VAL(ID_AA64MMFR3_EL1, TCRX, NI),
 	REG_FTR_VAL(ID_AA64MMFR3_EL1, S1PIE, IMP),
@@ -951,6 +958,7 @@ struct ftr_config {
 };
 
 static const struct ftr_config invalid_configs[] = {
+	{ .name = "GCS without S1PIE", .regs = gcs_no_s1pie },
 	{ .name = "S1PIE without TCRX", .regs = s1pie_no_tcr2 },
 	{ .name = "S1POE without TCRX", .regs = s1poe_no_tcr2 },
 };

-- 
2.47.3

